"""screen.py: DNIX's screen manager, run as it is.

Programs draw by sending requests to the kernel's screen manager (GIO_ISSUE_SPECIAL_REQUEST). Here the kernel itself, MAESTRO2.SYS
from the release disks, is put in memory beside the program, but only its screen manager runs: SCR_INIT to start it and SCR_MGR for
each request. What it asks of the rest of the kernel is answered by dnix.py: the entry of every system call in ../calls.tsv is
replaced by a trap. The display driver is Daisy's too, CVC.LIB.
"""
import struct

import ucpu
import render
from card import Card, ROM
from dnix import NeedsKey
from program import Program
from ucpu import AX, CS, DS, ES, SP, SS

KERNEL = '/MAESTRO2.SYS'
UNITS = 0x24c                                         # the records of the display's two units, in SCR_MGR's data


TABLET = 2784, 1615                                   # the size of the puck's tablet (SCR_KBD 0b00, 0b1d) ...
PIXELS = 1000, 797                                    # ... and of the screen it stands for


def key(code):
    """The keyboard record of a key."""
    return bytes([0, code, 0, 0, 0, 0])


def puck(x, y):
    """The keyboard record that puts the cursor on the cell with this pixel, counted from the bottom left."""
    return struct.pack('<BBhh', 1, 0xff, *(-(-(v // 7 * 7) * t // p) for v, t, p in zip((x, y), TABLET, PIXELS)))


class Returned(Exception):
    """The called kernel routine has come back."""


class Screen:
    def __init__(self, dnix):
        self.d, self.mem = dnix, dnix.mem
        owner, self.mem.owner = self.mem.owner, 0
        self.kernel = Program(dnix.find(KERNEL)[0], self.mem)
        self.seg = {name: self.kernel.sel[n] for n, name in self.kernel.names.items() if n in self.kernel.sel}
        self.card = Card(self.mem)
        data = self.mem.used[self.seg['SCR_MGR__08_NOV_85_DATA']][0]
        self.card.unit_table = self.mem.enter(data + UNITS, 2 * 0x2d)       # for render.py; never released, for it is the kernel's memory
        dnix.cpu.root.io_out = self.card.out
        # the boot program tells the kernel where the card is (SYS_ABS_PTR_CODE)
        self.put(self.seg['SYS_ABS_PTR_DATA'], 0, 0, self.card.page0, 0, self.card.page1, 0, self.card.window)
        # the kernel compares the card's character generator with its own copy (SCFONT_INIT 0144): they are the same
        self.mem.flat[ROM:ROM + 0x1000] = self.mem.read(self.seg['SCFONT_INIT_DATA'], 0x43, 0x1000)
        self.stack = self.mem.alloc(0x2000)
        self.mem.write(self.stack, 0, b'\x55' * 0x80)      # like a program's stack: one byte for each shared library (dnix.start)
        self.messages = []
        self.depth = 0x2000                               # the stack pointer for the next call from outside
        self.back = self.mem.alloc(2, 0x9a)
        self.mem.write(self.back, 0, bytes([0xcd, ucpu.TRAP_INT]))
        root = dnix.cpu.root
        root.traps[self.back, 0] = self.returned
        dnix.programs[0] = self.kernel                    # for where()
        for name, (entry, size) in dnix.entries.items():
            module, off = entry.split()
            if module + '_CODE' in self.seg and name != 'SYS_CREATE_MESSAGE':       # that one only fills in a segment
                self.trap(module + '_CODE', int(off, 16), size, self.system_call(name))
        self.trap('RBWSNS_09_AUG_85_CODE', 2, 2, lambda: 0xff00)      # is there a Rainbow display board? no
        for off in 0x242, 0x2b2:                          # the kernel's own quick receive and send: one request runs at a time
            self.trap('SYS_SEMAPHORE_SERVICES_CODE', off, 4, lambda: 2)
        self.trap('REM_CODE', 0x1c0f, 12, self.new_port)
        self.trap('SY2_SEGMENT_MANAGER_CODE', 0x895, 8, self.segment_size)
        self.trap('SYS_MESSAGE_SERVICE_CODE', 0xda3, self.d.entries['SYS_SEND_RECEIVE_MESSAGE'][1], self.drawing_task)
        self.trap('SYS_MESSAGE_SERVICE_CODE', 0x8bb, self.d.entries['SYS_RECEIVE_MESSAGE'][1], self.receive)
        self.trap('SYS_MESSAGE_SERVICE_CODE', 0xb48, self.d.entries['SYS_RESPOND_MESSAGE'][1], self.respond)
        self.trap('SYS_SEMAPHORE_SERVICES_CODE', 0xdc, 4, self.wait)
        self.trap('SYS_SEMAPHORE_SERVICES_CODE', 0x1af, 4, self.sent)
        self.ready = False
        self.next_key = lambda: None                      # gives the keyboard's next record (6 bytes), or None if there is none
        self.word, self.scratch = self.mem.alloc(2), self.mem.alloc(16)
        self.mem.owner = owner

    def put(self, seg, off, *words):
        for i, w in enumerate(words):
            self.mem.ww(seg, off + 2 * i, w)

    def trap(self, module, off, size, fn):
        sel = self.seg[module]

        def handler(cpu):
            was, self.d.cpu = self.d.cpu, cpu
            try:
                r = fn()
            finally:
                self.d.cpu = was
            ip, cs = cpu.pop(), cpu.pop()
            cpu.r[SP] += size
            cpu.r[AX] = r
            cpu.s[CS], cpu.ip = cs, ip
        self.d.cpu.root.traps[sel, off] = handler
        self.mem.write(sel, off, bytes([0xcd, ucpu.TRAP_INT]))

    def system_call(self, name):
        return lambda: self.d.call(name, self.d.entries[name][1])

    def returned(self, cpu):
        raise Returned

    def call(self, module, off, *words):
        """Call a kernel routine with these words, the first pushed first; returns AX. The kernel has a stack of its own, and an
        engine of its own, because the program's is in the middle of a system call."""
        was, before, owner = self.d.cpu, self.depth, self.mem.owner
        self.mem.owner = 0                                # what the kernel asks for stays when the program ends
        depth = before
        if was.s[SS] == self.stack:                       # called while a kernel routine runs: below what that one uses
            depth = min(depth, was.r[SP] - 0x40 & 0xfffe)
        cpu = was.nested()
        cpu.s[SS], cpu.r[SP] = self.stack, depth
        for w in (*words, self.back, 0):
            cpu.push(w)
        cpu.s[DS] = cpu.s[ES] = 0
        cpu.s[CS], cpu.ip = self.seg[module], off
        self.depth = cpu.r[SP] - 0x40
        self.d.cpu = cpu
        try:
            while True:
                cpu.run(1_000_000)
        except Returned:
            return cpu.r[AX]
        finally:
            self.d.cpu, self.depth, self.mem.owner = was, before, owner

    # A program can register routines of its own for the requests from 1C2h on (request 1A7h), and DED draws that way. They are
    # called by a task of the kernel, SCR_KLG, which waits for a message, calls the routine and responds. Here the task's code
    # is run anew for each message, until it responds.
    def drawing_task(self):
        """SYS_SEND_RECEIVE_MESSAGE: message [0-1], mailbox [2-3]. Only the request screen uses it on this board."""
        self.messages.append((self.d.arg(0), self.d.arg(1)))
        self.call('SCR_KLG__02_JUL_85_CODE', 2)
        return 2

    def receive(self):
        """SYS_RECEIVE_MESSAGE: time limit [0], message out [1-2], mailbox [3-4]."""
        if not self.messages:
            raise RuntimeError('a task of the kernel waits for a message, and none is on its way')
        self.d.put(1, *self.messages.pop())
        return 2

    def respond(self):
        raise Returned

    def wait(self):
        """SYS_RECEIVE_SEMAPHORE, called by SCR_KBD (0fe6): no key or other event is waiting in the window's queue. So the keyboard
        sends its next records, until the kernel says with SYS_SEND_SEMAPHORE that one of them was for this window. WDW uses the same
        call to have a port for itself, which it always gets here: nothing else runs."""
        if self.from_wdw():
            return 2
        self.ready = False
        while not self.ready:
            record = self.next_key()
            if record is None:
                raise NeedsKey
            self.keyboard(record)
        return 2

    def from_wdw(self):
        return self.mem.rw(self.d.cpu.s[SS], self.d.cpu.r[SP] + 2) == self.seg['WDW_CODE']

    def sent(self):
        self.ready = self.ready or not self.from_wdw()
        return 2

    def keyboard(self, record):
        """Request 260h, as the keyboard driver makes it: how many records, where. A record is a key, 0 and its code, or a
        movement of the puck: 1 (a place on the tablet) or 2 (a distance), FF, and x and y, a word each (SCR_KBD 0d29, 0a7e)."""
        seg = self.mem.alloc(len(record))
        self.mem.write(seg, 0, record)
        self.request(self.console, 0x260, struct.pack('<5H', 0, 0, len(record) // 6, 0, seg))
        self.mem.release(seg)

    @property
    def arrows(self):
        """Do the arrows move the cursor? The switch that key 8E turns (SCR_KBD 0cd9)."""
        return bool(self.mem.rb(self.seg['SCR_KBD__08_NOV_85_DATA'], 0x718))

    def start(self):
        self.call('SCR_INIT_CODE', 0xfd)
        for n, rgb in ((0, 0x00), (1, 0xff), (8, 0x07), (9, 0x00)):      # what SETCOLOR does in /ETC/RC when DNIX starts
            self.card.set_colour(n, rgb)

    def picture(self, path, scale=1):
        """Save what the screen shows as a PNG: unit 1 of the display. Returns its size."""
        return render.render_window(self.card, path, 1, scale)

    def text(self):
        """The text on the screen, a line for each row of cells from the top. Only the shell's font, 15 lines high: two glyphs a character,
        from 300h, one less than its code. Anything else is a space."""
        x0, y0, cols, rows, _ = render.unit_window(self.card, 1)
        lines = []
        for row in reversed(range(rows)):
            glyphs = [self.mem.rw(*self.card.cell(y0 + row & 0xff, x0 + col & 0xff)) & 0x7ff for col in range(cols)]
            lines.append(''.join(chr((g - 0x300) // 2 + 1) if 0x340 <= g < 0x3fe else ' ' for g in glyphs).rstrip())
        return '\n'.join(lines).strip('\n')

    # ---- a window port, by the kernel's own code (WDW). A port is the selector of its record ------------------------------
    def wdw(self, off, *words):
        """Call WDW with a pointer to a word last; returns (AX, that word)."""
        r = self.call('WDW_CODE', off, *words, self.word, 0)
        return r, self.mem.rw(self.word, 0)

    def open(self, mode=3, parameters=None):
        """Open a window; parameters: 11 bytes, as given to GIO_CREATE. Returns (port or None, AX)."""
        self.mem.write(self.scratch, 0, parameters or self.mem.read(self.seg['WDW_DATA'], 0x10, 11))
        r, _ = self.wdw(0x7d4, self.scratch, 0, mode)
        return (self.port if r == 2 else None), r

    def close(self, port):
        return self.call('WDW_CODE', 0xad7, port, 0, self.d.pid)

    def new_port(self):
        """REM 1c0f: port number out, record, table. The kernel would put the record in the process's table of ports."""
        self.port = self.d.arg(3)
        self.d.put(0, 0)
        return 2

    def segment_size(self):
        """SY2_SEGMENT_MANAGER 0895: size out (a dword), selector."""
        self.d.put(0, self.mem.used[self.d.arg(3)][1], 0)
        return 2

    def read(self, port, seg, off, n, ends=None):
        """Let the user type a line, with the kernel's editing keys. Returns (AX, how many bytes). ends: a pointer to a count and as many
        bytes, each of which ends the line, besides RETURN; without it, the kernel's own choice."""
        if ends:
            return self.wdw(0xf89, port, 0, *ends, seg, off, n)
        return self.wdw(0x122d, port, 0, seg, off, n)

    def write(self, port, seg, off, n):
        """Returns (AX, how many bytes)."""
        return self.wdw(0x1492, port, 0, seg, off, n)

    def write_bytes(self, port, b):
        seg = self.mem.alloc(len(b))
        self.mem.write(seg, 0, b)
        self.write(port, seg, 0, len(b))
        self.mem.release(seg)

    def status(self, port, seg, off, n):
        return self.call('WDW_CODE', 0xba9, port, 0, seg, off, n)

    def control(self, port, seg, off, n):
        return self.call('WDW_CODE', 0xda5, port, 0, seg, off, n)

    def request(self, port, code, record):
        """GIO_ISSUE_SPECIAL_REQUEST, as GIO4 057a does it. Returns (result word, the record as it comes back)."""
        if code in (0x25c, 0x264):                        # these two go to the port's input side (WDW 15b6)
            port = self.mem.rw(port, 0x3a)
        n = len(record) + 0x1b
        m = self.mem.alloc(n)
        self.put(m, 0, n)
        self.put(m, 0xc, code)
        self.mem.write(m, 0x1a, record)
        self.put(m, 0x1a, self.mem.rw(port, 0x2c))
        self.call('SCR_MGR__08_NOV_85_CODE', 0x69f, m, 0)
        r = self.mem.rw(m, 0x18), self.mem.read(m, 0x1a, len(record))
        self.mem.release(m)
        return r
