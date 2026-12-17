"""pcpu.py: the 80286's protected mode on Unicorn, as DNIX 5.01 uses it.

A segment value is a selector: 8 times the number of an entry in a table (the GDT) that holds the segment's start, its length and
whether it is code. So programs may have far more than 1 MB. Everything runs at the highest privilege, in one table: DNIX's own
privilege levels and local tables are not imitated. Unicorn refuses a selector that is not in the table, but does not check that a
program stays inside a segment; only the system calls' own reads and writes are checked.

ProtectedMemory hands out the segments and has the same (selector, offset) calls as Maestro_Emulator/emu/ucpu.py's Memory;
PCPU is its UCPU with the table switched on.
"""
import ctypes
import os
import struct
import sys

MAESTRO = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'Maestro_Emulator')
if os.path.join(MAESTRO, 'emu') not in sys.path:
    sys.path.append(os.path.join(MAESTRO, 'emu'))
import ucpu  # noqa: E402
from unicorn import Uc, UC_ARCH_X86, UC_MODE_32, UC_PROT_ALL, UC_HOOK_INTR, UC_HOOK_INSN  # noqa: E402
from unicorn import x86_const as X  # noqa: E402

SIZE = 16 << 20                                  # all that an 80286 can address
TABLE = 0x100000                                 # the GDT's place; the first megabyte is left to the hardware, such as the display card
HEAP, HIGH = TABLE + 0x10000, 0xf00000            # the last megabyte is the hardware's too
DATA, CODE = 0x92, 0x9a                          # access bytes: writable data, readable code


class OutOfMemory(Exception):
    pass


class ProtectedMemory:
    """Memory and the segments in it. alloc() gives a selector; used: selector -> (start, length)."""

    def __init__(self):
        self.buf = (ctypes.c_ubyte * SIZE)()
        self.flat = memoryview(self.buf).cast('B')
        self.free = [(HEAP, HIGH - HEAP)]
        self.used = {}
        self.spare = list(range(0xfff8, 0x100, -8))                     # selectors; the lowest is given out first
        self.engines = []
        self.owner, self.owners = 1, {}                                 # the process that asks now; selector -> its process
        self.late = []                                                  # released ones, used again when the others are gone

    def alloc(self, size, kind=DATA):
        size = max(size, 1)
        n = size + 15 & ~15
        for i, (at, have) in enumerate(self.free):
            if have >= n:
                break
        else:
            raise OutOfMemory(size)
        if not self.spare:
            self.spare, self.late = self.late[::-1], []
            if not self.spare:
                raise OutOfMemory('selectors')
        self.free[i:i + 1] = [(at + n, have - n)] if have > n else []
        self.flat[at:at + n] = bytes(n)
        if kind == CODE:                                                # the engines keep what they translated from here before
            for uc in self.engines:
                uc.ctl_remove_cache(at, at + n)
        return self.enter(at, size, kind)

    def enter(self, at, size, kind=DATA):
        """A selector for a place in memory that alloc() did not hand out: the hardware's. release() then forgets only the
        selector."""
        sel = self.spare.pop()
        self.used[sel], self.owners[sel] = (at, size), self.owner
        self.flat[TABLE + sel:TABLE + sel + 8] = struct.pack('<HHBBH', size - 1, at & 0xffff, at >> 16, kind, 0)
        return sel

    def release(self, sel):
        at, size = self.used.pop(sel)
        del self.owners[sel]
        self.flat[TABLE + sel:TABLE + sel + 8] = bytes(8)
        self.late.append(sel)
        if not HEAP <= at < HIGH:
            return
        merged = []
        for p, m in sorted(self.free + [(at, size + 15 & ~15)]):
            if merged and merged[-1][0] + merged[-1][1] == p:
                merged[-1] = merged[-1][0], merged[-1][1] + m
            else:
                merged.append((p, m))
        self.free = merged

    def at(self, sel, off, n):
        """The place in memory of n bytes of a segment."""
        off &= 0xffff
        s = self.used.get(sel & 0xfff8)
        if s is None or off + n > s[1]:
            raise ucpu.CPUError(f'{n} bytes at {sel:04x}:{off:04x}, outside the segment' +
                                (f' of {s[1]:#x} bytes' if s else ': there is none'))
        return s[0] + off

    def room(self, sel, off):
        """How many bytes there are from here to the end of the segment."""
        s = self.used.get(sel & 0xfff8)
        return max(0, s[1] - (off & 0xffff)) if s else 0

    def rb(self, sel, off):
        return self.flat[self.at(sel, off, 1)]

    def rw(self, sel, off):
        a = self.at(sel, off, 2)
        return self.flat[a] | self.flat[a + 1] << 8

    def wb(self, sel, off, v):
        self.flat[self.at(sel, off, 1)] = v & 0xff

    def ww(self, sel, off, v):
        a = self.at(sel, off, 2)
        self.flat[a:a + 2] = struct.pack('<H', v & 0xffff)

    def read(self, sel, off, n):
        if not n:
            return b''
        a = self.at(sel, off, n)
        return bytes(self.flat[a:a + n])

    def write(self, sel, off, data):
        if len(data):
            a = self.at(sel, off, len(data))
            self.flat[a:a + len(data)] = bytes(data)

    def add(self, sel, data=b'', size=0):
        self.write(sel, 0, data)


