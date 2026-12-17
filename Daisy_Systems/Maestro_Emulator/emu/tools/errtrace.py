"""errtrace.py "<keys>" [code hex]: when DED's error reporter (0182:0002) gets the code, print the call chain."""
import sys, os
EMU = r'c:/Projects/Sandboxes/SVN/AMY/trunk/Documents/AMY_Chip_Sorted/Daisy_Systems/Maestro_Emulator/emu'
sys.path.insert(0, EMU); os.chdir(EMU)
import run, maestro, ucpu
from unicorn import UC_HOOK_CODE
X = ucpu.X
CODE = int(sys.argv[2], 16) if len(sys.argv) > 2 else 0xfef6
orig_init = maestro.Maestro.__init__
def init(self, cpu, *a, **k):
    orig_init(self, cpu, *a, **k)
    img = k['image']; mem = self.mem
    p2s = {p: s for s, p in img.ded.items()}
    def name(cs, ip):
        s = p2s.get(cs)
        return f'{s:04x}:{ip:04x}' if s is not None else f'?{cs:04x}:{ip:04x}'
    def hook(uc, address, size, ud):
        ss, sp, bp = (uc.reg_read(r) for r in (X.UC_X86_REG_SS, X.UC_X86_REG_SP, X.UC_X86_REG_BP))
        code = mem.rw(ss, sp + 4)
        if code != CODE:
            return
        chain = [name(mem.rw(ss, sp + 2), mem.rw(ss, sp))]
        # PL/M frames: [bp] = old bp, [bp+2] = return ip, [bp+4] = return cs (far procs start PUSH DS; PUSH BP)
        for _ in range(12):
            if not bp:
                break
            ip, cs = mem.rw(ss, bp + 2), mem.rw(ss, bp + 4)
            # far procedures push DS before BP: [bp+2] = ds, [bp+4] = ip, [bp+6] = cs
            if cs not in p2s:
                ip, cs = mem.rw(ss, bp + 4), mem.rw(ss, bp + 6)
            chain.append(name(cs, ip))
            bp = mem.rw(ss, bp)
        print(f'### error {code:#06x} reported; call chain (innermost first): ' + ' <- '.join(chain), flush=True)
    a = img.ded[0x182] * 16 + 2
    cpu.uc.hook_add(UC_HOOK_CODE, hook, None, a, a)
maestro.Maestro.__init__ = init
sys.argv = ['run.py', '--steps', '400000000', '--keys', sys.argv[1]]
run.main()
