import sys, os
EMU = r'c:/Projects/Sandboxes/SVN/AMY/trunk/Documents/AMY_Chip_Sorted/Daisy_Systems/Maestro_Emulator/emu'
sys.path.insert(0, EMU); os.chdir(EMU)
import run, maestro, ucpu
from unicorn import UC_HOOK_CODE, UC_HOOK_BLOCK
X = ucpu.X
orig_init = maestro.Maestro.__init__
def init(self, cpu, *a, **k):
    orig_init(self, cpu, *a, **k)
    img = k['image']; mem = self.mem
    para2seg = {p: s for s, p in img.ded.items()}
    entry = img.ded[0x4d] * 16 + 2
    st = {'on': False, 'n': 0, 'ret': None, 'blocks': []}
    def buf(ctx):
        tb = (mem.rw(ctx[1], ctx[0] + 0x26), mem.rw(ctx[1], ctx[0] + 0x24))
        return [mem.rw(tb[0], tb[1] + o) for o in (0, 2, 4, 6)], bytes(mem.read(tb[0], tb[1] + 8, 8)).hex(' ')
    def code(uc, address, size, ud):
        ss, sp = uc.reg_read(X.UC_X86_REG_SS), uc.reg_read(X.UC_X86_REG_SP)
        if address == entry:
            mode = mem.rw(ss, sp + 4) & 0xff
            st['n'] += 1
            ctx = (mem.rw(ss, sp + 10), mem.rw(ss, sp + 12)); st['ctx'] = ctx
            if mode == 0 and not st.get('done'):
                st['on'] = True; st['ret'] = mem.rw(ss, sp + 2) * 16 + mem.rw(ss, sp)
                uc.hook_add(UC_HOOK_CODE, code, None, st['ret'], st['ret'])
                print('ENTRY mode 0, buffer (+0,+2,+4,+6), bytes:', buf(ctx), flush=True)
        elif address == st['ret'] and st['on']:
            st['on'] = False; st['done'] = True
            print('RETURN ax=%#x buffer' % uc.reg_read(X.UC_X86_REG_AX), buf(st['ctx']), flush=True)
            print(' '.join(st['blocks']), flush=True)
    def block(uc, address, size, ud):
        if st['on']:
            cs = uc.reg_read(X.UC_X86_REG_CS)
            seg = para2seg.get(cs)
            if seg is not None:
                tag = f'{seg:x}:{uc.reg_read(X.UC_X86_REG_IP):04x}'
                if not st['blocks'] or st['blocks'][-1] != tag:
                    st['blocks'].append(tag)
    cpu.uc.hook_add(UC_HOOK_CODE, code, None, entry, entry)
    cpu.uc.hook_add(UC_HOOK_BLOCK, block)
maestro.Maestro.__init__ = init
sys.argv = ['run.py', '--quiet', '--steps', '400000000', '--keys', sys.argv[1]]
run.main()
