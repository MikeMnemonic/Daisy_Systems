"""dnix.py: DNIX 5.01's system calls, done in Python.

A program calls DNIX with AH = library, AL = function and INT 1F, its arguments above the stub's return address. The handler
is the method named after the call (../calls.tsv). arg(i) is argument word i, the LAST one pushed being 0; the stub removes
the arguments itself. A method returns AX: 2 for done, or DNIX's error number. The argument layouts and error numbers are
read from the kernel (MAESTRO2.SYS) and are listed in ../DNIX_CALLS.md. A call without a method stops the run with its name.

Files: a DNIX path is looked up in the root folder first, then, for reading only, in the release disks. Nothing outside the
root folder is ever written.
"""
import fnmatch
import glob
import os
import re
import shutil
import struct
import sys
import tempfile
import time

from pcpu import HEAP, HIGH, OutOfMemory
from processes import BAD_PORT, DONE, END_OF_FILE, Exit, NotDone, Port, Processes
from program import HERE, Program
from ucpu import AX, CS, DS, ES, SP, SS
from unicorn import x86_const as X

DISKS = os.path.join(HERE, '..', '..', 'Disk_Images', 'extracted')
# in order: the DNIX disks with whole copies (UNK06's XLAT.LIB is damaged), then the 5.01 application disks
LAYERS = ['UNK02', 'UNK13', 'UNK14', 'UNK07', 'UNK08', 'UNK09', 'UNK11', 'UNK19', 'UNK05', 'UNK10', 'UNK16', 'UNK00', 'UNK17',
          'UNK18', 'UNK15', 'UNK12', 'UNK20']
REPLACEMENTS = os.path.join(HERE, '..', 'unix_commands', 'root')     # NOT Daisy's: Unix V7 commands in place of some that are lost
FAIL = 0xFFFF
BAD_POSITION, BAD_WHENCE = 0xFED3, 0xFED4
NOT_FOR_THIS = 0xFEEA                                       # the call is not for this kind of port
BAD_SIGNAL, FIXED_SIGNAL = 0xFEF9, 0xFEF8
NOT_FOR_READING = 0xFEDB
NAME_TOO_LONG, BAD_NAME, ABOVE_ROOT, TOO_DEEP = 0xFEC8, 0xFED1, 0xFEF2, 0xFEF4      # the file description calls'
OTHER, NULL_NAME, BAD_MODE = 0xFEDC, 0xFEDD, 0xFEE5
# what the GIO calls make of the FILE calls' errors (GIO1 12ac): no such file, no such folder, bad name, the name is in use
NOT_FOUND, NO_SUCH_FOLDER, INVALID_NAME, NAME_IN_USE, NOT_ALLOWED = 0xFEEE, 0xFEF4, 0xFEDF, 0xFEE0, 0xFEFF
FILE_OPEN_NOW = 0xFEEF                                      # GIO calls': the file is open
CANNOT_LOAD = 0xFEED                                        # PRM_LOAD_PROGRAM's
MARK = rb'\?\?\?/&$_DATA_SEGMENT__HEADER_$&\?/?/?/'      # at the start of every shared library's data segment
# the FILE calls' own: no such file, no such folder, not found by the search of one folder, it exists already, a bad name
NO_FILE, NO_FOLDER, MISSING, EXISTS, BAD_FILE_NAME = 0xFED5, 0xFED6, 0xFEDB, 0xFED4, 0xFED7
NO_NETWORK = 0xFEAD
# FF00 less the place of the text in FILEERR.TXT, as the others above are: "directory not empty", "not mounted"
NOT_EMPTY, NO_VOLUME = 0xFED1, 0xFEE8
BIT_MAP = 0x1000                                            # words in the bit map of the one disk
NOT_FROM_TOP, CANNOT_CHANGE = 0xFEFB, 0xFEED                                        # PRM_PUT_CURRENT_DIR's
NO_ITEM, ITEM_EXISTS, OTHER_TYPE = 0xFEFC, 0xFEFD, 0xFFF8                           # the catalogue's
# the characters a file name may have (the kernel's table, UTL_FILE_UTILITIES_DATA)
NAME_CHARACTERS = '#$&*.0123456789:?ABCDEFGHIJKLMNOPQRSTUVWXYZ_abcdefghijklmnopqrstuvwxyz~'
# the kernel's flags for signals 0 to 16h (PRMSGN, at 6b:0000); bit 2: a program may set its own handler
SIGNALS = bytes.fromhex('0000070606060001060306060606070706060706060707')
DEVICES = '/DEV/NULL', '/DEV/TERM'                         # made by MKNOD in /ETC/RC on a real machine
ALL_MAY = 0x0EEE                                             # a protection that lets the owner, the group and others do all
MONTHS = 'JAN FEB MAR APR MAY JUN JUL AUG SEP OCT NOV DEC'.split()


class Refused(Exception):
    """A call that ends with an error number, found while its arguments are read."""

    def __init__(self, code):
        super().__init__(f'{code:04x}')
        self.code = code


class NeedsKey(Exception):
    """The program waits for a key in a window, and no more are to come."""


