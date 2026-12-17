"""manual_shots.py: take the screenshots for manual/MANUAL.md by driving DED headless.

    python tools/manual_shots.py [OUTDIR] [--only NAME,...]

Each scenario runs DED in a fresh copy of emu/root (in a temporary folder). The emulator runs on a thread whose
keyboard reads block, as in live.py; a step sends keys, waits until DED asks for more, and saves the screen with
live.py's renderer (pixel-for-pixel render.py's picture, first blink phase). Keys are written as for run.py --keys.
"""
import os
import shutil
import sys
import tempfile
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
EMU = os.path.dirname(HERE)
sys.path.insert(0, EMU)
sys.path.insert(0, HERE)
from ucpu import UCPU, Memory, CS, SS, DS, ES, SP, CPUError  # noqa: E402
from maestro import Maestro, Exit, WaitingForKeys  # noqa: E402
from image import Image as DedImage  # noqa: E402
import run  # noqa: E402
import live  # noqa: E402

DECODED = os.path.join(EMU, '..', '..', '..', 'Atari_IC_Design', '14_Tools_and_Decoded_Outputs', 'Decoded_Drawings')
DRAWINGS = os.path.join(EMU, '..', '..', '..', 'Atari_IC_Design', '07_Schematic_Drawings', 'Daisy_Drawings_1985')


class CountingInput(live.Input):
    def __init__(self):
        super().__init__()
        self.reads = 0

    def get_all(self):
        out = super().get_all()
        with self.cv:
            self.reads += 1
        return out


class Session:
    def __init__(self, pages=None, softkeys=True, fixes=(), program='DED'):
        self.tmp = tempfile.mkdtemp(prefix='ded_manual_')
        self.root = os.path.join(self.tmp, 'root')
        shutil.copytree(os.path.join(EMU, 'root'), self.root)
        daisy = os.path.join(self.root, 'USER', 'DAISY')      # start with no pages: root has the AMY top sheet
        for f in os.listdir(daisy):
            if f.endswith(('.DRAW', '.SHAD', '.BAK', '.INFO')) and f[0].isdigit():
                os.remove(os.path.join(daisy, f))
        for name, src in (pages or {}).items():          # install drawings: '1.DRAW' -> archive file (unwrapped)
            sys.path.insert(0, DECODED)
            import dwgrender
            data = dwgrender.unwrap(open(src, 'rb').read())
            open(os.path.join(self.root, 'USER', 'DAISY', name), 'wb').write(data)
        self.log_lines = []
        mem = Memory()
        img = DedImage(mem, Maestro.NATIVE, program)
        if fixes:
            import patches
            patches.apply(mem, img, list(fixes))
        self.cpu = cpu = UCPU(mem)
        self.os = os_ = Maestro(cpu, self.root, log=self.log_lines.append, native_services=img.services, image=img)
        os_.trace = False
        img.start(cpu)
        if softkeys and program == 'DED':
            os_.install_softkeys('/PROJECT DED_SOFT.SFK')
        self.inp = CountingInput()
        os_.keys = []
        os_.key_source = self.inp.get_all
        self.screen = live.Screen(os_)
        self.state = 'running'
        self.thread = threading.Thread(target=self._run, daemon=True)
        self.thread.start()
        self.settle()

    def _run(self):
        try:
            while True:
                self.cpu.run(run.SLICE)
        except Exit as e:
            self.state = f'exit: {e}'
        except WaitingForKeys:
            self.state = 'closed'
        except CPUError as e:
            self.state = f'cpu error: {e}'

    def settle(self, timeout=120):
        """Wait until DED is blocked in a keyboard read with nothing queued."""
        t = time.time()
        while time.time() - t < timeout:
            time.sleep(0.05)
            if not self.thread.is_alive():
                return
            with self.inp.cv:
                if self.inp.waiting and not self.inp.items:
                    break
        time.sleep(0.1)

    def keys(self, text):
        """Send keys (run.py --keys syntax) and wait until DED wants more. Items go one read at a time, so that each
        cursor move happens before the button after it, as on the workstation."""
        for item in run.unescape(text):
            n = self.inp.reads
            self.inp.put(item)
            t = time.time()
            while self.inp.reads == n and time.time() - t < 60 and self.thread.is_alive():
                time.sleep(0.005)
        self.settle()
        return self

    def console(self):
        return [m.split('] ', 1)[1] for m in self.log_lines if m.strip().startswith('[/:CI]')]

    def errors(self):
        return [m.strip().lstrip('* ') for m in self.log_lines if '*** DED error' in m]

    def shot(self, path, crop=None, scale=1):
        img, _ = self.screen.frame()
        if crop:
            img = img.crop(crop)
        if scale != 1:
            img = img.resize((img.width * scale, img.height * scale), live.PILImage.NEAREST)
        img.save(path)
        return img.size

    def close(self):
        self.inp.close()
        self.thread.join(5)
        shutil.rmtree(self.tmp, ignore_errors=True)


if __name__ == '__main__':
    import manual_scenarios
    out = sys.argv[1] if len(sys.argv) > 1 and not sys.argv[1].startswith('--') else os.path.join(EMU, 'manual', 'images')
    only = None
    if '--only' in sys.argv:
        only = set(sys.argv[sys.argv.index('--only') + 1].split(','))
    os.makedirs(out, exist_ok=True)
    manual_scenarios.run_all(Session, out, only, DRAWINGS)
