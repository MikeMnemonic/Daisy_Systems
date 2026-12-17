import sys, os
EMU = r'c:/Projects/Sandboxes/SVN/AMY/trunk/Documents/AMY_Chip_Sorted/Daisy_Systems/Maestro_Emulator/emu'
sys.path.insert(0, EMU); os.chdir(EMU)
import run, maestro
M = maestro.Maestro
for name in ('GIO_WRITE', 'GIO_READ_TRANSLATE', 'GIO_READ'):
    orig = getattr(M, name, None)
    if orig is None:
        continue
    def f(self, orig=orig, name=name):
        c = self.cpu
        caller = self.mem.rw(c.s[2], c.r[4] + 2), self.mem.rw(c.s[2], c.r[4])
        if name == 'GIO_WRITE':
            buf, n, port = self.p(0), self.w(4), self.p(5)
            pn = getattr(self, 'ports', {}).get(port[0], {}).get('name')
            print(f'#### GIO_WRITE from {caller[0]:04x}:{caller[1]:04x} to {pn}: {self.mem.read(buf[0], buf[1], n)!r}', flush=True)
        else:
            print(f'#### {name} from {caller[0]:04x}:{caller[1]:04x} args {[hex(self.w(i)) for i in range(8)]}', flush=True)
        return orig(self)
    setattr(M, name, f)
sys.argv = ['run.py', '--quiet', '--steps', '400000000', '--keys', sys.argv[1]]
run.main()
