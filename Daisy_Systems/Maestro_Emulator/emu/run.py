"""run.py: load DED and Maestro into real-mode memory and run DED on Unicorn with the Maestro service layer.

    python run.py [--steps N] [--root DIR] [--quiet] [--keys K] [-i] [--png FILE]

The image (image.py) puts DED's segments and the Maestro segments the native code needs at real paragraphs, with
their fixups relocated. The start-up registers come from DED's REGINT record: CS:IP = segment 89:0002 (DEMAIN),
SS:SP = segment 3:2000 (the 8 KB STACK segment), DS = segment 90 (DEMAIN's data). The CPU is Unicorn (ucpu.py).
"""
import argparse
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ucpu import UCPU, Memory, CPUError, CS, SS, DS, ES, SP  # noqa: E402
from maestro import Maestro, Exit, WaitingForKeys  # noqa: E402
from image import RELEASE, Image  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))

ENTRY = (89, 0x0002)
STACK = (3, 0x2000)
DATA = 90
SLICE = 2_000_000


# The console's own keys (Maestro CI_UTLS 18f1-1a0e): function codes of the console's key records, a different
# name space from DED's key codes (DED's buttons 0x93-0x97 overlap the console's cursor functions 0x90-0x98).
CONSOLE_KEYS = {'NEXTAREA': 0xa9, 'PREVAREA': 0xa8, 'MENUTOGGLE': 0xb0, 'AREASTEP': 0xb1}
# DED's ten buttons are the key codes in DEKBDR's DS:0 table (button n = the nth code): MARK 96, PLACE 97,
# SELECT 95, EXTRACT 94, DEFINE 1b, RESTORE 9c, EXECUTE 0d, CANCEL b2, ERASE d3, MACRO b3.
BUTTONS = {'MENU': 0xb1, 'SNAP': 0x93, 'EXTRACT': 0x94, 'SELECT': 0x95, 'MARK': 0x96, 'PLACE': 0x97, 'MACRO': 0xb3,
           'DEFINE': 0x1b, 'RESTORE': 0x9c, 'CANCEL': 0xb2, 'ERASE': 0xd3,
           'GRID': 0x92, 'VIDEO': 0xef, 'OUTPUT': 0x90, 'ABORT': 0x80,    # the keyboard driver's (maestro.driver_key)
           'ZOOM': 0xd9, 'RETURN': 0x0d, 'EXECUTE': 0x0d, 'ESC': 0x1b}
MOVES = {'up': (0, 1), 'down': (0, -1), 'left': (-1, 0), 'right': (1, 0)}   # cell rows increase up the screen


def unescape(text):
    """Keys typed as text -> a list of key bytes (ints) and cursor movements (tuples).
    Python escapes work (\\r, \\x93). In braces: {at col,row} puts the cursor there (window-relative cells),
    {up n} {down n} {left n} {right n} move it (n defaults to 1; pushed past the edge of DED's view it stops
    there and the view pans by the rest; the workstation's arrow keys do not pan, see below), {pan DIR n} pans without moving it, {menuat col,row} puts it on the menu (screen
    cells, unit 0), {pick NAME} puts it on the menu item showing NAME (then press {SELECT} to pick it), and {SNAP} {SELECT} {MARK} {PLACE} {EXTRACT}
    {MACRO} {ZOOM} {RETURN} {ESC} are the buttons; {MENU} is DED's menu key (0xb1: "NAME{MENU}" goes to the menu
    called NAME). The console's own menu keys: {NEXTAREA} {PREVAREA} step the cursor between menu areas,
    {MENUTOGGLE} shows or hides the menu, {AREASTEP} steps from the current area.
    {screen cols,rows} shows that many cells of DED's window instead of the Logician's 143 x 100 ({screen 0,0}).
    {GRID} and {VIDEO} turn the grid and reverse video on and off; {OUTPUT} is OUTPUT CONTROL and {ABORT} the soft
    abort, SHIFT OUTPUT CONTROL. The keyboard's other codes go in as escapes: the arrows from north clockwise are
    \\xd7 \\xd8 \\xdc \\xf0 \\xdf \\xde \\xda \\xd6, and with PAN/CTRL \\xed \\xec \\xfe \\xfb \\xfc \\xfd \\xeb \\xee."""
    import re
    out = []
    for part in re.split(r'(\{[^}]*\})', text):
        if part.startswith('{') and part.endswith('}'):
            words = part[1:-1].replace(',', ' ').split()
            if not words:
                continue
            w = words[0]
            if w.upper() in BUTTONS:
                out.append(BUTTONS[w.upper()])
            elif w.upper() in CONSOLE_KEYS:
                out.append(('console', CONSOLE_KEYS[w.upper()]))
            elif w.lower() == 'at' and len(words) == 3:
                out.append(('at', int(words[1]), int(words[2])))
            elif w.lower() == 'menuat' and len(words) == 3:
                out.append(('menuat', int(words[1]), int(words[2])))
            elif w.lower() == 'screen' and len(words) == 3:
                out.append(('screen', int(words[1]), int(words[2])))
            elif w.lower() == 'pan' and len(words) >= 2:
                out.append(('pan', words[1].lower(), int(words[2]) if len(words) > 2 else 10))
            elif w.lower() == 'pick' and len(words) >= 2:
                out.append(('pick', part[1:-1].split(None, 1)[1].strip()))
            elif w.lower() in MOVES:
                n = int(words[1]) if len(words) > 1 else 1
                dx, dy = MOVES[w.lower()]
                out.append(('by', dx * n, dy * n))
            else:
                raise SystemExit(f'unknown key command {part}')
        else:
            out += list(part.encode('latin-1', 'backslashreplace').decode('unicode_escape').encode('latin-1'))
    return out