class PCPU(ucpu.UCPU):
    def __init__(self, mem, parent=None):
        self.mem = mem
        self.uc = Uc(UC_ARCH_X86, UC_MODE_32)
        mem.engines.append(self.uc)
        self.uc.mem_map_ptr(0, SIZE, UC_PROT_ALL, ctypes.addressof(mem.buf))
        self.uc.reg_write(X.UC_X86_REG_GDTR, (0, TABLE, 0xffff, 0))
        self.uc.reg_write(X.UC_X86_REG_CR0, 0x11)
        self.r = ucpu._Regs(self.uc, ucpu.REGS)
        self.s = ucpu._Regs(self.uc, ucpu.SREGS)
        self.parent = parent
        self.root = parent.root if parent else self
        if parent is None:
            self.traps, self.ports = {}, {}
            self.int_handler = self.io_out = self.io_in = self._child = None
            self.count = 0
        self.halted, self.pending, self.start_cs, self.start_ip = False, None, 0, 0
        self.uc.hook_add(UC_HOOK_INTR, self._intr)
        self.uc.hook_add(UC_HOOK_INSN, self._out, None, 1, 0, X.UC_X86_INS_OUT)
        self.uc.hook_add(UC_HOOK_INSN, self._in, None, 1, 0, X.UC_X86_INS_IN)

    def _start(self, until, count):
        self.pending = None
        try:
            self.uc.emu_start(self.ip, until, count=count)         # in this mode Unicorn takes the offset in CS
        except ucpu.UcError as e:
            raise ucpu.CPUError(f'{e} at {self.state()}') from None
        if self.pending is not None:
            p, self.pending = self.pending, None
            raise p

    def nested(self):
        if self.__dict__.get('_child') is None:
            self.__dict__['_child'] = PCPU(self.mem, self)
        return self.__dict__['_child']


if __name__ == '__main__':                       # a test: a far call between two code segments and a string copy
    m = ProtectedMemory()
    c1, c2, d, st = m.alloc(64, CODE), m.alloc(64, CODE), m.alloc(32), m.alloc(64)
    m.write(d, 0, b'hello')
    m.write(c1, 0, bytes.fromhex('9a0000') + struct.pack('<H', c2) + bytes.fromhex('cd1f ebfe'))
    m.write(c2, 0, bytes.fromhex('b90500be0000bf1000fcf3a4cb'))
    c = PCPU(m)
    c.s[ucpu.CS], c.ip, c.s[ucpu.SS], c.r[ucpu.SP] = c1, 0, st, 64
    c.s[ucpu.DS] = c.s[ucpu.ES] = d
    c.int_handler = lambda cpu, n: print('int', hex(n), m.read(d, 16, 5), cpu.state())
    c.run(20)
