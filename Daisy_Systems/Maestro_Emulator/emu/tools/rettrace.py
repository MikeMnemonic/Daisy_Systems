"""rettrace.py "<keys>" SEG:OFF[,SEG:OFF...]: print each call of the given DED far procedures (DED segment numbers,
e.g. 00b3:097d) and the AX they return, in order. Keys as for run.py; SAVE is not added."""
import sys, os
EMU = r'c:/Projects/Sandboxes/SVN/AMY/trunk/Documents/AMY_Chip_Sorted/Daisy_Systems/Maestro_Emulator/emu'
sys.path.insert(0, EMU); os.chdir(EMU)
import run, maestro, ucpu
from unicorn import UC_HOOK_CODE
X = ucpu.X
TARGETS = [tuple(int(v, 16) for v in t.split(':')) for t in sys.argv[2].split(',')]
orig_init = maestro.Maestro.__init__


def init(self, cpu, *a, **k):
    orig_init(self, cpu, *a, **k)
    img = k['image']; mem = self.mem
    p2s = {p: s for s, p in img.ded.items()}
    hooked = set()
    pending = {}                         # return linear address -> stack of names (innermost call last)

    def on_entry(uc, address, size, nm):
        ss, sp = uc.reg_read(X.UC_X86_REG_SS), uc.reg_read(X.UC_X86_REG_SP)
        ip, cs = mem.rw(ss, sp), mem.rw(ss, sp + 2)
        if cs not in p2s:                # a near procedure: only IP was pushed, the caller is in the same segment
            cs = uc.reg_read(X.UC_X86_REG_CS)
        caller = f'{p2s.get(cs, -1):04x}:{ip:04x}'
        print(f'### {nm} called from {caller}', flush=True)
        lin = cs * 16 + ip
        pending.setdefault(lin, []).append(nm)
        if lin not in hooked:
            hooked.add(lin)
            uc.hook_add(UC_HOOK_CODE, on_return_any, None, lin, lin)

    def on_return_any(uc, address, size, ud):
        stack = pending.get(address)
        if stack:
            nm = stack.pop()
            print(f'### {nm} returns {uc.reg_read(X.UC_X86_REG_AX):#06x}', flush=True)

    for seg, off in TARGETS:
        a = img.ded[seg] * 16 + off
        cpu.uc.hook_add(UC_HOOK_CODE, on_entry, f'{seg:04x}:{off:04x}', a, a)


maestro.Maestro.__init__ = init
sys.argv = ['run.py', '--quiet', '--steps', '400000000', '--keys', sys.argv[1]] + sys.argv[3:]
run.main()