def parse_args(text):
    """'1 (T,N)' -> (['1'], 'T,N', ''): the names before the brackets, the options in brackets (job context + 0x44,
    CMD_GET_OPTION_PTR), and the output file after TO (port 6), as in 'FIG TO 1.FSM' or '1 TO X (T)'.
    The first name is the command's file (port 4); the third goes to port 5 ('SIFT - - SIF_CONFIG': Maestro's
    CMD_UTILITY 0440 puts a command's third input in the context's port 5, where SIFT looks for its configuration
    file). '-' leaves a port at its default."""
    text = text or ''
    opts = ''
    if '(' in text:
        text, opts = text.split('(', 1)
        opts = opts.split(')', 1)[0].strip()
    words = text.split()
    out = ''
    for i, w in enumerate(words):
        if w.upper() == 'TO':
            out = words[i + 1] if i + 1 < len(words) else ''
            words = words[:i]
            break
    return words, opts, out


def port_names(words):
    """The names of parse_args -> (port 4 name, port 5 name).
    Maestro's command parser (CMDPRS 0aec) gives each plain name the next input number and each name after TO the
    next output number; CMD_UTILITY 0440 puts inputs 2 and 3 in ports 4 and 5 (input 1, port 0, is CINPUT's) and
    outputs 4 and 5 in ports 6 and 7. So the first name goes to port 4 and the second to port 5: TIN_DEMO DLS.OUT
    TIN_MCF reads DLS.OUT from port 4 and its control file from port 5. A '-' is a path prefix to the parser
    (class 0x10, as '+'; CHA -PLA_DEF); Daisy's documented "SIFT - - SIF_CONFIG" and "SOM - - SOM_MCF" put the name
    in port 5, where SIFT (SIFENV 0103) and SOM read their configuration, and that form is taken as it is."""
    if len(words) == 3 and words[0] == '-' and words[1] == '-':
        return '', words[2]

    def at(i):
        return words[i] if len(words) > i and words[i] != '-' else ''
    if len(words) > 2:
        print(f'note: names after the second ({words[2:]}) are not passed on')
    return at(0), at(1)


