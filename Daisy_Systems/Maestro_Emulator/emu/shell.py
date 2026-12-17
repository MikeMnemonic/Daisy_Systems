"""shell.py: run Maestro's own command interpreter (CMD_MAIN in MAESTRO2.SYS) on the sandbox disk.

    python shell.py [--disk DIR] [--reset] [-c "LINE" ...] [-i] [--png FILE] [--trace]

The login, the CMD> prompt, the command parser, the built-in commands and every message are Daisy's code. Python stands
in for what lies under it, as it does for DED: the kernel, the file system and the console driver (maestro.py). A
program the shell launches (EXEC_CREATE_LOADABLE_JOB) is loaded into a memory and CPU of its own, with the job context
the shell built copied into it, and the shell waits until it ends (EXEC_WAIT_LOADABLE_JOB).

What was traced in Maestro's code to do this is in ../OS_CALLS.md, "The command shell".
"""
import argparse
import os
import re
import struct
import sys
import traceback

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ucpu import UCPU, Memory, CPUError, AX, CS, SS, DS, ES, SP  # noqa: E402
from maestro import Maestro, Exit, WaitingForKeys, Unimplemented, OK  # noqa: E402
from image import Image  # noqa: E402
from names import name as service_name  # noqa: E402
import disk as disk_module  # noqa: E402

SLICE = 2_000_000
DED_COLOURS = (0, 7, 0, 255, 56, 0, 0, 0, 164, 248, 0, 248, 248, 0, 0, 0, 0, 159, 0, 38, 192, 0, 0, 0, 0, 63, 0, 176,
               199, 0, 0, 0)            # the colour map DED loads from /PROJECT DED_COLOR (request 0x73)
CONSOLE_NAMES = (':SC', ':KEYBOARD', ':CONSOLE', ':CO', ':CI')
GRAPHIC = ('DED', 'CED', 'DLS', 'DTV', 'DTA', 'TEC')          # programs that take keys one at a time (maestro.GIO_READ_TRANSLATE)
EOF_KEY = 0x1a
END_OF_TEXT = 0x05                              # Daisy's PAN/CTRL E, which ends text typed into a program (TYPE TO F)
SUBMIT_DEPTH = 16                               # SUBMIT 002d: submit files started by submit files
DITTO = 0x9a                                    # Daisy's DITTO key: here it brings back earlier command lines


class Console:
    """The terminal shared by the shell and the programs it runs. write(text) shows text as it comes (CR ends a
    line); key() returns the next key, or None when there are no more."""

    def __init__(self, keys=(), out=None):
        self.keys = list(keys)
        self.out = out or sys.stdout
        self.source = None
        self.echo = True
        self.clock_offset = 0
        self.history = []
        self.answered = False                   # the last key was a one-letter answer
        self.submits = []                       # %SUBMIT: what is left of each running command file, the newest
                                                # last; None: the keyboard, until CTRL Z

    def write(self, text):
        self.out.write(text.replace('\r', '\n'))
        self.out.flush()

    @property
    def paused(self):
        """A submit file has handed over to the keyboard."""
        return self.submits[-1:] == [None]

    def key(self):
        """The next key: from the running submit file, if there is one. CTRL Z in a submit file gives the input to the
        keyboard until CTRL Z is typed there. This is from Daisy's own files and release letter (not traced in the
        code): PROF_FIX says "TO CONTINUE TYPE: <CTRL>Z", and the demos stop in the simulator, where the user must
        leave with CTRL Z, not with QUIT, or the rest of the file goes wrong."""
        while True:
            top = self.submits[-1] if self.submits else None
            if top is None:
                held = self.paused
                k = self.typed_key()
                if not (k == EOF_KEY and held):
                    return k
                self.submits = self.submits[:-1]
            elif not top:
                self.submits = self.submits[:-1]
            else:
                k = top.pop(0)
                if k != EOF_KEY:
                    return k
                self.submits = self.submits + [None]

    def source_keys(self):
        """Where the next keys come from: the submit file's list or the typed keys."""
        return self.keys if not self.submits or self.paused else self.submits[-1]

    def unread(self, keys):
        """Keys a program took and did not use."""
        self.source_keys()[:0] = keys

    def abort_submit(self):
        """The break key drops all submit files (SUBMIT 0892). True if there were any."""
        had, self.submits = bool(self.submits), []
        return had

    def typed_key(self):
        while not self.keys:
            more = self.source() if self.source else None
            if more is None:
                return None
            self.keys = list(more)
        return self.keys.pop(0)

    def started(self, program):
        """A program takes over the terminal (maestro_live.py shows the graphics screen for those that draw)."""

    def finished(self, program):
        pass

    def batch(self):
        """The keys waiting, up to a RETURN, for a program that takes them as they come (maestro.py's key_source)."""
        k = self.key()
        if k is None:
            return None
        out = [k]
        waiting = self.source_keys()
        while waiting and out[-1] != 13 and waiting[0] != EOF_KEY:
            out.append(waiting.pop(0))
        return out


ALL_COMMANDS = {(4, al) for al in range(47) if al != 37}        # AH 4, CMDL (37 is not used)


