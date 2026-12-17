"""check.py: run the 5.01 state-machine and PAL tools on Daisy's demos and compare what they write.

    python check.py

The demos are copied from the 5.01 applications disk to a temporary folder. FSMC and MINI are compared with the 4.05 versions,
run on the same input by Maestro_Emulator; PALVLA with VLAIF.OUT, the output Daisy shipped with its demo. DANCE, DRINK and FIG turn
the demo's drawing into a state machine, which is compared with the one Daisy shipped. DED draws the same sheet on the screen, and
its lines and letters are compared with those DED 4.05 draws; the two versions' colours and frames differ. Then both get the same
keys, which draw a wire with the arrows, and 5.01 draws it once more with the puck. Last, the DNIX shell runs MINI, COPY and a pipeline,
and TEC edits a file that the shell has made. SIFT and SOM run as in Daisy's FSMC.DEMO; the names in SIFT's files are compared with those from
SIFT 4.05. The two versions order and number some entries differently, so the files are not the same. But they mean the same: the files
of SIFT 5.01, with the names put in 4.05's order by ../tools/sif_for_405.py, go through SOM 4.05 into DLS 4.05, the simulator, which must
draw the same waves as from 4.05's own files. That is done with the FSMC and the PAL demo.
"""
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

sys.path.append(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'tools'))

import run
from dnix import DISKS, HERE
from screen import key, puck
from sif_for_405 import convert

MAESTRO = os.path.join(HERE, '..', '..', 'Maestro_Emulator', 'emu', 'run.py')
WIRE = r'WIRE\r' + r'\xdc' * 6 + r'\xd7' * 12 + r'\x96' + r'\xdc' * 30 + r'\xd7' * 4 + r'\x96' + r'\xdc' * 20 + r'\xdf' * 12 + r'\x96\r'
MARKS = (49, 175), (259, 203), (399, 119)                        # where those arrows put the cursor for each MARK
PROFILE = os.path.join('PROJECT', 'CSD', 'PROFILE.DED')          # Daisy's profile for DED 5.01
WAVES = r'GET FMT\rVI 0 100\rRUN 10000\rST 0\rW\r'               # what DLS is told: run the demo and show the waves


def read(*p):
    with open(os.path.join(*p), 'rb') as f:
        return f.read()


