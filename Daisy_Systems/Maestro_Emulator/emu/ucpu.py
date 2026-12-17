"""ucpu.py: the 8086 CPU on Unicorn, with real-mode memory shared with Python.

Memory is one flat buffer of 1 MB + 64 KB (real-mode linear addresses, segment * 16 + offset), mapped into Unicorn
with mem_map_ptr, so the service layer reads and writes the same bytes the CPU sees, at Python speed. A segment value
is a paragraph number; Memory keeps the (selector, offset) interface of the old interpreter (cpu.py), each segment
being a 64 KB view into the flat buffer.

The engine wrapper UCPU keeps the old interface the service layer uses: r[] and s[] (registers), ip, push/pop,
traps, int_handler, io_out/io_in, count. Differences:
  - INT n calls int_handler(cpu, n) from Unicorn's interrupt hook (nothing is pushed; IP is past the INT);
  - a trap is an INT 0xD1 stub written over the trapped entry point (apply_traps); the hook finds the handler by
    the stub's address and calls it, and the handler returns as the entry's RETF n would;
  - run(n) executes up to n instructions; a Python exception raised in a hook stops the engine and is re-raised;
  - a call made from Python into DED's or Maestro's code (Maestro.call_far) runs on a nested engine (nested()),
    sharing the memory: an engine cannot be re-entered from its own hook.
"""
import ctypes
import site
import sys

try:
    from unicorn import Uc, UC_ARCH_X86, UC_MODE_16, UC_PROT_ALL, UC_HOOK_INTR, UC_HOOK_INSN, UcError
    from unicorn import x86_const as X
except ImportError:                          # python -I hides the user site-packages
    sys.path.append(site.getusersitepackages())
    from unicorn import Uc, UC_ARCH_X86, UC_MODE_16, UC_PROT_ALL, UC_HOOK_INTR, UC_HOOK_INSN, UcError
    from unicorn import x86_const as X

AX, CX, DX, BX, SP, BP, SI, DI = range(8)
ES, CS, SS, DS = range(4)
SIZE = 0x110000
REGS = [X.UC_X86_REG_AX, X.UC_X86_REG_CX, X.UC_X86_REG_DX, X.UC_X86_REG_BX,
        X.UC_X86_REG_SP, X.UC_X86_REG_BP, X.UC_X86_REG_SI, X.UC_X86_REG_DI]
SREGS = [X.UC_X86_REG_ES, X.UC_X86_REG_CS, X.UC_X86_REG_SS, X.UC_X86_REG_DS]
TRAP_INT = 0xd1
NEVER = 0xfffff0f0                           # a stop address the CPU never reaches


class CPUError(Exception):
    pass


class Memory:
    def __init__(self):
        self.buf = (ctypes.c_ubyte * SIZE)()
        self.flat = memoryview(self.buf).cast('B')
        self.segs = {}

    def seg(self, sel):
        v = self.segs.get(sel)
        if v is None:
            v = self.flat[sel * 16:sel * 16 + 0x10000]
            self.segs[sel] = v
        return v

    def add(self, sel, data=b'', size=0):
        self.flat[sel * 16:sel * 16 + len(data)] = data

    def rb(self, sel, off):
        return self.flat[(sel * 16 + (off & 0xffff))]

    def rw(self, sel, off):
        off &= 0xffff
        a = sel * 16
        return self.flat[a + off] | (self.flat[a + ((off + 1) & 0xffff)] << 8)

    def wb(self, sel, off, v):
        self.flat[sel * 16 + (off & 0xffff)] = v & 0xff

    def ww(self, sel, off, v):
        off &= 0xffff
        a = sel * 16
        self.flat[a + off] = v & 0xff
        self.flat[a + ((off + 1) & 0xffff)] = (v >> 8) & 0xff

    def read(self, sel, off, n):
        s = self.seg(sel)
        off &= 0xffff
        return bytes(s[off:off + n])

    def write(self, sel, off, data):
        s = self.seg(sel)
        off &= 0xffff
        s[off:off + len(data)] = bytes(data)


class _Regs:
    def __init__(self, uc, ids):
        self.uc, self.ids = uc, ids

    def __getitem__(self, i):
        return self.uc.reg_read(self.ids[i])

    def __setitem__(self, i, v):
        self.uc.reg_write(self.ids[i], v & 0xffff)