class SandboxOS(Maestro):
    """The service layer on the sandbox disk, with the console as a text terminal: for the shell and its programs."""

    # (segment, offset) entry points of modules Python replaces which the command code calls directly
    HOOKS = {(166, 0x515): 'CI_COPY_XLAT', (69, 0x06c): 'SY2CNF_006C', (248, 0x0a4): 'SYS_MSG_HDLR_00A4',
             (84, 0x1fa): 'VRMSTR_01FA', (230, 0x002): 'RBW_SENS_0002'}
    # All of Maestro's command library runs as Maestro's code: here the job context it works on is a real one
    NATIVE = Maestro.NATIVE | ALL_COMMANDS
    SEEDS = (252, 79)                           # NETUTL (is a path remote? pure code), SYS_ABS_PTR's data
    UNSTOP = ('CMD_MESSAGE',)
    EXTRA_STOP = ('VRM', 'FSYS', 'FSYV', 'RBW_', 'TAB')

    def __init__(self, cpu, disk, console, **kw):
        self.disk, self.con = disk, console
        self.program = kw.pop('program', None)
        super().__init__(cpu, disk.folder, **kw)
        for (n, off), nm in self.HOOKS.items():
            addr = self.native_services[(n, off, 'hook')]
            self.cpu.traps[addr] = lambda cpu, nm=nm, addr=addr: self.trapped(cpu, nm, addr)
        for key, addr in self.native_services.items():
            # a service of a replaced module without a Python version: stop with its name, not in empty memory
            if len(key) == 2 and addr not in self.cpu.traps and addr[0] not in self.loaded_paragraphs():
                self.cpu.traps[addr] = lambda cpu, nm=service_name(*key): self.missing(cpu, nm)
        self.cpu.apply_traps()
        self.cpu.io_in = self.clock_port
        # SYS_ABS_PTR +0x0c: a far pointer to the configuration block (CMD_FUNC 0bb3 looks there for the clock board)
        cfg = self.alloc(0x160)
        self.mem.wb(cfg, 5, 1)
        self.mem.wb(cfg, 0x0f, 1)
        self.put_ptr((self.mseg(79), 0x0c), cfg, 0)

    def loaded_paragraphs(self):
        return {self.image.maestro[n] for n in self.image.loaded}

    def missing(self, cpu, nm):
        self.cpu = cpu
        raise Unimplemented(f'{nm} is not implemented; args {[hex(self.w(i)) for i in range(8)]}')

    # ---- the disk ---------------------------------------------------------------------------------------------------
    def host_path(self, daisy):
        return self.disk.host(daisy.replace('/', ' ').split())

    def inside_root(self, host):
        return self.disk.readable(host)

    def writable(self, host):
        return self.disk.writable(host)

    # ---- entry points of replaced modules -----------------------------------------------------------------------------
    def CI_COPY_XLAT(self):
        """CI_MAIN 0515 (length, &table): copy the default character table. Its only caller is the parser's table
        builder, CMD_TABLE_ACCESS 0127."""
        n, to = self.w(0), self.p(1)
        self.mem.write(to[0], to[1], bytes(self.image.maestro_bytes[167][:n]))
        return OK

    def SY2CNF_006C(self):
        """(): Maestro's own body is "return 2"."""
        return OK

    def SYS_MSG_HDLR_00A4(self):
        """(length, text, status): the system's last words when the command interpreter dies."""
        n, t = self.w(0), self.p(1)
        self.con.write('\r' + self.mem.read(t[0], t[1], n).decode('latin-1') + f' (status {self.w(3):#06x})\r')
        return OK

    def VRMSTR_01FA(self):
        """(): start virtual memory. There is none here."""
        return OK

    def RBW_SENS_0002(self):
        """(): look for the raster display board; 0xff00 is "none", which CMD_MAIN 0b27 accepts silently."""
        return 0xff00

    # ---- system ---------------------------------------------------------------------------------------------------------
    def SYS_GET_TASK_TOKENS(self):
        """(kind, &token): a task's own handles. Nothing here tells tasks apart."""
        self.mem.ww(*self.p(1), 0x10 + self.w(0))
        return OK

    def SYS_CHECK_EXCEPTION(self):
        """(subsystem, flags, port or null, w4, w5, message, code): report an error as SYS_EXCEPTION_HDLR 003d does. A
        code that is not negative is no error and gives 0. Flag bit 1 shows it on the port (null: the console). The
        message is number -code - 0x100 of the subsystem's file; codes from 0xff01 belong to subsystem 1."""
        sub, flags, port, code = self.w(0), self.w(1), self.p(2), self.w(7)
        if code < 0x8000:
            return 0
        n = 0xff00 - code
        if n < 0:
            sub, n = 1, 0x10000 - code
        text = f'ERROR:  {n:4} {messages(self.disk, sub, n) or f"IN SUBSYSTEM:{sub:3}"}'
        self.log(f'          *** {text} ({code:#06x}, flags {flags:#x})')
        if flags & 2:
            data = (text.rstrip() + '\r').encode('latin-1', 'replace')
            p = getattr(self, 'ports', {}).get(port[0])
            if p is not None and not (p['kind'] == self.PORT_DEVICE and self.is_console(p['name'])):
                self.write_port(port, data)
            else:
                self.show_text(p or (self.echo_port() if hasattr(self, '_read_port') else None), data)
                self.con.write(data.decode('latin-1'))
        return 0xff

    def SYS_GET_VERSION(self):
        """(&pointer): a far pointer to Maestro's length-prefixed version line (segment 46 0056, through its data
        +8). The text is Maestro's own."""
        self.put_ptr(self.p(0), self.version_line(), 0)
        return OK

    def version_line(self):
        if not hasattr(self, '_version'):
            text = find_version(self.image)
            self._version = self.alloc(len(text) + 1)
            self.mem.write(self._version, 0, bytes([len(text)]) + text)
        return self._version

    def SYS_GET_CONFIG(self):
        """As maestro.py, with byte 0x05 bit 0 set: there is a clock board (clock_port)."""
        result = super().SYS_GET_CONFIG()
        if result == OK and self.w(0) > 5:
            buf = self.p(1)
            self.mem.wb(buf[0], buf[1] + 5, 1)
        return result

    def clock_port(self, port, wide):
        """The clock board as UTTIME 02a9 reads it: each port gives two decimal digits, inverted; port 0x54 bit 0 set
        means the reading is good. The computer's own time."""
        import time
        t = time.localtime()
        v = {0x46: t.tm_mday, 0x47: t.tm_mon, 0x49: t.tm_year % 100, 0x44: t.tm_hour, 0x43: t.tm_min}.get(port)
        return 0xff if v is None else ~(v // 10 * 16 + v % 10) & 0xff

    def MTOS_GET_DATE_TIME(self):
        """As maestro.py, moved by what SETIME set (MTOSL_0012)."""
        if self.w(4) != 0:
            return super().MTOS_GET_DATE_TIME()
        import time
        status, buf = self.p(0), self.p(2)
        text = time.strftime('%d-%b-%Y %H:%M', time.localtime(time.time() + self.con.clock_offset)).upper()
        self.mem.write(buf[0], buf[1], text.encode('ascii'))
        self.mem.ww(*status, 0)
        return OK

    def MTOSL_0012(self):
        """(&status, text, 0): set the date and time, 'DD-MMM-YYYY HH:MM' (UTTIME 03e9). Maestro's clock is kept as
        a difference from this computer's, which is not changed."""
        import time
        status, buf = self.p(0), self.p(2)
        text = self.mem.read(buf[0], buf[1], 17).decode('latin-1')
        if text[7:9] == '19' and text[9:11] < '70':
            text = text[:7] + '20' + text[9:]   # Maestro puts 19 before any two-digit year: 26 is 2026, not 1926
        try:
            t = time.mktime(time.strptime(text.title(), '%d-%b-%Y %H:%M'))
            self.con.clock_offset = t - time.time() if abs(t - time.time()) > 60 else 0
            self.mem.ww(*status, 0)
        except (ValueError, OverflowError):
            self.log(f'          date and time {text!r} refused')
            self.mem.ww(*status, 0xc0)
        return OK

    def scr_72(self, msg):
        """CMD_MAIN 01eb sends this before it runs a command, and 0x75 at LOGOFF, for unit 0 window 0: the console
        window's own state (SCR_MGR 06d5, 06c8). The console here is a text terminal, with nothing to change."""
        return OK

    scr_75 = scr_72

    def scr_66(self, msg):
        """Choose the display mode (+0x1c, 0-4): SCR_MGR 00a1 sends the mode's 19-byte entry (its data 0x392) to the
        display task. 1 and 3 are text, 110 x 46 cells; 2 and 4 graphics, 143 x 100. TEC asks for 3. The picture
        follows the unit's window (request 0x0c), which TEC defines next, so only the range is checked here."""
        return OK if self.mem.rb(msg[0], msg[1] + 0x1c) <= 4 else 0xfeec

    # ---- the console --------------------------------------------------------------------------------------------------------
    def is_console(self, name):
        return name.upper().lstrip('/').strip().startswith(CONSOLE_NAMES)

    def new_port(self, kind, name):
        if self.is_console(name):
            kind = self.PORT_DEVICE
        return super().new_port(kind, name)

    def port_from_desc(self, desc):
        kind = self.mem.rb(*desc)
        if kind == 7:                           # an open translate stream (its handle at +2; CMD_MAIN 083c): the console
            return self.new_port(self.PORT_DEVICE, ':CONSOLE')
        sel = self.new_port(kind, self.path_text((desc[0], desc[1] + 4)))
        self.ports[sel]['append'] = self.mem.rb(desc[0], desc[1] + 1) == self.TO_END
        return sel

    def GIO_OPEN(self):
        """(&handle, port descriptor)."""
        desc = self.p(2)
        if self.mem.rb(*desc) == self.PORT_FILE:
            name = self.path_text((desc[0], desc[1] + 4))
            host = self.host_path(name)
            if os.path.isdir(host) or not self.inside_root(host):
                return 0xfef2
        self.put_ptr(self.p(0), self.port_from_desc(desc), 0)
        return OK

    def GIO_OPEN_TRANSLATE(self):
        """(flags, byte, 0, table, &handle, port descriptor): open a port as a translate stream (GIO_TRANSLATE
        0953): its block's type byte is 7 and +0x0b points to the control block."""
        sel = self.port_from_desc(self.p(8))
        self.mem.wb(sel, 0, 7)
        cb = self.alloc(0x100)
        self.put_ptr((sel, 0x0b), cb, 0)
        if self.ports[sel]['kind'] == self.PORT_DEVICE:
            # the menu hangs off the console's control block, and all console streams share the line being built, as
            # in maestro.py's CMD_OPEN_STANDARD_PORT
            self.console_cb = cb
            first = self.__dict__.setdefault('console_stream', sel)
            self.ports[sel]['out'] = self.ports[first]['out']
        self.put_ptr(self.p(6), sel, 0)
        return OK

    def GIO_CLOSE_TRANSLATE(self):
        """(port)."""
        return OK

    def GIO_FLUSH(self):
        """(port): every write is already out."""
        return OK

    def GIO_WRITE_TRANSLATE(self):
        """(buffer, length, flag, port)."""
        buf, n, port = self.p(0), self.w(2), self.p(4)
        data = bytes(self.mem.read(buf[0], buf[1], n))
        self.show_text(getattr(self, 'ports', {}).get(port[0]), data)
        return self.write_port(port, data)

    def show_text(self, p, data):
        """Text a program with a screen of its own puts on the console goes to that screen's console rows too (TEC's
        ENTER> prompt, and every such program's error messages). The typed keys are echoed after it."""
        if self.program in GRAPHIC and p is not None and p['kind'] == self.PORT_DEVICE and self.is_console(p['name']):
            self.console_port = p
            self.collect(p, data, True)

    def typed(self, text):
        if self.con.echo and self.program != 'DTA':    # DTA writes every answer back itself
            self.con.write(text)

    def GIO_TRANSLATE_SET_PROMPT(self):
        """(length, text, port): the prompt the stream shows before each read."""
        n, t = self.w(0), self.p(1)
        self.prompt = self.mem.read(t[0], t[1], n).decode('latin-1')
        return OK

    def write_port(self, port, data):
        p = getattr(self, 'ports', {}).get(port[0])
        if p is not None and p['kind'] == self.PORT_DEVICE and self.is_console(p['name']):
            self.con.write(data.replace(b'\n', b'').decode('latin-1'))
        return OK

    def GIO_WRITE(self):
        buf, n, port = self.p(0), self.w(4), self.p(5)
        p = getattr(self, 'ports', {}).get(port[0])
        if p is not None and 'data' in p and not self.writable(p['host']):
            return self.PROTECTED
        self.write_port(port, bytes(self.mem.read(buf[0], buf[1], n)))
        return super().GIO_WRITE()

    def GIO_READ(self):
        """As maestro.py; a port on the console itself gives typed lines (GIO_READ_WRITE 02f8, GIO_TRANSLATE 08fd).
        TYPE TO FILE reads this way, and TYPE's questions."""
        port = self.p(5)
        p = getattr(self, 'ports', {}).get(port[0])
        if p is not None and p['kind'] == self.PORT_DEVICE and self.is_console(p['name']):
            return self.GIO_READ_TRANSLATE((self.p(0), self.p(2), self.w(4), 0, 0, (0, 0), port))
        return super().GIO_READ()

    # ---- %SUBMIT ------------------------------------------------------------------------------------------------------------
    def directory_context(self):
        """Where the current directory stands (its path at +0x40): CMD_GET_CONTEXT_PTR's place for a task without a
        job, the shell (CMD_ACCESS 0059, through its data +0x49)."""
        at = self.mseg(112), 0x49
        for _ in range(2):
            at = self.mem.rw(at[0], at[1] + 2), self.mem.rw(*at)
        return at

    def current_directory(self):
        seg, off = self.directory_context()
        return self.path_text((seg, off + 0x40)).replace('/', ' ').split()

    def submit(self, line):
        """%SUBMIT [directory] file [(options)]: take the next lines from a file (SUBMIT_CODE; 0b27 sees the word on
        any line read, after blanks). %0 to %9 in the file become the options, or nothing (060a). Maestro writes the
        result to a temporary file and reads that; here it goes straight to the console's input. Its messages are
        subsystem 44's: 0 if the file cannot be read, 12 (no text) when they are nested too deep."""
        m = re.match(r' *%SUBMIT +([^(]*)(?:\((.*?)\)?\s*)?$', line)
        names = m[1].split() if m else []
        options = [o.strip() for o in m[2].split(',')] if m and m[2] else []
        if not names:
            return self.submit_error(6)
        first = names[0]
        if len(names) == 1 and not first.startswith(('/', '-', '+', '..')):
            where, rest = self.current_directory(), [first]
        else:
            where = [] if first.startswith('/') else self.current_directory()
            if first.startswith(('+', '..')):
                where = where[:-1]
            rest = first.lstrip('/-+.').split('/') + names[1:2]
        host = self.disk.host(where + [n for n in rest if n])
        if len(names) > 2 or not self.inside_root(host) or not os.path.isfile(host):
            return self.submit_error(0)
        if len(self.con.submits) - self.con.submits.count(None) >= SUBMIT_DEPTH:
            return self.submit_error(12)
        with open(host, 'rb') as f:
            text = f.read()
        for i in range(10):
            text = text.replace(b'%%%d' % i, options[i].encode('latin-1') if i < len(options) else b'')
        self.con.submits = self.con.submits + [list(text + (b'' if text.endswith(b'\r') else b'\r'))]

    def submit_error(self, n):
        self.con.write(f'ERROR:  {n:4} {messages(self.disk, 44, n) or "IN SUBSYSTEM: 44"}'.rstrip() + '\r')

    def GIO_READ_TRANSLATE(self, args=None):
        """The console's line editor: the prompt, the typed line echoed, BACKSPACE, and RETURN, which ends the line
        and is handed over with it. A line that starts %SUBMIT is not: its file's lines are read next. PAN/CTRL E
        ends the text: it is handed over too, with the end-of-file code (GIO_TRANSLATE 0730). A program that asks for
        one character gets the next key, which it echoes itself (the file utilities' Y or N answers, FLUMES 060e); a
        RETURN typed after it is not taken as the next answer. Graphic programs keep maestro.py's version, which hands
        over each key."""
        # TEC's keys in the text (mode 6, no echo) go that way too, but its command line and its questions are lines.
        screen = self.program == 'TEC' and args is None and self.w(7) & 8
        if self.program in GRAPHIC and not screen:
            return super().GIO_READ_TRANSLATE(args)
        if args is None:
            args = (self.p(0), self.p(2), self.w(4), self.w(5), self.w(6), self.p(8), self.p(10))
            echo = self.w(7) == 0 or bool(self.w(7) & 8)    # 0: the usual way (CMD_MAIN 0e2c); CMD_LOGIN_LOGOUT
                                                            # 078c clears bit 3 for the password
        else:
            echo = True
        echo = echo and self.con.echo
        buf, act, space, pre, cur, alt, port = args
        p = getattr(self, 'ports', {}).get(port[0])
        if p is not None and 'data' in p:       # a translate stream on a file: one line of it
            pos = p.get('pos', 0)
            line = bytes(p['data'][pos:pos + space])
            line = line[:line.find(b'\r') + 1] or line
            p['pos'] = pos + len(line)
            self.mem.write(buf[0], buf[1], line)
            self.mem.ww(*act, len(line))
            return OK if line else 0x101
        self._read_port = port
        show = self.con.write
        if screen and p is not None:            # on the program's screen as well, where the line is kept in p['out']
            self.console_port = p

            def show(text):
                self.con.write(text)
                for part in text.replace('\b \b', '\b'):
                    if part == '\b':
                        del p['out'][-1:]
                    elif part == '\r':
                        self.console_text(''.join(p['out']))
                        del p['out'][:]
                    else:
                        p['out'].append(part)
                self.echo(p)
        show(getattr(self, 'prompt', ''))
        if space == 1:
            k = self.next_key()
            if k != 13:
                self.con.answered = True
            self.mem.wb(*buf, k)
            self.mem.ww(*act, 1)
            return OK
        line = bytearray(self.mem.read(buf[0], buf[1], pre)) if pre else bytearray()
        show(line.decode('latin-1'))
        back = 0
        while True:
            k = self.next_key()
            if k in (13, 10):
                if not screen and line.lstrip(b' ').startswith(b'%SUBMIT '):
                    show('\r')
                    if self.con.source_keys() is self.con.keys:
                        self.con.history.append(bytes(line))
                    self.submit(line.decode('latin-1'))
                    line, back = bytearray(), 0
                    show(getattr(self, 'prompt', ''))
                    continue
                break
            if k == END_OF_TEXT and not screen:
                line.append(k)
                self.mem.write(buf[0], buf[1], bytes(line))
                self.mem.ww(*act, len(line))
                show('\r')
                return 0x101
            if screen and (k == 0x1b or k >= 0x80) and k != DITTO:      # an action key ends the line too
                line.append(k)
                self.mem.write(buf[0], buf[1], bytes(line))
                self.mem.ww(*act, len(line))
                return OK
            if k == EOF_KEY:
                self.mem.ww(*act, 0)
                show('\r')
                return 0x101
            if k == DITTO and echo and not back < len(self.con.history):
                continue
            if k == DITTO and echo:
                back += 1
                show('\b \b' * len(line))
                line = bytearray(self.con.history[-back])
                show(line.decode('latin-1'))
            elif k in (8, 0x7f):
                if line:
                    del line[-1]
                    if echo:
                        show('\b \b')
            elif 0x20 <= k < 0x7f and len(line) < space - 1:
                line.append(k)
                if echo:
                    show(chr(k))
        show('\r')
        if echo and line and self.con.source_keys() is self.con.keys and bytes(line) not in self.con.history[-1:]:
            self.con.history.append(bytes(line))
        line.append(13)
        self.mem.write(buf[0], buf[1], bytes(line))
        self.mem.ww(*act, len(line))
        return OK

    def next_key(self):
        while True:
            k = self.keys.pop(0) if getattr(self, 'keys', None) else self.con.key()
            if k is None:
                raise WaitingForKeys('no more input')
            if isinstance(k, int):
                answered, self.con.answered = self.con.answered, False
                if not (k == 13 and answered):
                    return k

    # ---- files ------------------------------------------------------------------------------------------------------------
    # Codes of Maestro's directory manager and file system: 0xff00 - n - ... as SYS_CHECK_EXCEPTION reads them, message
    # n of /SYSERR's file for subsystem 7 (0xfedb is message 0x25, "FILENAME NOT FOUND").
    NOT_FOUND = 0xfedb
    NO_DIRECTORY = 0xfed6
    NO_FILE = 0xfed5                            # "UNDEFINED FILE": opening, erasing, renaming (DBXMAI 1180 makes a new
                                                # file for it and 0xfed6, not for 0xfedb, which lookups give)
    CONFLICT = 0xfed4
    NOT_EMPTY = 0xfed1
    PROTECTED = 0xfef6                          # "PROTECTION INVALIDATES OPERATION": also a read-only floppy's answer

    def absent(self, host, code=None):
        return (code or self.NOT_FOUND) if os.path.isdir(os.path.dirname(host)) else self.NO_DIRECTORY

    def locate(self, path):
        """(path structure) -> (its text, the file on this computer)."""
        text = self.path_text(path)
        return text, self.host_path(text)

    def record(self, host):
        """The 120-byte directory record of a file, as FSYS keeps it: +8 owner, +0xa group, +0xb allocation factor,
        +0xe type and access mask, +0x10 day, month, year, +0x14 hour, minute, +0x16 a directory's number of chunks
        (0xffff for a file), +0x18 size, +0x1c block numbers (none here), +0x54 the label."""
        date, mask, owner, group, caf = self.disk.describe(host)
        if os.path.isdir(host):
            chunks = -(-len(self.disk.entries(host)) // 24)
            mask, size = mask | 0x8000, 0xe00 * chunks
        else:
            chunks, size = 0xffff, os.path.getsize(host)
        return struct.pack('<8xHBB2xHBBBxBBHI', owner, group, caf, mask & 0xffff, date.day, date.month,
                           max(date.year - 1900, 0) & 0xff, date.hour, date.minute, chunks, size).ljust(120, b'\0')

    def put_status(self, out, host, size=None):
        """The 16-byte status FSYSP6 02a7 makes: a byte (0: the file is closed), the allocation factor, then 14 bytes
        of the record from +0xe."""
        rec = bytearray(self.record(host))
        if size is not None:
            rec[0x18:0x1c] = struct.pack('<I', size)
        self.mem.write(out[0], out[1], bytes([0, rec[0xb]]) + bytes(rec[0xe:0x1c]))
        return OK

    def FILE_NAME_STATUS(self):
        """(&status, path, context)."""
        text, host = self.locate(self.p(2))
        if not self.inside_root(host) or not os.path.exists(host):
            return self.absent(host)
        return self.put_status(self.p(0), host)

    def FILE_STATUS(self):
        """(&status, handle, context)."""
        f = self.file(self.p(2))
        return self.put_status(self.p(0), f['host'], None if f.get('dir') else len(f['data']))

    def FILE_NAME_FDB(self):
        """(&record, path, context): the file's whole directory record (FILE_INTERFACES3 07e6, 0x78 bytes)."""
        text, host = self.locate(self.p(2))
        if not self.inside_root(host) or not os.path.exists(host):
            return self.absent(host)
        self.mem.write(*self.p(0), self.record(host))
        return OK

    def FILE_FIND(self):
        """(flag, &count, names or null, path, context): the names in the path's directory that match its last one
        (* and ? allowed). The count comes in as the room for names (0x120) and goes out as the number found; a name's
        22 bytes are a word (its number, as far as is known) and the length-prefixed name. With no match it is
        0xfedb, which COPY (0b71) and SCAN (FLUINV 08ae) take quietly. 0xfeff is not that answer: it means the
        directory's handle is stale, and UTDSTK 025f then opens the directory and asks again."""
        cnt, names, path = self.p(1), self.p(3), self.p(5)
        text = self.path_text(path)
        parts = text.replace('/', ' ').split()
        host = self.disk.host(parts[:-1])
        if not parts or not os.path.isdir(host) or not self.inside_root(host):
            return self.NO_DIRECTORY
        found = [n for n, _, _ in self.disk.entries(host) if disk_module.matches(parts[-1], n)]
        if not found:
            return self.NOT_FOUND
        found = found[:max(self.mem.rw(*cnt), 1)]
        self.mem.ww(*cnt, len(found))
        if names != (0, 0):
            for i, n in enumerate(found):
                b = n.encode('latin-1')
                self.mem.write(names[0], names[1] + 22 * i,
                               struct.pack('<HB', i + 1, len(b)) + b.ljust(19, b' '))
        return OK

    def FILE_OPEN(self):
        """(&handle, mode, path, context)."""
        text, host = self.locate(self.p(3))
        if not self.inside_root(host) or not os.path.exists(host):
            self.log(f'          cannot open {text!r}')
            return self.absent(host, self.NO_FILE)
        return super().FILE_OPEN()

    def FILE_RD_LABEL(self):
        """(&label, handle, context): the 0x24 bytes at the end of the file's record. The release's are all 0."""
        self.file(self.p(2))
        self.mem.write(*self.p(0), bytes(0x24))
        return OK

    def FILE_WR_LABEL(self):
        """(&label, handle, context): accepted and not kept; nothing on the release disks has one."""
        self.file(self.p(2))
        return OK

    def FILE_SET_MASK(self):
        """(mask, handle, context)."""
        f = self.file(self.p(1))
        if not self.writable(f['host']):
            return self.PROTECTED
        self.disk.set_attributes(f['host'], self.w(0), *self.disk.describe(f['host'])[2:])
        self.disk.save_attributes()
        return OK

    def file(self, handle):
        f = getattr(self, 'files', {}).get(handle[0])
        if f is None:
            raise NoHandle(handle)
        return f

    def changing(self, handle):
        """May the open file be written?"""
        return self.writable(self.file(handle)['host'])

    def FILE_WRITE(self):
        return super().FILE_WRITE() if self.changing(self.p(6)) else self.PROTECTED

    def FILE_TRUNCATE(self):
        return super().FILE_TRUNCATE() if self.changing(self.p(2)) else self.PROTECTED

    def FILE_EXPAND(self):
        return super().FILE_EXPAND() if self.changing(self.p(2)) else self.PROTECTED

    def FILE_APPEND(self):
        """(&length, buffer, &position, handle, context): write at the end; the position comes back after it."""
        lenp, buf, posp, h = self.p(0), self.p(2), self.p(4), self.p(6)
        if not self.changing(h):
            return self.PROTECTED
        f = self.file(h)
        f['data'] += self.mem.read(buf[0], buf[1], self.mem.rw(*lenp))
        f['dirty'] = True
        self.put_dword(posp, len(f['data']))
        return OK

    def FILE_FILCR(self):
        """(mask, allocation factor, w2, path, context): create an empty file."""
        text, host = self.locate(self.p(3))
        if not os.path.isdir(os.path.dirname(host)):
            return self.NO_DIRECTORY
        if not self.writable(host):
            return self.PROTECTED
        if os.path.isdir(host):
            return self.CONFLICT
        return super().FILE_FILCR()

    def FILE_DIRCR(self):
        """(mask, path, context): create a directory."""
        text, host = self.locate(self.p(1))
        if os.path.exists(host):
            return self.CONFLICT
        if not os.path.isdir(os.path.dirname(host)):
            return self.NO_DIRECTORY
        if not self.writable(host):
            return self.PROTECTED
        os.mkdir(host)
        return OK

    def FILE_ERASE(self):
        """(path, context): erase a file, or a directory with nothing in it."""
        text, host = self.locate(self.p(0))
        if not self.inside_root(host) or not os.path.exists(host):
            return self.absent(host, self.NO_FILE)
        if not self.writable(host):
            return self.PROTECTED
        if os.path.isdir(host):
            if os.listdir(host):
                return self.NOT_EMPTY
            os.rmdir(host)
        else:
            os.remove(host)
        self.disk.forget(host)
        self.disk.save_attributes()
        self.log(f'          erased {text!r}')
        return OK

    def FILE_RENAME(self):
        """(new name, path, context)."""
        nm = self.p(0)
        new = self.mem.read(nm[0], nm[1] + 1, self.mem.rb(*nm)).decode('latin-1').strip()
        text, old = self.locate(self.p(2))
        if not disk_module.legal(new):
            return 0xfed2
        if not self.inside_root(old) or not os.path.exists(old):
            return self.absent(old, self.NO_FILE)
        to = os.path.join(os.path.dirname(old), new.upper())
        if not self.writable(old) or not self.writable(to):
            return self.PROTECTED
        if os.path.exists(to):
            return self.CONFLICT
        os.rename(old, to)
        self.disk.moved(old, to)
        self.disk.save_attributes()
        self.log(f'          renamed {text!r} to {new!r}')
        return OK

    def GIO_WRITE_DIRECT(self):
        p = getattr(self, 'ports', {}).get(self.p(7)[0])
        if p is not None and 'data' in p and not self.writable(p['host']):
            return self.PROTECTED
        return super().GIO_WRITE_DIRECT()

    def FILE_INITIATE(self):
        """(&context): the context block is 0x30c bytes; +0 and +4 point to its two request blocks (FILE_SYSTEM_
        INTERFACE1 00eb), where CMD_MAIN 0b62 stores the user's number (+8)."""
        sel = self.alloc(0x30c)
        self.put_ptr((sel, 0), sel, 0x1b)
        self.put_ptr((sel, 4), sel, 0x100)
        self.put_ptr((sel, 8), sel, 0x180)
        self.put_ptr(self.p(0), sel, 0)
        return OK

    def FILE_STARTUP(self):
        """(context)."""
        return OK


class NoHandle(Exception):
    """A file service got a handle that is not open."""


def checked(service):
    """Maestro's file services answer a null handle with 0xfec7 (FILE_INTERFACES3 0648). SOM asks for the status of a
    file it could not open and goes on from that code."""
    def call(self):
        try:
            return service(self)
        except NoHandle:
            return 0xfec7
    call.__doc__ = service.__doc__
    return call


for _name in ('FILE_STATUS', 'FILE_READ', 'FILE_WRITE', 'FILE_APPEND', 'FILE_TRUNCATE', 'FILE_EXPAND', 'FILE_SET_MASK',
              'FILE_RD_LABEL', 'FILE_WR_LABEL', 'FILE_START_READ', 'FILE_START_WRITE'):
    setattr(SandboxOS, _name, checked(getattr(SandboxOS, _name)))


_messages = {}


def messages(disk, sub, n):
    """Message n of a subsystem, or ''. /SYSERR ERR_nnn of the running disk (80-byte records) comes first. Maestro 4.05's
    own files for the shell and the file system (ERR_012, ERR_007 ...) are on none of the disks found; DNIX 5.01's
    /SYSERR50 has the same numbering, one quoted message a line, and its SYSERR.ELT says which name has which number."""
    if sub not in _messages:
        table = {}
        own = disk.host(['SYSERR', f'ERR_{sub:03}'])
        if os.path.isfile(own):
            with open(own, 'rb') as f:
                b = f.read()
            table = {i: b[80 * i:80 * i + 80].decode('latin-1').rstrip('\r\n ') for i in range(len(b) // 80)}
        else:
            folder = next((os.path.join(f, 'SYSERR50') for f in disk.floppies.values()
                           if os.path.isfile(os.path.join(f, 'SYSERR50', 'SYSERR.ELT'))), None)
            if folder:
                with open(os.path.join(folder, 'SYSERR.ELT'), encoding='latin-1', newline='') as f:
                    m = re.search(rf"SYS_(\w+)_ERR_FILE\s+LITERALLY\s+'{sub}'", f.read())
                # SYSERR.TXT itself is subsystem 1's: SYS
                name = m and ('SYSERR.TXT' if m[1] == 'SYS' else m[1] + 'ERR.TXT')
                if name and os.path.isfile(os.path.join(folder, name)):
                    with open(os.path.join(folder, name), encoding='latin-1', newline='') as f:
                        table = {i: t.strip().strip("'").strip() for i, t in enumerate(f.read().split('\r'))}
        _messages[sub] = table
    return _messages[sub].get(n, '')


def find_version(image):
    """Maestro's version line, as SYS_GET_VERSION returns it: segment 46's data +8 points to a pointer to it."""
    best = b''
    for n, name in image.maestro_names.items():
        b = bytes(image.maestro_bytes[n])
        at = b.find(b'MAESTRO')
        if at > 0 and b[at:at + 40].count(b' ') and len(b) >= at + b[at - 1] and 20 < b[at - 1] < 120:
            best = best or b[at:at + b[at - 1]]
    return best or b'MAESTRO II\r'


class Shell(SandboxOS):
    """Maestro's command interpreter. All its command library runs as Maestro's code on a real job context."""
    CODE = (101, 103, 105, 107, 109, 111, 113, 115, 261, 265, 271, 70, 79)
    STACK = 0x4000

    def __init__(self, disk, console, log=None, trace=False):
        mem = Memory()
        img = Image(mem, self.NATIVE, program=None, seeds=self.CODE + self.SEEDS, unstop=self.UNSTOP,
                    extra_stop=self.EXTRA_STOP, hooks=self.HOOKS)
        cpu = UCPU(mem)
        super().__init__(cpu, disk, console, log=log or (lambda m: None), native_services=img.services, image=img)
        self.trace = trace
        self.cmd_tables_built = True            # the shell builds them itself (CMD_MAIN 00c9)
        self.job = None
        stack = self.alloc(self.STACK)
        arg = self.alloc(0x80)                  # the far pointer CMD_MAIN 0002 passes on; never read by 097b
        cpu.s[SS], cpu.r[SP] = stack, self.STACK
        data = self.mseg(102)
        cpu.s[DS] = cpu.s[ES] = data
        cpu.push(arg)
        cpu.push(0)
        self.halt = self.alloc(16)
        self.mem.wb(self.halt, 0, 0xcc)
        cpu.push(self.halt)
        cpu.push(0)
        cpu.s[CS], cpu.ip = self.mseg(101), 0x97b

    def get_job_context(self):
        if not hasattr(self, 'job_context'):
            self.job_context = self.alloc(0x200)
        return self.job_context

    def run(self):
        while True:
            self.cpu.run(SLICE)

    # ---- launching programs ---------------------------------------------------------------------------------------------
    def EXEC_CREATE_LOADABLE_JOB(self):
        """(&job, job context, name text, 0, path): load a program as a new job (EXINFC 01ff sends the context, the
        name and the path to the executive, EXEC1)."""
        out, ctx, path = self.p(0), self.p(2), self.p(8)
        text = self.path_text(path)
        name = text.replace('/', ' ').split()[-1].upper()
        self.job = None
        if name == 'DRU' and not getattr(self, 'booted', False):
            # CMD_MAIN runs DRU, the disk checker, at start-up. It reads the raw disk, and there is none.
            self.booted = True
            self.log('          DRU skipped at start-up')
        else:
            host = self.host_path(text)
            if not os.path.isfile(host) or not self.inside_root(host):
                return 0xfef1
            try:
                self.job = Program(self, name, host, ctx)
            except (CPUError, RuntimeError, ValueError, IndexError, KeyError, struct.error, TypeError) as e:
                self.log(f'          cannot load {text}: {e!r}')
                self.con.write(f'*** {name} is not a program this Maestro can load ({e})\r')
                return 0xfef1
        self.mem.ww(*out, 1)
        return OK

    def EXEC_WAIT_LOADABLE_JOB(self):
        """(&context flag, &status, &word, job): run the job to its end. The status is what it gave
        EXEC_TERMINATE_JOB; the flag (1 or 2, set by CMD_SET_CONTEXT_FLAG) tells the shell to adopt the job's
        directory."""
        flag, status, word = self.p(0), self.p(2), self.p(4)
        f, st = 0, OK
        if self.job is not None:
            f, st = self.job.run()
            self.job = None
        self.mem.wb(*flag, f)
        self.mem.ww(*status, st)
        self.mem.ww(*word, 0)
        return OK


class Program(SandboxOS):
    """One launched program: its own memory, CPU and service layer, with a copy of the context the shell built."""

    def __init__(self, shell, name, host, ctx):
        self.shell, self.shell_ctx = shell, ctx
        mem = Memory()
        img = Image(mem, self.NATIVE, program=name, path=host, seeds=self.SEEDS, unstop=self.UNSTOP,
                    extra_stop=self.EXTRA_STOP, hooks=self.HOOKS)
        if name == 'SOM':
            import patches
            patches.apply(mem, img, ['somparent'])
        cpu = UCPU(mem)
        super().__init__(cpu, shell.disk, shell.con, log=shell.log, native_services=img.services, image=img,
                         program=name)
        self.trace = shell.trace
        self.files, self.adopted = {}, {}
        self.job_context = self.copy_context(ctx)
        self.keys, self.key_source = [], self.con.batch
        if name == 'DED':
            self.install_softkeys('/PROJECT DED_SOFT.SFK')
        if name == 'TEC':
            # TEC loads no colour map. The hardware keeps the last program's; here it is DED's, with white text and a
            # cyan cursor.
            self.palette = list(DED_COLOURS)
        img.start(cpu)

    # ---- the context (CMD_MAIN 0759 builds it, CMDPRS and CMD_UTILITY fill it) -------------------------------------------
    def copy_context(self, ctx):
        """Copy the shell's job context into this program's memory: the block itself, its eight port descriptors, the
        directory context (+0x3c) and the options (+0x44, and one pointer to each from +0x4a). Open directories in
        paths become handles of this program."""
        src, size = self.shell.mem, 0x300
        new = self.alloc(size)
        self.mem.write(new, 0, src.read(ctx[0], ctx[1], size))
        for off in self.PORT_FIELDS:
            old = (src.rw(ctx[0], ctx[1] + off + 2), src.rw(ctx[0], ctx[1] + off))
            if old == (0, 0):
                self.put_ptr((new, off), self.alloc(0x100), 0)
                continue
            d = self.alloc(0x100)
            self.mem.write(d, 0, src.read(old[0], old[1], 0x100))
            if self.mem.rb(d, 0) == self.PORT_FILE:
                self.adopt_handle((d, 5))
            self.put_ptr((new, off), d, 0)
        old = (src.rw(ctx[0], ctx[1] + 0x3e), src.rw(ctx[0], ctx[1] + 0x3c))
        self.dir_ctx = self.alloc(0x300)
        self.mem.write(self.dir_ctx, 0, src.read(old[0], old[1], 0x300))
        self.adopt_handle((self.dir_ctx, 0x41))
        self.put_ptr((new, 0x3c), self.dir_ctx, 0)
        self.shell_dir = old
        opt = (src.rw(ctx[0], ctx[1] + 0x46), src.rw(ctx[0], ctx[1] + 0x44))
        if opt != (0, 0):
            o = self.alloc(0x400)
            self.mem.write(o, 0, src.read(opt[0], opt[1], 0x400))
            self.put_ptr((new, 0x44), o, 0)
            for i in range(min(src.rw(ctx[0], ctx[1] + 0x48), 32)):
                at = 0x4a + 4 * i
                was = src.rw(ctx[0], ctx[1] + at)
                self.put_ptr((new, at), o, (was - opt[1]) & 0xffff)
        return new

    def directory_context(self):
        return self.dir_ctx, 0

    def adopt_handle(self, at):
        """Turn the shell's handle at this place into one of this program's. A handle copied to several places stays
        one handle: CMD_GET_FULL_FILE_DSC (CMD_ACCESS 06af) tells a path in the current directory by its handle being
        the context's."""
        sel = self.mem.rw(at[0], at[1] + 2)
        f = self.shell.files.get(sel) if sel else None
        if f is not None:
            if sel not in self.adopted:
                self.adopted[sel] = self.alloc(0x10)
                self.files[self.adopted[sel]] = dict(f, dirty=False)
            self.put_ptr(at, self.adopted[sel], 0)

    def return_directory(self):
        """The directory context goes back to the shell, which uses it when the job set its flag."""
        n = 0x45 + 20 * self.mem.rb(self.dir_ctx, 0x40)
        data = bytearray(self.mem.read(self.dir_ctx, 0, n))
        f = self.files.get(self.mem.rw(self.dir_ctx, 0x43))
        if f is not None and f.get('dir'):
            sel, off = self.shell.open_directory(f['path'], 3)
            data[0x41:0x45] = struct.pack('<HH', off, sel)
        self.shell.mem.write(self.shell_dir[0], self.shell_dir[1], bytes(data))

    def EXEC_TERMINATE_JOB(self):
        """(flag, status): EXINFC 0329 sends both to the executive, which hands them to whoever waits for the job."""
        self.ended = (self.w(0) & 0xff, self.w(1))
        raise Exit('EXEC_TERMINATE_JOB')

    def run(self):
        self.ended = (0, 0xfff7)
        self.con.started(self)
        try:
            while True:
                self.cpu.run(SLICE)
        except Exit:
            pass
        except CPUError as e:
            c = self.cpu
            self.con.write(f'\r*** {self.program} stopped: {e}\r')
            self.log(f'          at {c.state()} ({self.image.name(c.s[CS])})')
        self.con.unread(self.keys)              # typed ahead, and not read by the program
        self.FILE_SYNC()
        self.return_directory()
        self.con.finished(self)
        return self.ended


def main():
    ap = argparse.ArgumentParser(description="Maestro's command shell on a sandbox disk")
    ap.add_argument('--disk')
    ap.add_argument('--reset', action='store_true')
    ap.add_argument('--trace', action='store_true', help='log every service call to the terminal')
    ap.add_argument('--png', help='when the input ends, save the running program\'s screen here')
    ap.add_argument('-i', '--interactive', action='store_true', help='go on from the terminal after the -c lines')
    ap.add_argument('-c', '--command', action='append', default=[], help='a line to type; may be repeated')
    a = ap.parse_args()
    sys.stdout.reconfigure(errors='backslashreplace')
    d = disk_module.Disk(a.disk)
    if a.reset:
        d.reset()
    elif not d.exists():
        d.build()
    import run
    keys = []
    for c in a.command:                         # RETURN is added unless the text ends with a {button}, as in run.py
        keys += run.unescape(c) + ([] if c.endswith('}') else [13])
    con = Console(keys)
    if a.interactive or not a.command:
        def typed():
            try:
                line = input()
            except EOFError:
                return None
            return run.unescape(line) + ([] if line.endswith('}') else [13])
        con.source = typed
        con.echo = False                        # the terminal shows what is typed
    sh = Shell(d, con, log=print if a.trace else None, trace=a.trace)
    try:
        sh.run()
    except WaitingForKeys:
        print('\n[end of input]')
        if a.png and sh.job is not None:
            import render
            render.render_screen(sh.job, a.png)
    except CPUError as e:
        c = sh.cpu
        print(f'\nstopped: {e}\n  at {c.state()} ({sh.image.name(c.s[CS])})')


if __name__ == '__main__':
    main()
