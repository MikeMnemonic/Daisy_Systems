"""linedump.py "<keys>": each time DED asks for keys after the queue is empty, print its input line (context +0x24)."""
import sys, os
EMU = r'c:/Projects/Sandboxes/SVN/AMY/trunk/Documents/AMY_Chip_Sorted/Daisy_Systems/Maestro_Emulator/emu'
sys.path.insert(0, EMU); os.chdir(EMU)
import run, maestro
from unicorn import UC_HOOK_CODE
import ucpu
orig_init = maestro.Maestro.__init__
def init(self, cpu, *a, **k):
    orig_init(self, cpu, *a, **k)
    img = k['image']; mem = self.mem; st = {}
    def hook(uc, address, size, ud):
        ss, sp = uc.reg_read(ucpu.X.UC_X86_REG_SS), uc.reg_read(ucpu.X.UC_X86_REG_SP)
        st['ctx'] = (mem.rw(ss, sp + 10), mem.rw(ss, sp + 12))
    a_ = img.ded[0x4d] * 16 + 2
    cpu.uc.hook_add(UC_HOOK_CODE, hook, None, a_, a_)
    def src():
        c = st['ctx']; tb = (mem.rw(c[1], c[0] + 0x26), mem.rw(c[1], c[0] + 0x24))
        cnt, idx, pos = (mem.rw(tb[0], tb[1] + o) for o in (2, 4, 6))
        print(f'### input line: count {cnt}, index {idx}, parse position {pos}: '
              f'{bytes(mem.read(tb[0], tb[1] + 8, cnt))!r}; console: {self.pending_output()}', flush=True)
        sp_ = (mem.rw(c[1], c[0] + 0xef), mem.rw(c[1], c[0] + 0xed))
        left, pos = mem.rw(sp_[0], sp_[1] + 6), mem.rw(sp_[0], sp_[1] + 0xa)
        print(f'### key stream: {left} keys at {pos}: {bytes(mem.read(sp_[0], sp_[1] + 0xc + pos, left))!r}', flush=True)
        return None
    self.key_source = src
maestro.Maestro.__init__ = init
sys.argv = ['run.py', '--quiet', '--steps', '400000000', '--keys', sys.argv[1]]
run.main()