class UCPU:
    def __init__(self, mem, parent=None):
        self.mem = mem
        self.uc = Uc(UC_ARCH_X86, UC_MODE_16)
        self.uc.mem_map_ptr(0, SIZE, UC_PROT_ALL, ctypes.addressof(mem.buf))
        self.r = _Regs(self.uc, REGS)
        self.s = _Regs(self.uc, SREGS)
        self.parent = parent
        root = parent.root if parent else self
        self.root = root
        if parent is None:
            self.traps = {}
            self.ports = {}
            self.int_handler = None
            self.io_out = None
            self.io_in = None
            self.count = 0
            self._child = None
        self.halted = False
        self.pending = None
        self.start_cs = self.start_ip = 0
        self.uc.hook_add(UC_HOOK_INTR, self._intr)
        self.uc.hook_add(UC_HOOK_INSN, self._out, None, 1, 0, X.UC_X86_INS_OUT)
        self.uc.hook_add(UC_HOOK_INSN, self._in, None, 1, 0, X.UC_X86_INS_IN)

    # shared state lives on the root engine
    def __getattr__(self, name):
        if name in ('traps', 'ports', 'int_handler', 'io_out', 'io_in', 'count'):
            return getattr(self.__dict__['root'], name)
        raise AttributeError(name)

    @property
    def ip(self):
        return self.uc.reg_read(X.UC_X86_REG_IP)

    @ip.setter
    def ip(self, v):
        self.uc.reg_write(X.UC_X86_REG_IP, v & 0xffff)

    def push(self, v):
        sp = (self.r[SP] - 2) & 0xffff
        self.r[SP] = sp
        self.mem.ww(self.s[SS], sp, v)

    def pop(self):
        sp = self.r[SP]
        v = self.mem.rw(self.s[SS], sp)
        self.r[SP] = sp + 2
        return v

    def state(self):
        names = ['ax', 'cx', 'dx', 'bx', 'sp', 'bp', 'si', 'di']
        regs = ' '.join(f'{n}={self.r[i]:04x}' for i, n in enumerate(names))
        return (f'{self.s[CS]:04x}:{self.ip:04x} {regs} es={self.s[ES]:04x} ss={self.s[SS]:04x} '
                f'ds={self.s[DS]:04x} fl={self.uc.reg_read(X.UC_X86_REG_FLAGS):04x}')

    # ---- hooks: a Python exception stops the engine and is re-raised by run() --------------------------------------
    def _guard(self, fn, *a):
        try:
            return fn(*a)
        except BaseException as e:           # noqa: BLE001 - re-raised after the engine stops
            self.pending = e
            self.uc.emu_stop()

    def _intr(self, uc, n, ud):
        cs, ip = self.s[CS], self.ip
        self.start_cs, self.start_ip = cs, (ip - 2) & 0xffff
        if n == TRAP_INT:
            t = self.traps.get((cs, (ip - 2) & 0xffff))
            if t is None:
                self.pending = CPUError(f'INT {TRAP_INT:#x} without a trap at {cs:04x}:{(ip - 2) & 0xffff:04x}')
                uc.emu_stop()
                return
            self._guard(t, self)
            return
        if n == 3:
            self.pending = CPUError(f'entered unloaded Maestro code at {cs:04x}:{(ip - 1) & 0xffff:04x}')
            uc.emu_stop()
            return
        self._guard(self.int_handler, self, n)

    def _out(self, uc, port, size, value, ud):
        self.ports[port] = value
        if self.io_out:
            self._guard(self.io_out, port, value, size == 2)

    def _in(self, uc, port, size, ud):
        v = 0
        if self.io_in:
            v = self._guard(self.io_in, port, size == 2) or 0
        return v

    # ---- running ---------------------------------------------------------------------------------------------------
    def apply_traps(self):
        """Write the INT 0xD1 stub over every trapped entry point."""
        for (cs, ip) in self.traps:
            self.mem.write(cs, ip, bytes([0xcd, TRAP_INT]))

    def _start(self, until, count):
        self.pending = None
        lin = self.s[CS] * 16 + self.ip
        try:
            self.uc.emu_start(lin, until, count=count)
        except UcError as e:
            raise CPUError(f'{e} at {self.state()}')
        if self.pending is not None:
            p, self.pending = self.pending, None
            raise p

    def run(self, n):
        """Run up to n instructions (Unicorn counts them; the count is approximate when a hook stops early)."""
        try:
            self._start(NEVER, n)
        finally:
            self.root.count += n             # an upper bound when a hook stopped the slice early

    def nested(self):
        """The engine for a call from Python made while this one is inside a hook (one per nesting depth)."""
        if self.__dict__.get('_child') is None:
            self.__dict__['_child'] = UCPU(self.mem, self)
        return self.__dict__['_child']

    def run_until(self, lin, limit=200_000_000):
        self._start(lin, limit)