def on_disk(disk, program):
    """The path of a program in /SYSTEM/COMMANDS0 of the floppy, or floppies, that --disk names."""
    names = [d for d in os.listdir(RELEASE) if d == disk or d.endswith('__' + disk)]
    if not names:
        raise SystemExit(f'--disk {disk}: no folder of that name in {os.path.normpath(RELEASE)}')
    for name in names:
        path = os.path.join(RELEASE, name, 'SYSTEM', 'COMMANDS0', program)
        if os.path.isfile(path):
            return path
    raise SystemExit(f'{program} is not in /SYSTEM/COMMANDS0 of {", ".join(names)}')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--steps', type=int, default=None,
                    help='instruction budget (default 5,000,000; for the batch programs DANCE, DRINK and SPARC, 4,000,000,000)')
    ap.add_argument('--root', default=os.path.join(HERE, 'root'))
    ap.add_argument('--dir', default='/USER/DAISY',
                    help="the job's folder, the Logician's current directory (default /USER/DAISY), e.g. /USER/DTA_DEMO")
    ap.add_argument('--quiet', action='store_true')
    ap.add_argument('--png', help='when the run stops, save the screen (console and menu rows over DED\'s window), <name>_window.png and '
                                  '<name>_cells.png (all 256 x 256 cells); '
                                  'with --interactive, also each time DED waits for keys')
    ap.add_argument('--keys', default='', help=r'keys to type, with Python escapes: "LINE 1\r" (\r = RETURN)')
    ap.add_argument('--key-file', help='a file of keys to type (bytes as they are)')
    ap.add_argument('-i', '--interactive', action='store_true',
                    help='when the queued keys run out, read a line from the terminal (RETURN is added; '
                         r'escapes such as \x93 work; an empty line sends just RETURN; ".quit" stops)')
    ap.add_argument('--fix', action='append', default=[],
                    help='apply a fix for a DED bug to the loaded image (see patches.py), e.g. --fix endglyph')
    ap.add_argument('--program', default='DED', choices=['DED', 'CED', 'DANCE', 'DRINK', 'SPARC', 'SIFT', 'SOM', 'DLS', 'FIG', 'FSMC', 'MINI',
                             'PALVLA', 'DTA', 'TIN_DEMO', 'TCAL_DEMO', 'DTV', 'DMLC', 'DMLI', 'SED', 'SING'],
                    help='the Daisy program to run: DED (schematic editor), CED (component editor), DANCE, DRINK, '
                         'SPARC, SIFT, SOM, DLS (the simulator; type its commands with -i or --keys), or the '
                         'state-machine tools FIG, FSMC and MINI, PALVLA (PAL assembler), DTA (testability), and '
                         "Daisy's example programs TIN_DEMO and TCAL_DEMO, DTV (the timing verifier; used like DLS), "
                         'DMLC and DMLI (compiler and interpreter of the DML language), SED and SING')
    ap.add_argument('--disk', help="take the program from another floppy: the disk's folder in Disk_Images/extracted, or the last "
                                   'part of its name, e.g. daisy_verif for the simulators of 1983')
    ap.add_argument('--args', default='',
                    help='the command line after the program name, as typed at the Logician: names, TO and an '
                         'output name, and options in brackets, e.g. "1 (T,N)" for DANCE 1 (T,N), "(SIF.MCF -ON O)" '
                         'for SPARC (SIF.MCF -ON O), "- - SIF_CONFIG" for SIFT - - SIF_CONFIG ("-" skips a name)')
    a = ap.parse_args()
    try:                        # a program's console text can hold bytes the terminal's code page cannot show
        sys.stdout.reconfigure(errors='backslashreplace')
    except AttributeError:
        pass
    if a.steps is None:
        a.steps = 5_000_000 if a.program in ('DED', 'CED') else 4_000_000_000

    mem = Memory()
    img = Image(mem, Maestro.NATIVE, a.program, a.disk and on_disk(a.disk, a.program))
    if a.program == 'SOM' and not a.disk and 'somparent' not in a.fix:
        a.fix.append('somparent')                   # SOM 4.05's name search reads outside its table (patches.py)
    if a.fix:
        import patches
        print(f'patched {a.program}:', ', '.join(patches.apply(mem, img, a.fix)))
    cpu = UCPU(mem)
    os_ = Maestro(cpu, a.root, native_services=img.services, image=img)
    os_.trace = not a.quiet
    os_.job_dir = a.dir
    words, os_.options, os_.output_name = parse_args(a.args)
    os_.context_name, os_.port5_name = port_names(words)
    img.start(cpu)                                   # the program's REGINT registers (DED: ENTRY, STACK, DATA)

    os_.keys = unescape(a.keys)
    if a.key_file:
        os_.keys += list(open(a.key_file, 'rb').read())
    budget = [a.steps]
    if a.interactive:
        def from_terminal():
            prompt = ' | '.join(f'[{k}] {v}' for k, v in os_.pending_output().items())
            if a.png:
                import render
                render.render_screen(os_, a.png)
            try:
                line = input(f'{prompt}> ' if prompt else 'keys> ')
            except EOFError:
                return None
            if line.strip() == '.quit':
                return None
            budget[0] = cpu.count + a.steps          # a fresh instruction budget for each line typed
            # RETURN is added unless the line ends with a {button} or {cursor move}
            return unescape(line) + ([] if line.rstrip().endswith('}') else [0x0d])
        os_.key_source = from_terminal

    t = time.time()
    try:
        while cpu.count < budget[0]:
            cpu.run(min(SLICE, budget[0] - cpu.count))
        print(f'stopped after {cpu.count} instructions')
    except Exit as e:
        print(f'exit: {e}')
    except WaitingForKeys as e:
        print(f'stopped: {e}; pending output {os_.pending_output()}')
    except CPUError as e:
        print(f'stopped: {e}')
        c = os_.cpu
        print('  at', c.state(), f'({img.name(c.s[CS])})')
    print(f'{cpu.count} instructions, {os_.calls} OS calls, {time.time() - t:.1f} s')
    if a.png:
        import render
        stem = os.path.splitext(a.png)[0]
        print('screen:', a.png, render.render_screen(os_, a.png))
        print('DED window:', stem + '_window.png', render.render_window(os_, stem + '_window.png'))
        print('all cells:', stem + '_cells.png', render.render(os_, stem + '_cells.png', scale=1))


if __name__ == '__main__':
    main()