class DNIX(Processes):
    def __init__(self, cpu, root, cwd='/', out=None, stdin=b'', trace=None, now=None):
        self.cpu, self.mem = cpu, cpu.mem
        self.root = os.path.realpath(root)
        self.saved, self.problems = [], []                    # processes.py
        self.pids, self.limit = 1, 20_000_000_000             # the last process number given; instructions, for all processes
        self.fresh(1, 0, '')
        self.mask = self.error_number = self.reporting = self.user = self.group = 0
        self.cwd = self.resolve(cwd, '/')
        self.out = out or (lambda b: sys.stdout.buffer.write(b))
        self.stdin = stdin
        self.trace, self.now = trace, now
        self.ahead = 0                                        # of this computer's clock, in seconds: SYS_SET_TIME
        self.sizes = {}                                       # selector -> bytes, for the segments the program asked for
        # the three standard ports are one console, open both ways: DED reads its keys from port 1
        self.ports = {0: Port('input', None, 3, 4, refs=1), 1: Port('output', None, 3, 4, refs=1),
                      2: Port('messages', None, 3, 4, refs=1), 8: Port('window', None, 2, 5, refs=1), 9: Port('window', None, 2, 5, refs=1)}
        # 3 to 7 are taken too: the kernel gives a new port the lowest free number, and the shell only closes those above 9
        self.ports.update({n: Port('reserved', None, 3, 4, refs=1) for n in range(3, 8)})
        self.banner = bytearray(b' ' * 80)                    # the window's, where a program shows its version
        self.names = None                                     # the subsystems' names, when read
        self.objects = set()                                  # FILE objects (selectors)
        self.opened = {}                                      # file number -> the file FILE_OPEN opened
        self.file_numbers = {}                                # file -> the number in its port's status
        self.numbers = 0                                      # the last file number given; none is given to two files
        self.folder = self.number(Port(self.cwd, None, 0, 1)) if self.cwd != '/' else 0    # the current folder's; the top's is 0
        self.shared = {}                                      # the catalogue of all processes: name -> (type, value)
        self.programs = {}                                    # handle selector -> Program
        self.kernel_slots = 0x80
        self.calls = {}
        self.entries = {}                                     # a call's name -> where the kernel has it, argument bytes
        with open(os.path.join(HERE, '..', 'calls.tsv')) as f:
            next(f)
            for line in f:
                lib, fn, name, n, entry = line.split('\t')[:5]
                name = name or f'{lib}/{fn}'
                self.calls[(int(lib), int(fn))] = (name, int(n))
                self.entries[name] = entry, int(n)
        self.made = {}
        self.screen = None
        cpu.int_handler = self.interrupt

    def use_screen(self):
        """Start DNIX's screen manager and make the console a window, as it is on the workstation: the ports 0 to 9 are
        all the window the program was started in."""
        from screen import Screen
        self.screen = Screen(self)
        self.screen.start()
        console, _ = self.screen.open()
        self.screen.console = console                         # where the keyboard's records go in
        self.console = Port('console', None, 3, 5, console, refs=10)
        self.ports = dict.fromkeys(range(10), self.console)

    # ---- files -------------------------------------------------------------------------------------------------------
    @staticmethod
    def resolve(name, cwd):
        """A DNIX path made absolute, '.' and '..' taken out: it cannot lead above '/'."""
        parts = []
        for p in ((name if name.startswith('/') else cwd + '/' + name).split('/')):
            if p == '..':
                parts = parts[:-1]
            elif p not in ('', '.'):
                if any(c in p for c in '\\:*?"<>|') or p.strip('. ') == '':
                    raise ValueError(p)
                parts.append(p)
        return '/' + '/'.join(parts)

    def host(self, path):
        """The file for a path in the root folder; names are compared without regard to case."""
        at = self.root
        for p in path.strip('/').split('/'):
            if p:
                have = {n.upper(): n for n in os.listdir(at)} if os.path.isdir(at) else {}
                at = os.path.join(at, have.get(p.upper(), p))
        if os.path.commonpath([os.path.realpath(at), self.root]) != self.root:
            raise ValueError(path)
        return at

    def find(self, path):
        """(file, may be written) for a path that exists, or None."""
        h = self.host(path)
        if os.path.exists(h):
            return h, True
        for top in self.layers():
            h = os.path.join(top, *path.strip('/').split('/'))
            if path != '/' and os.path.exists(h):
                return h, False
        return None

    @staticmethod
    def layers():
        yield from sorted(glob.glob(os.path.join(DISKS + '_joined', '*DAISY1_*')))       # files put together from damaged copies
        for d in LAYERS:
            yield from glob.glob(os.path.join(DISKS, f'*DAISY1__{d}_*'))
        yield REPLACEMENTS

    def listing(self, path):
        """What is in a folder, in the root and on all the release disks: name -> file."""
        out = {}
        for top in (self.host(path), *(os.path.join(t, *path.strip('/').split('/')) for t in self.layers())):
            if os.path.isdir(top):
                for n in sorted(os.listdir(top)):
                    if n.upper() not in (k.upper() for k in out):
                        out[n] = os.path.join(top, n)
        return out

    def missing(self, path, file=MISSING, folder=NO_FOLDER):
        """The error for a path that is not there: is it the last name, or a folder before it?"""
        up = self.find(os.path.dirname(path))
        return file if up and os.path.isdir(up[0]) else folder

    def in_use(self, h):
        return any(p.f and isinstance(p.f.name, str) and os.path.realpath(p.f.name) == os.path.realpath(h)
                   for p in [*(p for t in self.tables() for p in t.values()), *self.opened.values()])

    def make_room(self, path):
        """The file to create for a path: its folder must exist. A folder of the release disks, such as /TEMP, is made in the
        root. None if there is no such folder."""
        parent = os.path.dirname(path)
        folder = self.find(parent)
        if not folder or not os.path.isdir(folder[0]):
            return None
        if not folder[1]:
            os.makedirs(self.host(parent))
        return self.host(path)

    def next_number(self):
        self.numbers += 1
        return self.numbers & 0xff | self.numbers >> 8 << 16

    def number(self, port):
        """Give an open file or folder a number. DNIX's is its place on the disk; this emulator counts, but a folder keeps its
        number for the whole run, also when closed: FIG uses the number of the folder it was started in after it has changed
        folders. The second byte stays 0: anything else there means a file on the network."""
        if port.kind == 1:
            for n, p in self.opened.items():
                if p.kind == 1 and p.name.upper() == port.name.upper():
                    return n
        n = self.next_number()
        self.opened[n] = port
        if port.kind != 1:
            self.opened_here.add(n)
        return n

    def device(self, path, mode):
        """The two device files that work without a driver: /DEV/NULL and /DEV/TERM, the window or the console."""
        if path == '/DEV/NULL':
            return Port(path, None, mode, 4)
        if self.screen:
            return self.console
        return Port(path, None, mode, 4)

    def open_file(self, name, mode, create=False):
        """A port number, or an error."""
        if not name:
            return None, NULL_NAME
        if mode not in (1, 2, 3):
            return None, BAD_MODE
        try:
            path = self.resolve(name, self.cwd)
            if path.upper() in DEVICES:
                if create:
                    return None, NAME_IN_USE
                return self.new_port(self.device(path.upper(), mode)), DONE
            if create:
                h = self.host(path)
                if os.path.exists(h):
                    return None, NAME_IN_USE
                if not self.make_room(path):
                    return None, NO_SUCH_FOLDER
                f = open(h, 'w+b', 0)
                return self.new_port(Port(path, f, mode)), DONE
            found = self.find(path)
        except ValueError:
            return None, INVALID_NAME
        if not found:
            return None, self.missing(path, NOT_FOUND, NO_SUCH_FOLDER)
        h, ours = found
        if os.path.isdir(h):
            return self.new_port(Port(path, None, mode, 1)), DONE
        if not ours and mode != 1:
            return None, NOT_ALLOWED
        return self.new_port(Port(path, open(h, 'rb' if mode == 1 else 'r+b', 0), mode)), DONE

    # ---- the call ----------------------------------------------------------------------------------------------------
    def arg(self, i):
        return self.mem.rw(self.cpu.s[SS], self.cpu.r[SP] + 4 + 2 * i)

    def dword(self, i):
        return self.arg(i) | self.arg(i + 1) << 16

    def ptr(self, i):
        return self.arg(i + 1), self.arg(i)

    def text(self, length, i):
        s = self.mem.read(*self.ptr(i), self.arg(length)).decode('latin-1')
        self.said = f'  {s!r}'
        return s

    def put(self, i, *words):
        seg, off = self.ptr(i)
        for k, w in enumerate(words):
            self.mem.ww(seg, off + 2 * k, w)

    def interrupt(self, cpu, n):
        if n != 0x1f:
            return self.exception(n)
        ax = cpu.r[AX]
        name, size = self.calls.get((ax >> 8, ax & 0xff), (f'{ax >> 8}/{ax & 0xff}', 0))
        was, self.cpu = self.cpu, cpu                         # the caller may be the kernel's screen manager, on its own engine
        try:
            cpu.r[AX] = self.call(name, size)
        finally:
            self.cpu = was

    def call(self, name, size):
        """Do a system call whose arguments are on the stack of self.cpu; returns AX."""
        cpu = self.cpu
        self.made[name] = self.made.get(name, 0) + 1
        fn = getattr(self, name, None) if name[0].isalpha() else None
        words = ' '.join(f'{self.arg(i):04x}' for i in range(size // 2))
        if fn is None:
            ret = self.mem.rw(cpu.s[SS], cpu.r[SP]), self.mem.rw(cpu.s[SS], cpu.r[SP] + 2)
            raise NotDone(f'{name} is not done yet; arguments {words}; called from {self.where(ret[1], ret[0])}')
        self.said = ''
        try:
            r = fn()
        except Refused as e:
            r = e.code
        if self.trace:
            self.trace(f'{f"{self.pid}: " if self.pid > 1 else ""}{name}({words}) = {r:04x}{self.said}')
        return r

    def exception(self, n):
        """A processor exception: pass it to the program's own handler, if it set one."""
        cpu = self.cpu
        at = self.where(cpu.s[CS], cpu.ip)
        off, seg = self.vectors.get(n, (0, 0))
        if not seg:
            raise NotDone(f'interrupt {n:#x} at {at}, and the program has no handler for it')
        if self.trace:
            self.trace(f'interrupt {n:#x} at {at}')
        for v in (cpu.uc.reg_read(X.UC_X86_REG_FLAGS), cpu.s[CS], cpu.ip):
            cpu.push(v)
        cpu.s[CS], cpu.ip = seg, off

    def where(self, sel, off):
        for p in self.programs.values():
            w = p.where(sel)
            if w:
                return f'{os.path.basename(p.path)} segment {w[0]} {w[1]}:{off:04x}'
        return f'{sel:04x}:{off:04x}'

    # ---- 0: files and devices ----------------------------------------------------------------------------------------
    def GIO_OPEN(self, create=False):
        """port out [0-1], mode [2], parameters or 0 [3-4], name length [5], name [6-7]. Without a name it opens a window, and
        the parameters are its kind and place (WDW 07d4)."""
        if self.screen and not (self.arg(5) and (self.arg(6) or self.arg(7))):
            seg, off = self.ptr(3)
            p = self.mem.read(seg, off, 11) if seg or off else None
            self.said = f'  a window {p.hex(" ") if p else ""}'
            if self.arg(2) not in (1, 2, 3):
                return BAD_MODE
            window, err = self.screen.open(self.arg(2), p)
            if window:
                self.put(0, self.new_port(Port('a window', None, self.arg(2), 5, window)))
            return err
        port, err = self.open_file(self.text(5, 6), self.arg(2), create)
        if port is not None:
            self.put(0, port)
        return err

    def GIO_CREATE(self):
        return self.GIO_OPEN(create=True)

    def GIO_CREATE_NEW(self):
        """port out [0-1], mode [2], what to do with an old file of that name (a byte) [3], its type and protection [4-5], name length
        [6], name [7-8] (GIO1 0146). FF: the old file becomes the .BAK; anything else: it is deleted. The protection is not kept."""
        try:
            path = self.resolve(self.text(6, 7), self.cwd)
            old = path.upper() not in DEVICES and self.find(path)
        except ValueError:
            old = None                                        # open_file finds the name bad too
        if old and os.path.isdir(old[0]):
            return 0xfef5
        if old and old[1] and self.in_use(old[0]):
            return FILE_OPEN_NOW
        if old and self.arg(3) & 0xff == 0xff:                # GIOTEMP 0002: .BAK replaces the extension; 19 characters at most
            stem, name = os.path.split(path)
            name = (name[:name.rindex('.')] if '.' in name else name)[:15] + '.BAK'
            backup = self.make_room(stem.rstrip('/') + '/' + name)
            if os.path.isdir(backup) or self.in_use(backup):
                return FILE_OPEN_NOW
            shutil.copyfile(old[0], backup)
        if old and old[1]:
            os.remove(old[0])
        port, err = self.open_file(self.text(6, 7), self.arg(2), create=True)
        if port is not None:
            self.put(0, port)
        return err

    def GIO_CREATE_TEMP(self):
        """port out, or 0 for none [0-1], name length out [2-3], name out [4-5], mode [6], parameters [7-8]: a new file /TEMP/ and ten
        digits, which the kernel takes from the clock (GIO1 02e3). The name is in a segment of its own."""
        for n in range(1, 1 << 16):
            name = f'/TEMP/{n:010d}'
            if not self.find(name):
                break
        h = self.make_room(name)
        if not h:
            return NO_SUCH_FOLDER
        open(h, 'wb').close()
        if self.arg(0) or self.arg(1):
            port, err = self.open_file(name, self.arg(6))
            if port is None:
                os.remove(h)
                return err
            self.put(0, port)
        seg = self.mem.alloc(len(name))
        self.sizes[seg] = len(name)
        self.mem.write(seg, 0, name.encode())
        self.put(4, 0, seg)
        self.put(2, len(name))
        self.said = f'  {name}'
        return DONE

    def GIO_RENAME(self):
        """new name's length [0], new name [1-2], name length [3], name [4-5]: another name in the same folder (GIO1 045e)."""
        new = self.text(0, 1)
        if len(new) >= 0x14:
            return INVALID_NAME
        try:
            path = self.resolve(self.text(3, 4), self.cwd)
            h = self.host(path)
            to = self.host(self.resolve(new, os.path.dirname(path)))
        except ValueError:
            return INVALID_NAME
        self.said = f'  {path!r} to {new!r}'
        if not os.path.exists(h):
            return self.missing(path, NOT_FOUND, NO_SUCH_FOLDER)
        if os.path.exists(to):
            return NAME_IN_USE
        if self.in_use(h):
            return OTHER
        os.rename(h, to)
        return DONE

    def GIO_DELETE(self):
        """name length [0], name [1-2]."""
        try:
            path = self.resolve(self.text(0, 1), self.cwd)
            h = self.host(path)
        except ValueError:
            return INVALID_NAME
        if not os.path.exists(h):
            return self.missing(path, NOT_FOUND, NO_SUCH_FOLDER)
        if os.path.isdir(h):                                  # GIO1 06da: FILE_ERASE's FEE5 and FEE6
            return 0xfef5
        if self.in_use(h):
            return FILE_OPEN_NOW
        os.remove(h)
        return DONE

    def GIO_CLOSE(self):
        return self.close_port(self.arg(0)) if self.arg(0) in self.ports else BAD_PORT

    def GIO_READ(self):
        """count out [0-1], n [2], buffer [3-4], port [5]."""
        self.put(0, 0)
        port = self.ports.get(self.arg(5))
        if port is None or not port.mode & 1:
            return BAD_PORT
        n = self.arg(2)
        if port.f:
            b = port.f.read(n)
        elif port.pipe is not None:
            b = bytes(port.pipe[:n])
            del port.pipe[:n]
        elif port.window:
            r, n = self.screen.read(port.window, *self.ptr(3), n)
            self.put(0, n)
            return r
        elif port.name == '/DEV/NULL':
            b = b''
        elif port.kind == 4:                                  # the console gives a line at a time
            end = self.stdin.find(b'\r') + 1 or len(self.stdin)
            b, self.stdin = self.stdin[:min(n, end)], self.stdin[min(n, end):]
        else:
            raise NotDone(f'reading the directory {port.name}')
        self.mem.write(*self.ptr(3), b)
        self.put(0, len(b))
        return DONE if b or not n else END_OF_FILE

    def GIO_READ_THROUGH_BYTE(self):
        """count out [0-1], room [2], buffer [3-4], byte [5], port [6]: read up to and including the byte."""
        return self.read_through(struct.pack('<HB', 1, self.arg(5) & 0xff), self.arg(6))

    def GIO_READ_THROUGH_MULTIPLE_BYTE(self):
        """The same, but [5-6] points to a count and that many bytes, any of which ends the read; port [7]."""
        seg, off = self.ptr(5)
        return self.read_through(self.mem.read(seg, off, 2 + self.mem.rw(seg, off)), self.arg(7))

    def read_through(self, ends, n):
        """ends: a count, a word, and as many bytes."""
        port = self.ports.get(n)
        if port is None:
            return BAD_PORT
        self.put(0, 0)
        if not port.mode & 1:
            return NOT_FOR_READING
        room = self.arg(2)
        if port.f:
            b = port.f.read(room)
        elif port.pipe is not None:
            b = bytes(port.pipe[:room])
        elif port.window:
            seg = self.mem.alloc(len(ends))
            self.mem.write(seg, 0, ends)
            r, n = self.screen.read(port.window, *self.ptr(3), room, (seg, 0))
            self.mem.release(seg)
            self.put(0, n)
            return r
        elif port.name == '/DEV/NULL':
            b = b''
        elif port.kind == 4:
            b = self.stdin[:room]
        else:
            raise NotDone(f'reading the directory {port.name}')
        found = [b.index(e) + 1 for e in set(ends[2:]) if e in b]
        n = min(found) if found else len(b)
        if port.f:
            port.f.seek(n - len(b), 1)
        elif port.pipe is not None:
            del port.pipe[:n]
        else:
            self.stdin = self.stdin[n:]
        self.mem.write(*self.ptr(3), b[:n])
        self.put(0, n)
        return DONE if n or not room else END_OF_FILE

    def GIO_COPY(self):
        """count out [0-1], n [2], to port [3], from port [4] (GIO3 1cae)."""
        self.put(0, 0)
        to, source = self.ports.get(self.arg(3)), self.ports.get(self.arg(4))
        if to is None or source is None:
            return BAD_PORT
        if to is source:
            return 0xfee4
        if not source.mode & 1:
            return NOT_FOR_READING
        if not to.mode & 2:
            return 0xfeda
        if not (source.f and to.f):                           # a port without a buffer
            return NOT_FOR_THIS
        b = source.f.read(self.arg(2))
        to.f.write(b)
        self.put(0, len(b))
        return DONE if b or not self.arg(2) else END_OF_FILE

    def GIO_WRITE(self):
        """count out [0-1], n [2], buffer [3-4], port [5]."""
        self.put(0, 0)
        port = self.ports.get(self.arg(5))
        if port is None or not port.mode & 2 or port.kind == 1:
            return BAD_PORT
        b = self.mem.read(*self.ptr(3), self.arg(2))
        if port.f:
            port.f.write(b)
        elif port.pipe is not None:
            port.pipe += b
        elif port.window:
            r, n = self.screen.write(port.window, *self.ptr(3), self.arg(2))
            self.put(0, n)
            return r
        elif port.name != '/DEV/NULL':
            self.out(b)
        self.put(0, len(b))
        return DONE

    def GIO_SET_POSITION(self):
        """distance [0-1], from [2] (0 the start, 1 the end going back, 2 here, 3 here going back), port [3]."""
        port = self.ports.get(self.arg(3))
        if port is None or not port.f:
            return BAD_PORT
        d, whence = self.dword(0), self.arg(2)
        if whence > 3:
            return BAD_WHENCE
        size = os.fstat(port.f.fileno()).st_size if port.mode == 1 else (port.f.flush(), os.fstat(port.f.fileno()).st_size)[1]
        here = port.f.tell()
        to = (d, size - d, here + d, here - d)[whence]
        if not 0 <= to <= size:
            return BAD_POSITION
        port.f.seek(to)
        return DONE

    def GIO_GET_POSITION(self):
        """position out, a dword [0-1], port [2]."""
        port = self.ports.get(self.arg(2))
        if port is None or not port.f:
            return BAD_PORT
        at = port.f.tell()
        self.put(0, at & 0xffff, at >> 16)
        return DONE

    def GIO_TRUNCATE(self):
        port = self.ports.get(self.arg(0))
        if port and port.name == '/DEV/NULL':                 # the shell does it for > /DEV/NULL
            return DONE
        if port is None or not port.f or not port.mode & 2:
            return BAD_PORT
        port.f.truncate()
        return DONE

    def GIO_EXPAND(self):
        """size [0-1], port [2]: reserve room on the disk. Nothing to do here."""
        return DONE if self.arg(2) in self.ports else BAD_PORT

    def GIO_RESIZE_BUFFERS(self):
        """how many [0], their size [1], port [2]. Nothing to do here: the PC keeps the buffers."""
        return DONE if self.arg(2) in self.ports else BAD_PORT

    def GIO_ISSUE_SPECIAL_REQUEST(self):
        """result out [0-1], record length [2], record [3-4], request [5], port [6]. WIO.LIB's requests to a window.
        0x130 sets the window's banner: record +9 column + 3, +D length, +F pointer."""
        port = self.ports.get(self.arg(6))
        if port is None:
            return BAD_PORT
        if port.window:
            record = self.mem.read(*self.ptr(3), self.arg(2))
            self.said = f'  request {self.arg(5):x} {record[:0x40].hex(" ", 2)}'
            result, record = self.screen.request(port.window, self.arg(5), record)
            self.said += f' -> {result:04x} {record[:0x40].hex(" ", 2)}'
            self.mem.write(*self.ptr(3), record)
            self.put(0, result)
            return DONE
        if port.kind != 5 or self.arg(5) != 0x130:
            return NOT_FOR_THIS
        seg, off = self.ptr(3)
        col, _, n, at, where = struct.unpack('<5H', self.mem.read(seg, off + 9, 10))
        col -= 3
        self.banner[col:col + n] = self.mem.read(where, at, n)
        self.put(0, DONE)
        return DONE

    def GIO_SET_CONTROL(self):
        """n [0], request [1-2], port [3]. For a window the kernel knows 5010/5011 and 5020/5021, which clear and set two of its switches
        (WDW 0da5); SETCOLOR sends them."""
        port = self.ports.get(self.arg(3))
        if port is None:
            return BAD_PORT
        if self.mem.rw(*self.ptr(1)) in (0x8010, 0x8011):       # a switch that every port has; what it does is not traced
            return DONE
        if not port.window:
            return NOT_FOR_THIS
        return self.screen.control(port.window, *self.ptr(1), self.arg(0))

    def status(self, kind, mode, size, when=0, number=0):
        """The status record, as far as it is read: +0 type, +2 open mode, +6 the file's number, if asked by port, +0A protection, +0C user, +0E group, +16 size in bytes, +1E, +22
        and +26 its times, in seconds since 1970 (GIO1 08d8). Protections are not kept: everybody may do everything."""
        b = bytearray(0x42)
        struct.pack_into('<HH', b, 0, kind, mode)
        if kind < 2:
            struct.pack_into('<H', b, 0xa, ALL_MAY | 0x8000 * kind)
        struct.pack_into('<I', b, 6, number)
        struct.pack_into('<I', b, 0x16, size)
        struct.pack_into('<3I', b, 0x1e, *[int(when)] * 3)
        return bytes(b)

    def GIO_GET_PORT_STATUS(self):
        """n [0], buffer [1-2], port [3]."""
        port = self.ports.get(self.arg(3))
        if port is None:
            return BAD_PORT
        if port.window:
            return self.screen.status(port.window, *self.ptr(1), self.arg(0))
        size = when = number = 0
        if port.f:
            if port.mode & 2:
                port.f.flush()
            st = os.fstat(port.f.fileno())
            size, when = st.st_size, st.st_mtime
            file = os.path.normcase(os.path.realpath(port.f.name))
            if file not in self.file_numbers:
                self.file_numbers[file] = self.next_number()
            number = self.file_numbers[file]
        n = min(self.arg(0), 0x14) if port.pipe is not None else self.arg(0)
        self.mem.write(*self.ptr(1), self.status(port.kind, port.mode, size, when, number)[:n])
        return DONE

    def GIO_GET_STATUS(self):
        """n [0], buffer [1-2], name length [3], name [4-5]."""
        try:
            path = self.resolve(self.text(3, 4), self.cwd)
            found = self.find(path)
        except ValueError:
            return INVALID_NAME
        if path.upper() in DEVICES:
            self.mem.write(*self.ptr(1), self.status(4, 0, 0)[:self.arg(0)])
            return DONE
        if not found:
            return self.missing(path, NOT_FOUND, NO_SUCH_FOLDER)
        folder = os.path.isdir(found[0])
        self.mem.write(*self.ptr(1), self.status(int(folder), 0, 0 if folder else os.path.getsize(found[0]),
                                                         os.path.getmtime(found[0]))[:self.arg(0)])
        return DONE

    # ---- 2: files through a FILE object ------------------------------------------------------------------------------
    # The kernel's procedures put their arguments in the FILE object's records and send them to its file task. Here the work is
    # done at once. A file's number is a dword; its second byte must be 0 (otherwise it is a file on the network).
    def FILE_INITIATE(self):
        """object out [0-1]: make a FILE object, 312h bytes (FILE_SYSTEM_INTERFACE1 00ff). It holds pointers to five records
        inside itself. The kernel also makes three mailboxes (pointers at 0C, 10 and 14) to pass them to its file tasks;
        there are no tasks here, so these stay 0."""
        try:
            p = self.mem.alloc(0x312)
        except OutOfMemory:
            return OTHER
        self.mem.add(p, bytes(0x312))
        for at, record in ((0x00, 0x21), (0x04, 0x55), (0x18, 0xa4), (0x1c, 0x287), (0x08, 0x2aa)):
            self.mem.ww(p, at, record)
            self.mem.ww(p, at + 2, p)
        self.objects.add(p)
        self.put(0, 0, p)
        return DONE

    def FILE_TERMINATE(self):
        """object [0-1]: delete it (0398). The kernel refuses, with FECD, while a transfer is going on; here none ever is."""
        if self.arg(0) or self.arg(1) not in self.objects:
            return OTHER
        self.objects.remove(self.arg(1))
        self.mem.release(self.arg(1))
        return DONE

    def described(self, i):
        """The path of the file description at argument [i, i+1]. Bit 7 of a name's length is set for a folder that FILE_FIND found."""
        seg, off = self.ptr(i)
        base = self.mem.rw(seg, off + 1) | self.mem.rw(seg, off + 3) << 16
        names = [self.mem.read(seg, off + 6 + 20 * k, self.mem.rb(seg, off + 5 + 20 * k) & 0x7f).decode('latin-1')
                 for k in range(self.mem.rb(seg, off))]
        if base and (base not in self.opened or self.opened[base].kind != 1):
            raise NotDone(f'a file description that starts from folder number {base:#x}')
        top = self.opened[base].name if base else '/'
        self.said = f'  {"/".join([top.rstrip("/"), *names]) or "/"!r}'
        return self.resolve('/'.join(names) or '.', top)

    def described_pattern(self, i):
        """The folder of a description whose last name is a pattern, and the pattern."""
        seg, off = self.ptr(i)
        n = self.mem.rb(seg, off)
        if not n:
            raise Refused(BAD_FILE_NAME)
        at = off + 5 + 20 * (n - 1)
        pattern = self.mem.read(seg, at + 1, self.mem.rb(seg, at)).decode('latin-1')
        self.mem.wb(seg, off, n - 1)                          # read the folder's part as any other description
        try:
            path = self.described(i)
        except ValueError:
            raise Refused(BAD_FILE_NAME) from None
        finally:
            self.mem.wb(seg, off, n)
        self.said += f' {pattern!r}'
        return path, pattern

    def opened_file(self, i):
        """The open file whose number is argument [i, i+1]. A number whose second byte is not 0 is for a file on the network, and
        there is none here (FILE_SYSTEM_INTERFACE1 00b7). DED closes its key file with such a number if it could not open it."""
        if self.arg(i) >> 8:
            raise Refused(NO_NETWORK)
        f = self.opened.get(self.dword(i))
        if f is None:
            if not self.dword(i):
                return Port('/', None, 0, 1)                  # the top folder, which is always open
            raise NotDone(f'file number {self.dword(i):#x}, which is not open')
        self.said = f'  {f.name!r}'
        return f

    def file_status(self, out, h):
        """A file's status, 10h bytes. As in Maestro: bit 15 of the word at 2 is set for a folder, the size is at 0C."""
        b = bytearray(0x10)
        folder = os.path.isdir(h)
        struct.pack_into('<H', b, 2, ALL_MAY | (0x8000 if folder else 0))
        struct.pack_into('<I', b, 0xc, len(os.listdir(h)) if folder else os.path.getsize(h))
        self.mem.write(*self.ptr(out), bytes(b))
        return DONE

    def FILE_NAME_STATUS(self):
        """status out [0-1], description [2-3], object [4-5]."""
        try:
            path = self.described(2)
            found = self.find(path)
        except ValueError:
            return BAD_FILE_NAME
        return self.file_status(0, found[0]) if found else self.missing(path)

    def FILE_NAME_FDB(self):
        """The same arguments, but out gets the file's record on the disk, 78h bytes (FILE_INTERFACES3 0eb0)."""
        try:
            path = self.described(2)
            found = self.find(path)
        except ValueError:
            return BAD_FILE_NAME
        if not found:
            return self.missing(path)
        self.mem.write(*self.ptr(0), self.disk_record(found[0]))
        return DONE

    @staticmethod
    def disk_record(h):
        """A file's record on the disk, as far as GIO_GET_STATUS uses it: +0E protection, +10 the local date and time of the last
        change (day, month, year as a word, hour, minute), +18 size, +54, +58, +5C times in seconds since 1970; the user and the group, at
        +8 and +0A, are 0."""
        b = bytearray(0x78)
        folder = os.path.isdir(h)
        struct.pack_into('<H', b, 0xe, ALL_MAY | 0x8000 * folder)
        t = time.localtime(os.path.getmtime(h))
        struct.pack_into('<BBHBB', b, 0x10, t.tm_mday, t.tm_mon, t.tm_year, t.tm_hour, t.tm_min)
        struct.pack_into('<I', b, 0x18, len(os.listdir(h)) if folder else os.path.getsize(h))
        struct.pack_into('<3I', b, 0x54, *[int(os.path.getmtime(h))] * 3)
        return bytes(b)

    def FILE_FIND(self):
        """a byte, FF here [0], records wanted and found [1-2], buffer [3-4], description [5-6], object [7-8]: the files in a folder that fit
        the description's last name, in which * is any characters and ? any one (DMGR_SCAN 044f). A record is 22 bytes: a word, the
        name's place in the folder, its length, with bit 7 set for a folder, and 19 characters. FEDB if there is none."""
        if self.arg(0) & 0xff in range(0xd, 0x12):
            raise NotDone(f'FILE_FIND {self.arg(0) & 0xff:#x}')
        path, pattern = self.described_pattern(5)
        room = self.mem.rw(*self.ptr(1))
        self.put(1, 0)
        if not self.find(path):
            return self.missing(path, NO_FOLDER)
        if not os.path.isdir(self.find(path)[0]):
            return NO_FOLDER
        match = re.compile(fnmatch.translate(pattern.replace('[', '[[]'))).match
        found = [(n, name, os.path.isdir(h)) for n, (name, h) in enumerate(self.listing(path).items()) if match(name)][:room]
        self.said += f' {len(found)} found'
        seg, off = self.ptr(3)
        for i, (n, name, folder) in enumerate(found):
            b = name.encode('latin-1')[:19]
            self.mem.write(seg, off + 22 * i, struct.pack('<HB', n, len(b) | 0x80 * folder) + b.ljust(19, b'\0'))
        self.put(1, len(found))
        return DONE if found else MISSING

    def FILE_RD_NAMES_FDB(self):
        """end flag out (a byte) [0-1], buffer [2-3], records wanted and found [4-5], first [6], folder [7-8], object [9-10]: what is in
        an open folder, 8Ch bytes each: the record on the disk and, at 78h, the name as FILE_FIND gives it, without the first word."""
        folder = self.opened_file(7)
        if folder.kind != 1:
            return NO_FOLDER
        names = list(self.listing(folder.name).items())
        room, first = self.mem.rw(*self.ptr(4)), self.arg(6)
        part = names[first:first + room]
        seg, off = self.ptr(2)
        for i, (name, h) in enumerate(part):
            b = name.encode('latin-1')[:19]
            self.mem.write(seg, off + 0x8c * i, self.disk_record(h) + bytes([len(b) | 0x80 * os.path.isdir(h)]) + b.ljust(19, b'\0'))
        self.mem.wb(*self.ptr(0), 0xff if first + room >= len(names) else 0)
        self.put(4, len(part))
        return DONE if part else MISSING

    def FILE_RD_LABEL(self):
        """label out [0-1], file [2-3], object [4-5]: 24h bytes that a program may keep with a file (FILE_INTERFACE2 0d94). This emulator
        has no place for them: always 0."""
        self.opened_file(2)
        self.mem.write(*self.ptr(0), bytes(0x24))
        return DONE

    def FILE_WR_LABEL(self):
        """The same arguments; not kept."""
        self.opened_file(2)
        return DONE

    def FILE_SET_MASK(self):
        """A file's protection; not kept."""
        return DONE

    def FILE_VOLUME(self):
        """out [0-1], volume (a byte) [2], object [3-4]. The record, 4Ah bytes, as far as SPACE, TEC and UTDSPC.LIB read it: +11 the
        name's length and +12 the name, at most 30 characters; +43 how many words its bit map takes. There is one disk, 0: the
        emulator's folder."""
        if self.arg(2) & 0xff:
            return NO_VOLUME
        name = b'EMULATOR'
        b = bytearray(0x4a)
        b[0x11:0x12 + len(name)] = bytes([len(name)]) + name
        struct.pack_into('<H', b, 0x43, BIT_MAP)
        self.mem.write(*self.ptr(0), bytes(b))
        return DONE

    def FILE_BIT_MAP(self):
        """out [0-1], volume (a byte) [2], object [3-4]: a bit for each 512 bytes of the disk, 1 = free. Here always 32 megabytes
        free, whatever the PC has."""
        if self.arg(2) & 0xff:
            return NO_VOLUME
        self.mem.write(*self.ptr(0), b'\xff' * (2 * BIT_MAP))
        return DONE

    def FILE_STATUS(self):
        """status out [0-1], file [2-3], object [4-5]."""
        return self.file_status(0, self.find(self.opened_file(2).name)[0])

    def FILE_OPEN(self):
        """file out [0-1], mode [2], description [3-4], object [5-6]. The mode is not traced: SPARC opens with 1 what it is
        about to write. So a file in the root can be written whatever the mode, one on the release disks never."""
        try:
            path = self.described(3)
            found = self.find(path)
        except ValueError:
            return BAD_FILE_NAME
        if not found:
            return NO_FILE if self.arg(2) < 2 else NO_FOLDER      # whichever name is missing (DMGR_SYSTEM_CODE 043f)
        h, ours = found
        n = self.number(Port(path, None, 0, 1) if os.path.isdir(h) else
                        Port(path, open(h, 'r+b' if ours else 'rb', 0), 3 if ours else 1))
        self.put(0, n & 0xffff, n >> 16)
        return DONE

    def FILE_CLOSE(self):
        """file [0-1], object [2-3]."""
        f = self.opened_file(0)
        if f.f:
            f.f.close()
        if f.kind != 1:
            del self.opened[self.dword(0)]
        return DONE

    def FILE_READ(self):
        """end flag out (a byte) [0-1], length in and out [2-3], buffer [4-5], position in and out [6-7], file [8-9], object
        [10-11]. The flag is FF if the file ended before the length was read; that is no error (FILE_INTERFACE2 0329)."""
        f = self.opened_file(8)
        if f.kind:
            raise NotDone(f'FILE_READ of the folder {f.name}')
        seg, off = self.ptr(6)
        at, n = self.mem.rw(seg, off) | self.mem.rw(seg, off + 2) << 16, self.mem.rw(*self.ptr(2))
        f.f.seek(at)
        b = f.f.read(n)
        self.mem.write(*self.ptr(4), b)
        self.said += f' {len(b):#x} of {n:#x} at {at:#x}'
        self.mem.wb(*self.ptr(0), 0xff if len(b) < n else 0)
        at += len(b)
        self.put(2, len(b))
        self.put(6, at & 0xffff, at >> 16)
        return DONE

    def FILE_WRITE(self):
        """length in and out [0-1], buffer [2-3], position in and out [4-5], file [6-7], object [8-9]."""
        f = self.opened_file(6)
        if not f.mode & 2:
            raise NotDone(f'writing {f.name}, which is a folder or on the release disks: copy it to the root folder first')
        seg, off = self.ptr(4)
        at, n = self.mem.rw(seg, off) | self.mem.rw(seg, off + 2) << 16, self.mem.rw(*self.ptr(0))
        f.f.seek(at)
        f.f.write(self.mem.read(*self.ptr(2), n))
        self.said += f' {n:#x} at {at:#x}'
        at += n
        self.put(4, at & 0xffff, at >> 16)
        return DONE

    def FILE_APPEND(self):
        """The same, but always at the end of the file; the position is only given back."""
        f = self.opened_file(6)
        if f.mode & 2:
            at = f.f.seek(0, 2)
            self.put(4, at & 0xffff, at >> 16)
        return self.FILE_WRITE()

    def FILE_TRUNCATE(self, longer=False):
        """size [0-1], file [2-3], object [4-5]: cut the file to the size."""
        f = self.opened_file(2)
        if not f.mode & 2:
            raise NotDone(f'changing the size of {f.name}, which is a folder or on the release disks')
        if (os.fstat(f.f.fileno()).st_size < self.dword(0)) == longer:
            f.f.truncate(self.dword(0))
        return DONE

    def FILE_EXPAND(self):
        """The same, but it only makes the file longer, filled with 0."""
        return self.FILE_TRUNCATE(longer=True)

    def FILE_FILCR(self):
        """protection [0], a byte [1], a word [2], description [3-4], object [5-6]: create an empty file. The first three are
        not kept."""
        try:
            path = self.described(3)
            self.check_new(os.path.basename(path))
            if self.find(path):
                return EXISTS
            h = self.make_room(path)
        except ValueError:
            return BAD_FILE_NAME
        if not h:
            return NO_FOLDER
        open(h, 'wb').close()
        return DONE

    @staticmethod
    def check_new(name):
        """Is this a name the kernel lets a program give a file (DMGR_SYSTEM_CODE 0252)? Stricter than for finding one: none of
        ? * $ :, and at most one dot, not the first character, with at most 4 characters after it."""
        stem, dot, ext = name.partition('.')
        if not 1 <= len(name) <= 19 or any(c in '?*$:' or c not in NAME_CHARACTERS for c in name) or '.' in ext or \
                dot and (not stem or len(ext) > 4):
            raise Refused(BAD_FILE_NAME)

    def FILE_DIRCR(self):
        """protection [0], not kept, description [1-2], object [3-4]: create a folder."""
        try:
            path = self.described(1)
            self.check_new(os.path.basename(path))
            if self.find(path):
                return EXISTS
            h = self.make_room(path)
        except ValueError:
            return BAD_FILE_NAME
        if not h:
            return NO_FOLDER
        os.mkdir(h)
        return DONE

    def FILE_RENAME(self):
        """new name [0-1], a length byte and 19 characters, description [2-3], object [4-5]: a new name in the same folder
        (DMGR_SYSTEM_CODE 0705)."""
        try:
            path = self.described(2)
            h = self.host(path)
        except ValueError:
            return BAD_FILE_NAME
        seg, off = self.ptr(0)
        name = self.mem.read(seg, off + 1, self.mem.rb(seg, off)).decode('latin-1')
        self.check_new(name)
        self.said += f' to {name!r}'
        if not os.path.exists(h):
            return self.missing(path)
        new = os.path.dirname(path).rstrip('/') + '/' + name
        if self.find(new):
            return EXISTS
        try:
            self.let_go(h, lambda: os.rename(h, self.host(new)), self.host(new))
        except PermissionError:                               # a folder with an open file in it: Windows says no
            return 0xfee6
        return DONE

    def FILE_SYNC(self):
        """object [0-1]: write to the disk what is still in memory. Here nothing ever is."""
        return DONE

    def FILE_ERASE(self):
        """description [0-1], object [2-3]."""
        try:
            path = self.described(0)
            h = self.host(path)
        except ValueError:
            return BAD_FILE_NAME
        if not os.path.exists(h):
            return self.missing(path)
        if os.path.isdir(h):
            if os.listdir(h):
                return NOT_EMPTY
            os.rmdir(h)
        else:
            self.let_go(h, lambda: os.remove(h))
        return DONE

    def let_go(self, h, change, new=None):
        """Rename or remove a file that may be open, which Windows does not allow. Who has it open keeps it: as new, or as a copy that
        has no name, which goes away when it is closed."""
        if os.path.isdir(h):
            return change()
        held = [p for p in {id(p): p for p in [*(p for t in self.tables() for p in t.values()), *self.opened.values()]}.values()
                if p.f and isinstance(p.f.name, str) and os.path.realpath(p.f.name) == os.path.realpath(h)]
        places = [p.f.tell() for p in held]
        with open(h, 'rb') as f:
            whole = f.read() if held and not new else b''
        for p in held:
            p.f.close()
        change()
        for p, at in zip(held, places):
            if new:
                p.f = open(new, 'rb' if p.mode == 1 else 'r+b', 0)
            else:
                p.f = tempfile.TemporaryFile(buffering=0)
                p.f.write(whole)
            p.f.seek(at)

    # ---- 6: file descriptions ------------------------------------------------------------------------------------------
    # A description is a path taken apart: a count byte, the number of the folder it starts from (a dword; 0 is the top), and
    # for each name 20 bytes: its length and 19 characters, filled with 0.
    @staticmethod
    def take_apart(name, start):
        """The names in a path, and 2 or the kernel's error. start: the names of the current folder."""
        name = name.split('\r')[0].lstrip(' ')
        out = [] if name.startswith('/') else list(start)
        for p in name.split('/'):
            if p == '..':
                if not out:
                    return None, ABOVE_ROOT
                out.pop()
            elif p not in ('', '.'):
                if len(p) > 19:
                    return None, NAME_TOO_LONG
                if any(c not in NAME_CHARACTERS for c in p):
                    return None, BAD_NAME
                if len(out) == 20:
                    return None, TOO_DEEP
                out.append(p)
        return out, DONE

    def UTL_BUILD_FULL_FILE_DSC(self, full=True):
        """description out [0-1], name length (a byte) [2], name [3-4]: the path from the top (UTL_FILE_UTILITIES 0002)."""
        name = self.mem.read(*self.ptr(3), self.arg(2) & 0xff).decode('latin-1')
        self.said = f'  {name!r}'
        here = [p for p in self.cwd.split('/') if p]
        names, err = self.take_apart(name, here)
        if names is None:
            return err
        base = 0
        if not full and here and len(names) > len(here) and names[:len(here)] == here:
            base, names = self.folder, names[len(here):]
        return self.put_description(0, names, base)

    def put_description(self, out, names, base):
        b = struct.pack('<BI', len(names), base)
        b += b''.join(bytes([len(p)]) + p.encode('latin-1').ljust(19, b'\0') for p in names)
        try:
            p = self.mem.alloc(len(b))
        except OutOfMemory:
            return FAIL
        self.mem.add(p, b)
        self.put(out, 0, p)
        return DONE

    def UTL_BUILD_FILE_DSC(self):
        """The same (0401), but a path inside the current folder is given from there, with that folder's number."""
        return self.UTL_BUILD_FULL_FILE_DSC(full=False)

    # ---- 1: the process's catalogue: values kept under a name (SYCTLG) ---------------------------------------------------
    CATALOGUE_TYPES = {0x0d: 1, 0x0e: 2, 0x10: 4, 0x11: 4}    # bytes of a value: a byte, a word, a dword, a pointer

    def item(self, i):
        """The name at argument [i, i+1], a length byte and 1 to 1F characters; None if it is not one."""
        seg, off = self.ptr(i)
        n = self.mem.rb(seg, off)
        if not 0 < n <= 0x1f:
            return None
        name = self.mem.read(seg, off + 1, n)
        self.said = f'  {name.decode("latin-1")!r}'
        return name

    def SYS_ADD_PROCESS_CATALOG_ITEM(self, catalogue=None):
        """type (a byte) [0], value's address [1-2], name [3-4]."""
        catalogue = self.catalogue if catalogue is None else catalogue
        name, kind = self.item(3), self.arg(0) & 0xff
        if name is None:
            return FAIL
        if name in catalogue:
            return ITEM_EXISTS
        if kind not in self.CATALOGUE_TYPES:
            return FAIL
        catalogue[name] = kind, self.mem.read(*self.ptr(1), self.CATALOGUE_TYPES[kind])
        return DONE

    def SYS_FIND_PROCESS_CATALOG_ITEM(self, catalogue=None):
        """a dword the kernel does not use [0-1], type (a byte) [2], value out [3-4], name [5-6]."""
        catalogue = self.catalogue if catalogue is None else catalogue
        name = self.item(5)
        if name is None:
            return FAIL
        if name not in catalogue:
            return NO_ITEM
        kind, value = catalogue[name]
        if kind != self.arg(2) & 0xff:
            return OTHER_TYPE
        self.mem.write(*self.ptr(3), value)
        return DONE

    def SYS_DELETE_PROCESS_CATALOG_ITEM(self, catalogue=None):
        """name [0-1]."""
        catalogue = self.catalogue if catalogue is None else catalogue
        name = self.item(0)
        if name is None:
            return FAIL
        return DONE if self.catalogue.pop(name, None) else NO_ITEM

    # ---- memory, vectors, the coprocessor, time ------------------------------------------------------------------------

    def SYS_ADD_GLOBAL_CATALOG_ITEM(self):
        """The same three for the catalogue all processes share."""
        return self.SYS_ADD_PROCESS_CATALOG_ITEM(self.shared)

    def SYS_FIND_GLOBAL_CATALOG_ITEM(self):
        return self.SYS_FIND_PROCESS_CATALOG_ITEM(self.shared)

    def SYS_DELETE_GLOBAL_CATALOG_ITEM(self):
        return self.SYS_DELETE_PROCESS_CATALOG_ITEM(self.shared)

    def SYS_CREATE_SEGMENT(self):
        """0 [0], size [1-2], pointer out [3-4]."""
        size = self.dword(1)
        if size > 0x10000:
            return FAIL
        size = self.rounded(size)
        try:
            p = self.mem.alloc(size)
        except OutOfMemory:
            return FAIL
        self.mem.add(p, bytes(size))
        self.sizes[p] = size
        self.put(3, 0, p)
        return DONE

    @staticmethod
    def rounded(size):
        """The size DNIX gives a segment (0181): made even, and two bytes more if there is room for them.
        For 0 it gives 64 KB (0 - 1 is FFFF), and SIFT needs that: it asks for 0 when a table just fills its blocks."""
        last = (size - 1 | 1) & 0xffff
        return (last + 2 if last < 0xfffe else last) + 1

    def SYS_GET_SEGMENT_SIZE(self):
        """size out, a dword [0-1], pointer [2-3]: the bytes in a segment (0895: its limit and one more)."""
        p = self.arg(3)
        size = self.sizes.get(p) if p in self.mem.used else None
        for prog in self.programs.values():
            w = prog.where(p)
            if w and prog.sel[w[0]] == p:
                size = prog.lengths[w[0]]
        if size is None:
            if p in self.mem.used:
                raise NotDone(f'SYS_GET_SEGMENT_SIZE of {p:04x}, a segment this emulator made itself')
            return FAIL
        self.put(0, size & 0xffff, size >> 16)
        return DONE

    def SYS_DELETE_SEGMENT_DWORD(self):
        if self.arg(1) not in self.mem.used:
            return FAIL
        self.mem.release(self.arg(1))
        self.sizes.pop(self.arg(1), None)
        return DONE

    def SYS_SET_INTERRUPT_VECTOR(self):
        """handler [0-1], vector [2], old handler out [3-4]. The old one is kept as offset, segment; the number is added to it
        here, because SYS_RESTORE_INTERRUPT_VECTOR is given only the saved dword."""
        n = self.arg(2)
        self.put(3, n, 0)
        self.vectors[n] = (self.arg(0), self.arg(1))
        return DONE

    def SYS_RESTORE_INTERRUPT_VECTOR(self):
        self.vectors.pop(self.arg(0), None)
        return DONE

    def SYS_ENABLE_8087(self):
        """The coprocessor in its reset state (FNINIT): Unicorn's starts with the control word 0."""
        uc = self.cpu.uc
        uc.reg_write(X.UC_X86_REG_FPCW, 0x037f)
        uc.reg_write(X.UC_X86_REG_FPSW, 0)
        uc.reg_write(X.UC_X86_REG_FPTAG, 0xffff)
        return DONE

    def SYS_DISABLE_8087(self):
        return DONE

    def SYS_PAUSE(self):
        """how long [0], unit [1], 0 to 5 (SYS_PAUSE_RESUME 008e). The emulator does not wait."""
        return DONE if self.arg(1) & 0xff <= 5 else FAIL

    def SYS_CREATE_SEMAPHORE(self):
        """handle out [0-1]. Only one process runs here, so a semaphore never makes it wait."""
        self.put(0, 1, 0)
        return DONE

    def SYS_DELETE_SEMAPHORE(self):
        return DONE

    SYS_RECEIVE_SEMAPHORE = SYS_SEND_SEMAPHORE = SYS_DELETE_SEMAPHORE

    def SYS_CREATE_MAILBOX(self):
        """a word [0], handle out [1-2]."""
        self.put(1, 1, 0)
        return DONE

    def SYS_DELETE_MAILBOX(self):
        return DONE

    def SYS_CREATE_ABSOLUTE_SEGMENT(self):
        """0 [0], size [1-2], address [3-4], pointer out [5-6]: a segment for memory on a hardware board (SY2_SEGMENT_MANAGER
        046f)."""
        at, size = self.dword(3), self.dword(1)
        if HEAP <= at < HIGH:
            raise NotDone(f'SYS_CREATE_ABSOLUTE_SEGMENT at {at:#x}, in the memory of the programs')
        self.put(5, 0, self.mem.enter(at, size))
        self.said = f'  {size:#x} bytes at {at:#x}'
        return DONE

    def SYS_SENSE_HW(self):
        """a word [0], a word [1], pointer [2-3]: try to read or write there. AL is FF if no board answers, as here, always."""
        return 0xff

    def SYS_GET_CONFIG(self):
        """size [0], at most 300h, buffer [1-2]: the machine's configuration (SY2CNF 0002). The block is 300h bytes, or 160h if its
        word at 32h is 0; what is beyond its end is not written. The boot program fills it in on a real machine, and no copy
        is on the disks. Here it is the short block, all 0 but byte 0F: 1, a colour display. ../DNIX_CALLS.md has the fields."""
        if self.arg(0) > 0x300:
            return FAIL
        block = bytearray(0x160)
        block[0x0f] = 1
        self.mem.write(*self.ptr(1), bytes(block[:self.arg(0)]))
        return DONE

    def SYS_GET_TIME_PARAMETERS(self):
        """size [0], buffer [1-2]: at most 10h bytes (SYS_CLOCK_MANIPULATION 0401). The first word is how many minutes the clock is behind
        Greenwich; the kernel has 480, California's, and here it is this computer's. The others give the days on which summer time
        starts and ends: as in the kernel."""
        b = struct.pack('<8H', max(0, time.timezone // 60), 2, 31, 10, 2, 30, 4, 0x1ff)
        self.mem.write(*self.ptr(1), b[:self.arg(0)])
        return DONE

    def SYS_SET_TIME(self):
        """time [0-1], format [2], as for SYS_READ_TIME (SYS_CLOCK_MANIPULATION 0368). Only formats 0 and 2; this computer's own clock is
        left alone."""
        if self.arg(2) == 0:
            text = self.mem.read(*self.ptr(0), 17).decode('latin-1')
            self.said = f'  {text!r}'
            try:
                month = MONTHS.index(text[3:6].upper()) + 1
                to = time.mktime((int(text[7:11]), month, int(text[:2]), int(text[12:14]), int(text[15:17]), 0, 0, 0, -1))
            except (ValueError, OverflowError):
                return FAIL
        elif self.arg(2) == 2:
            seg, off = self.ptr(0)
            to = self.mem.rw(seg, off) | self.mem.rw(seg, off + 2) << 16
        else:
            raise NotDone(f'SYS_SET_TIME, format {self.arg(2)}')
        if self.now is None:
            self.ahead = to - time.time()
        return DONE

    def SYS_READ_TIME(self):
        """buffer [0-1], format [2] (MTOS 1af4). 0: the text DD-MMM-YYYY HH:MM, 17 characters. 1: the milliseconds since the
        machine was started, three words, the highest first. 2: the seconds since 1970, a dword. 3: the same and a word of
        milliseconds. Here the machine was started at 1970 too, so that format 1 is never the same twice."""
        now = time.time() + self.ahead if self.now is None else self.now
        form, ms = self.arg(2), int(now * 1000)
        if form == 0:
            t = time.localtime(now)
            b = f'{t.tm_mday:02d}-{MONTHS[t.tm_mon - 1]}-{t.tm_year:04d} {t.tm_hour:02d}:{t.tm_min:02d}'.encode()
        elif form == 2:
            b = struct.pack('<I', ms // 1000)
        elif form == 3:
            b = struct.pack('<IH', ms // 1000, ms % 1000)
        else:
            b = struct.pack('<3H', ms >> 32 & 0xffff, ms >> 16 & 0xffff, ms & 0xffff)
        self.mem.write(*self.ptr(0), b)
        return DONE

    # ---- 1: reporting errors (SYSEXP 0002, PRMELE 0378 and 01b8, SYEPRT 03b4 and 089c) -----------------------------------
    def SYS_CHECK_EXCEPTION(self):
        """subsystem [0], what to do [1], port [2], values for the text [3-4], not used [5], code [6]. Returns 0 for a code that is
        not an error, FF for one that is.

        What to do: 2 and 4 keep the error, newest first; 8 print the newest; 10h print the newest of the list before; 4 ends the
        list, which becomes the list before. 1 prints on the kernel's own console. The kernel can also print the whole list, or
        each with the date and the caller; a program asks for that with another call, not written yet."""
        subsystem, todo, port, code = self.arg(0), self.arg(1) & 0x1f, self.arg(2), self.arg(6)
        failed = code >= 0x8000
        result = 0xff if failed else 0
        if not todo or (2 <= code < 0x8000 and todo == 2):
            return result
        if todo & 1 and failed:
            raise NotDone(f'SYS_CHECK_EXCEPTION on the console of the kernel: subsystem {subsystem}, code {code:04x}')
        if todo & 6:
            self.errors[0].insert(0, (subsystem, code, todo, self.ptr(3)))
        for flag, errors in ((8, self.errors[0]), (0x10, self.errors[1])):
            if todo & flag and errors and errors[0][2] & 2:
                self.print_error(port, *errors[0])
        if todo & 4:
            self.errors = [[], self.errors[0] if failed else self.errors[1]]
        return result

    def print_error(self, port, subsystem, code, todo, values):
        """The text, then [number,code,SUBSYSTEM]. The number counts the errors printed by one call: always 0 here."""
        if 2 <= code < 0x8000:
            return
        if code > 0xff00:
            subsystem = 1                                     # FF01 to FFFF are the system's own, whoever reports them
        name = self.subsystems().get(subsystem)
        out = {0: 'SYS_IN_QUEUE\r', 1: 'SYS_IN_PROGRESS\r'}.get(code, '')
        if code > 1 and name:
            lines = self.messages(name)
            n = 0x10000 - code - (0 if code > 0xff00 else 0xff)     # its place in the file; the first is the heading
            if n <= len(lines):
                out = lines[n - 1]
                if values != (0, 0):
                    out = self.fill_in(out, *values)
        number = code - 0x10000 if code >= 0x8000 else code
        out += f'[0,{number:+d},{name or f"EFN{subsystem:03d}"}]\r'
        p = self.ports.get({0: 2, 0xffff: 0}.get(port, port))
        if p is None or not p.mode & 2:
            p = self.ports[2]
        out = out.encode('latin-1')
        if p.window:
            self.screen.write_bytes(p.window, out)
        else:
            (p.f.write if p.f else p.pipe.extend if p.pipe is not None else self.out)(out)

    def system_text(self, path):
        found = self.find(path)
        if not found:
            return ''
        with open(found[0], 'rb') as f:
            return f.read().decode('latin-1')

    def subsystems(self):
        """Number -> name, from the lines SYS_name_ERR_FILE LITERALLY 'number': at most six letters, up to the first _."""
        if self.names is None:
            self.names = {}
            for name, n in re.findall(r"\bSYS_([^_\s]{1,6})\S*\s[^']*'\s*(\d+)", self.system_text('/SYSERR50/SYSERR.ELT')):
                self.names.setdefault(int(n), name)
        return self.names

    def messages(self, name):
        return re.findall("'([^']*)'", self.system_text(f'/SYSERR50/{name}ERR.TXT'))

    def fill_in(self, text, seg, off):
        """Put values in a text (OFORMT). At seg:off: the length of the list, and a pointer to it: for each value its size and a
        pointer. %D is a number, %I one with its sign, %S a string; %S:10 is at least ten wide."""
        size, at, table = self.mem.rb(seg, off), self.mem.rw(seg, off + 1), self.mem.rw(seg, off + 3)
        values = [(self.mem.rb(table, at + k), (self.mem.rw(table, at + k + 3), self.mem.rw(table, at + k + 1)))
                  for k in range(0, size - size % 5, 5)]

        def one(m):
            kind, width = m[1].upper(), int(m[2] or 0)
            if not values:
                return '??'
            n, where = values.pop(0) if len(values) > 1 else values[0]      # the last is used again if there are too few
            b = bytes(self.mem.read(*where, n))
            if kind == 'S':
                return b[:0x80].decode('latin-1').ljust(width)
            if kind == 'D' and n <= 4:
                return str(int.from_bytes(b, 'little')).rjust(width)
            if kind == 'I' and n <= 4:
                return f'{int.from_bytes(b, "little", signed=True):+d}'.rjust(width)
            raise NotDone(f'%{kind} in the message {text!r}')
        return re.sub(r'%(.)(?::(\d+))?', one, text)

    def SYS_GET_ATTRIBUTE(self):
        """room [0], buffer [1-2], attribute [3]; attribute 4 is the new-line character, 0D in the kernel's own data."""
        if self.arg(3) != 4:
            raise NotDone(f'SYS_GET_ATTRIBUTE {self.arg(3)}')
        if not self.arg(0):
            return FAIL
        self.mem.wb(*self.ptr(1), 0x0d)
        return DONE

    # ---- programs --------------------------------------------------------------------------------------------------------
    def load(self, path):
        """Load a file and make its handle; returns (handle selector, Program)."""
        try:
            prog = Program(path, self.mem)
        except (ValueError, IndexError, KeyError, struct.error) as e:
            raise NotDone(f'{os.path.basename(path)} cannot be loaded, the file is probably damaged: {e}') from None
        h = self.mem.alloc(0x40)
        self.mem.add(h, bytes(0x40))
        ds = prog.start['ds']
        if ds and self.mem.read(ds, 0, min(40, self.mem.room(ds, 0))) == MARK:           # a shared library: its slot, and the cell with its entry table
            self.mem.wb(h, 0xc, self.mem.rb(ds, 0x28))
            slot = self.slots
            if self.mem.owner:
                self.slots += 1
            else:                                             # for the kernel's screen manager: from the top down, whichever process asks
                self.kernel_slots = slot = self.kernel_slots - 1
            self.mem.ww(h, 0x17, slot)
            for off, v in ((0x20, 0x30), (0x22, h), (0x30, 0x2c), (0x32, ds)):
                self.mem.ww(h, off, v)
        self.mem.ww(h, 0xd, 1)
        self.programs[h] = prog
        return h, prog

    def PRM_LOAD_PROGRAM(self):
        """handle out [0-1], path length [2], path [3-4]."""
        try:
            found = self.find(self.resolve(self.text(2, 3), self.cwd))
        except ValueError:
            return CANNOT_LOAD
        if not found or os.path.isdir(found[0]):
            return CANNOT_LOAD
        try:
            h, _ = self.load(found[0])
        except OutOfMemory:
            return FAIL
        self.put(0, 0, h)
        return DONE

    def PRM_GET_LOADED_PROG_PARAMS(self):
        """stack size out [0-1], SS:SP out [2-3], DS:0 out [4-5], CS:IP out [6-7], handle [8-9]."""
        prog = self.programs.get(self.arg(9))
        if prog is None:
            return FAIL
        st = prog.start
        self.put(0, prog.stack_size)
        self.put(2, st['sp'], st['ss'])
        self.put(4, 0, st['ds'])
        self.put(6, st['ip'], st['cs'])
        return DONE

    def PRM_UNLOAD_PROGRAM(self):
        prog = self.programs.pop(self.arg(1), None)
        if prog is None:
            return FAIL
        prog.unload()
        self.mem.release(self.arg(1))
        return DONE

    def PRM_GET_PARAMETER_OBJECT(self):
        self.put(0, 0, self.parameters)
        return DONE

    def PRM_GET_USER_ID(self):
        """The number of the user who is logged in (PRMUID 0002), as AX. At first 0, the superuser: the only user in the
        /ETC/PASSWD that Daisy shipped."""
        return self.user

    def PRM_SET_USER_ID(self):
        """user [0] (PRMUID 00b2). LOGIN does it. A user other than 0 may only choose itself. Nobody is kept from any file here."""
        if self.user and self.user != self.arg(0):
            return 0xfef4
        self.user = self.arg(0)
        return DONE

    def PRM_GET_GROUP_ID(self):
        return self.group

    def PRM_SET_GROUP_ID(self):
        if self.user and self.group != self.arg(0):
            return 0xfef4
        self.group = self.arg(0)
        return DONE

    PRM_GET_EFFECTIVE_USER_ID, PRM_GET_EFFECTIVE_GROUP_ID = PRM_GET_USER_ID, PRM_GET_GROUP_ID

    def PRM_GET_CURRENT_DIR(self):
        """description out [0-1], the folder's number out [2-3] (PRMDIR 02bf)."""
        self.put(2, self.folder & 0xffff, self.folder >> 16)
        return self.put_description(0, [p for p in self.cwd.split('/') if p], 0)

    def PRM_PUT_CURRENT_DIR(self):
        """description [0-1], from the top (PRMDIR 0377 and 0002). The kernel copies it, opens the folder, and closes the one
        before. It opens the path with mode 3; that this refuses a plain file is assumed."""
        seg, off = self.ptr(0)
        if self.mem.rw(seg, off + 1) | self.mem.rw(seg, off + 3):
            return NOT_FROM_TOP
        try:
            path = self.described(0)
            found = self.find(path)
        except ValueError:
            return CANNOT_CHANGE
        if not found or not os.path.isdir(found[0]):
            return CANNOT_CHANGE
        self.cwd = path
        self.folder = self.number(Port(path, None, 0, 1)) if path != '/' else 0
        return DONE

    def PRM_SET_SIGNAL_HANDLER(self):
        """handler [0-1], signal [2], 1 to 16h (PRMSGN 00bb). Only kept: nothing here sends a signal."""
        n = self.arg(2)
        if not 0 < n < len(SIGNALS):
            return BAD_SIGNAL
        if not SIGNALS[n] & 4:
            return FIXED_SIGNAL
        self.signals[n] = (self.arg(0), self.arg(1))
        return DONE

    def start(self, path, args, env=()):
        """Start the first program, with these arguments and NAME=VALUE variables. The arguments are given twice, as the shell does:
        the second time as they were typed, without the * and ? worked out."""
        args = [os.path.basename(path), *args]
        self.name = args[0]
        return self.start_program(path, struct.pack('<3H', len(args), len(env), len(args)) +
                                  b''.join(s.encode('latin-1') + b'\0' for s in [*args, *env, *args]))

    def close(self):
        for p in [*(p for t in self.tables() for p in t.values()), *self.opened.values()]:
            if p.f:
                p.f.close()