def drawing(path, scale, x, y, cursor=None):
    """The inside of DED's frame in a picture, as drawn or not drawn for each pixel. cursor: the cell to leave out."""
    from PIL import Image
    im = Image.open(path).convert('RGB')
    im = im.resize((im.width // scale, im.height // scale), Image.NEAREST).crop((x, y, x + 980, y + 683))
    if cursor:
        im.paste((0, 0, 0), (*cursor, cursor[0] + 7, cursor[1] + 7))
    return bytes(any(p) for p in zip(*(c.tobytes() for c in im.split())))


def waves(root, demo, png):
    """SOM and DLS 4.05 on the SIF files in a demo's folder: the picture of the waves, or None if DLS reports an error."""
    for name in ('IMAGE.SOM', 'T0.SOM'):
        if os.path.exists(os.path.join(root + demo, name)):
            os.remove(os.path.join(root + demo, name))
    maestro = [sys.executable, MAESTRO, '--quiet', '--root', root, '--dir', demo, '--program']
    subprocess.run([*maestro, 'SOM', '--args', '- - SOM_MCF'], check=True, stdout=subprocess.DEVNULL)
    said = subprocess.run([*maestro, 'DLS', '--png', png, '--keys', WAVES], check=True, stdout=subprocess.PIPE).stdout
    from PIL import Image
    return None if b'SIM E' in said else Image.open(png[:-4] + '_window.png').convert('RGB').tobytes()


def simulate(check, top, old, new, demo, me):
    """Both versions' way from a demo's drawing to the simulator's input, and the waves that DLS 4.05 draws from it."""
    for program, args in (('SPARC', '(SIF.MCF -ON O)'), ('DANCE', '1'), ('DRINK', '1'), ('SIFT', '- - SIF_CONFIG')):
        subprocess.run([sys.executable, MAESTRO, '--quiet', '--root', old, '--dir', demo, '--program', program, '--args', args],
                       check=True, stdout=subprocess.DEVNULL)
        if program == 'SPARC':
            shutil.copy(os.path.join(old + demo, 'SIF.LIB'), os.path.join(old, 'PROJECT', 'LIB', 'SIFT_LIB', 'SIF.LIB'))
    for line in ('SPARC SIF.MCF -O', 'DANCE 1', 'DRINK 1', 'SIFT -C SIF_CONFIG -LIB SIF.LIB -M5', 'SOM SOM_MCF -M5'):
        program, *args = line.split()
        said = []
        run.run(new, program, args, demo, me, out=said.append)
    for name in ('1.SIF', 'TREE.SIF'):
        a, b = read(new + demo, name), read(old + demo, name)
        names = re.findall(rb'[ -~]{3,}', a)
        check(f'SIFT 5.01 and 4.05: the names in {demo[6:]}/{name}, and its length', (len(a), *names), (len(b), *re.findall(rb'[ -~]{3,}', b)), 'items')
    check(f"SOM 5.01 on SIFT's files of {demo[6:]}: no user errors", b'No user errors' in b''.join(said), True, None)
    disk = glob.glob(os.path.join(DISKS, '*DAISY1__DESENG08*'))[0]           # 5.01 writes these two files in a new way
    for name in ('SOM_MCF', 'FMT'):
        shutil.copy(os.path.join(disk + demo, name), old + demo)
    if demo.endswith('PAL_DEMO'):                                    # two parts have other names in 5.01's drawing
        with open(os.path.join(old + demo, 'SOM_MCF'), 'r+b') as f:
            text = re.sub(rb' 1:C([13])!', rb' 1:CMP\1!', f.read())
            f.seek(0)
            f.write(text)
    a = waves(old, demo, os.path.join(top, 'waves.png'))
    for name in ('1.SIF', 'TREE.SIF', 'SIF.LIB', '1.DIF', 'TREE.DLNK'):
        shutil.copy(os.path.join(new + demo, name), old + demo)
    with open(os.path.join(old + demo, '1.SIF'), 'wb') as f:
        f.write(convert(read(new + demo, '1.SIF')))
    b = waves(old, demo, os.path.join(top, 'waves.png'))
    check(f"DLS 4.05: the waves of {demo[6:]} from SIFT 5.01's files and from 4.05's", b or b'5.01: error', a or b'4.05: error')


def main():
    disk = glob.glob(os.path.join(DISKS, '*DAISY1__UNK15_*'))[0]
    ok = True

    def check(what, a, b, unit='bytes'):
        nonlocal ok
        ok &= a == b
        print('same     ' if a == b else 'DIFFERENT', what + (f' ({len(a)} {unit})' if unit else ''))
    with tempfile.TemporaryDirectory() as top:
        old, new = os.path.join(top, '4.05'), os.path.join(top, '5.01')
        for r in (old, new):
            for d in ('FSMC_DEMO', 'PAL_DEMO'):
                shutil.copytree(os.path.join(disk, 'USER', 'DEMO', d), os.path.join(r, 'USER', d))
        fsm, pal = '/USER/FSMC_DEMO/PLA_DEF', '/USER/PAL_DEMO'
        for program, a, b in (('FSMC', '1.FSM', 'PLA_OUT'), ('MINI', 'PLA_OUT', 'PLA_MIN')):
            subprocess.run([sys.executable, MAESTRO, '--root', old, '--dir', fsm, '--program', program, '--args', f'({a} {b})'],
                           check=True, stdout=subprocess.DEVNULL)
            run.run(new, program, [a, 'TO', b], fsm, out=lambda b: None)
            check(f'{program} 5.01 and 4.05: {b}', read(new + fsm, b), read(old + fsm, b))
        for program, *args in (('DANCE', '1'), ('DRINK', '1'), ('FIG', 'TO', 'NEW.FSM')):
            run.run(new, program, args, fsm, ['PROFILE=/USER/DEMO/TCAL_DEMO'], out=lambda b: None)
        check("DANCE, DRINK and FIG 5.01 and Daisy's own 1.FSM", read(new + fsm, 'NEW.FSM'),
              read(disk, 'USER', 'DEMO', 'FSMC_DEMO', 'PLA_DEF', '1.FSM'))
        shutil.copy(os.path.join(disk, 'PROJECT', 'LIB', 'FSM_LIB', 'PAL.TAB'), new + pal)
        run.run(new, 'PALVLA', ['DEMO.ASM', 'TO', 'NEW.OUT'], pal, out=lambda b: None)
        check("PALVLA 5.01 and Daisy's own VLAIF.OUT", read(new + pal, 'NEW.OUT'), read(disk, 'USER', 'DEMO', 'PAL_DEMO', 'VLAIF.OUT'))
        shutil.copytree(os.path.join(os.path.dirname(MAESTRO), 'root', 'PROJECT'), os.path.join(old, 'PROJECT'))
        me = ['PROFILE=/USER/DEMO/TCAL_DEMO']
        for demo in (pal, fsm.rsplit('/', 1)[0]):
            simulate(check, top, old, new, demo, me)
        os.mkdir(os.path.join(new, 'USER', 'ME'))
        shutil.copy(glob.glob(os.path.join(DISKS, '*', PROFILE))[0], os.path.join(new, 'USER', 'ME', 'PROFILE'))
        a, b = os.path.join(top, 'a.png'), os.path.join(top, 'b.png')
        subprocess.run([sys.executable, MAESTRO, '--quiet', '--root', old, '--dir', fsm, '--args', '1', '--png', a], check=True,
                       stdout=subprocess.DEVNULL)
        _, d = run.run(new, 'DED', ['1'], fsm, ['PROFILE=/USER/ME'], out=lambda b: None, screen=True)
        d.screen.picture(b)
        a, b = drawing(a[:-4] + '_window.png', 2, 10, 7), drawing(b, 1, 17, 14)
        check(f"DED 5.01 and 4.05: the drawing, {sum(b)} pixels set", b, a, 'pixels')
        a, b, cursor = os.path.join(top, 'c.png'), os.path.join(top, 'd.png'), (382, 658)
        subprocess.run([sys.executable, MAESTRO, '--quiet', '--root', old, '--dir', fsm, '--args', '1', '--png', a, '--keys', WIRE],
                       check=True, stdout=subprocess.DEVNULL)
        a = drawing(a[:-4] + '_window.png', 2, 10, 7, cursor)
        records = [key(k) for k in b'WIRE\r']
        for x, y in MARKS:
            records += puck(x, y), key(0x96)
        records = iter(records + [key(0x0d)])
        for how, keys in (('arrows', b'\x8e' + run.unescape(WIRE)), ('puck', lambda screen: next(records, None))):
            _, d = run.run(new, 'DED', ['1'], fsm, ['PROFILE=/USER/ME'], out=lambda b: None, screen=True, keys=keys)
            d.screen.picture(b)
            c = drawing(b, 1, 17, 14, cursor)
            check(f"DED 5.01 and 4.05: a wire drawn with the {how}, {sum(c)} pixels set", c, a, 'pixels')
        keys = r'MINI PLA_OUT TO S1; COPY S1 TO S2\rTYPE S2 | TYPE > S3\rTYPE << E > T\rone two\rthree\rE\rTEC T\rONE\x97EXIT\rCOPY T TO T2\rlogout\r'
        code, d = run.run(new, 'sh', [], fsm, out=lambda b: None, screen=True, keys=run.unescape(keys))
        check("the shell's MINI, COPY and pipeline, and 4.05's PLA_MIN", read(new + fsm, 'S3'), read(old + fsm, 'PLA_MIN'))
        check('the shell, and a file changed with TEC', read(new + fsm, 'T2'), b'ONE two\rthree\r')
        if code is None or d.problems:
            ok = False
            print('DIFFERENT the shell did not end as it should:', d.problems)
    sys.exit(0 if ok else 1)


if __name__ == '__main__':
    main()
