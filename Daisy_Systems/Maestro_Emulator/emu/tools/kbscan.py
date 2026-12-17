import sys, os
EMU = r'c:/Projects/Sandboxes/SVN/AMY/trunk/Documents/AMY_Chip_Sorted/Daisy_Systems/Maestro_Emulator/emu'
sys.path.insert(0, EMU); os.chdir(EMU)
import run, maestro, ucpu
from unicorn import UC_HOOK_CODE
X = ucpu.X
orig_init = maestro.Maestro.__init__
ACT = {}
def init(self, cpu, *a, **k):
    orig_init(self, cpu, *a, **k)
    img = k['image']; mem = self.mem
    base = img.ded[0x4d] * 16
    def at(off): return base + off
    def bp(uc, o): return (uc.reg_read(X.UC_X86_REG_BP) + o) & 0xffff
    def code(uc, address, size, ud):
        ss = uc.reg_read(X.UC_X86_REG_SS)
        off = address - base
        if off == 0x0b6e:
            sp = uc.reg_read(X.UC_X86_REG_SP)
            src = (mem.rw(ss, sp + 0x10), mem.rw(ss, sp + 0xe))
            left, pos = mem.rw(src[0], src[1] + 6), mem.rw(src[0], src[1] + 0xa)
            print(f'  scan: stream has {left} keys at {pos}: {bytes(mem.read(src[0], src[1] + 0xc + pos, min(left, 12))).hex(" ")}', flush=True)
        elif off == 0x0d06:
            key = mem.rb(ss, bp(uc, -0xf)); cat = mem.rb(ss, bp(uc, -0x14)); st = mem.rb(ss, bp(uc, -0x12))
            print(f'    key {key:#04x} state {st} category {cat} -> action {uc.reg_read(X.UC_X86_REG_DX) & 0xff} '
                  f'next state {mem.rb(ss, bp(uc, -0x13))} stop {mem.rb(ss, bp(uc, -0x16))}', flush=True)
        elif off == 0x0d6f:
            print('    action at 0d61: key put back (index - 1)', flush=True)
        elif off == 0x0db9:
            print(f'  scan ends after {mem.rw(ss, bp(uc, -0xa))} keys', flush=True)
    for o in (0x0b6e, 0x0d06, 0x0d6f, 0x0db9):
        cpu.uc.hook_add(UC_HOOK_CODE, code, None, at(o), at(o))
maestro.Maestro.__init__ = init
sys.argv = ['run.py', '--steps', '400000000', '--keys', sys.argv[1]]
run.main()
