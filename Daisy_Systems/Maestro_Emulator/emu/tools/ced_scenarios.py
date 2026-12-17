"""ced_scenarios.py: try each CED command as its on-line help (the help menus in /PROJECT CED_MENU) describes.

    python tools/ced_scenarios.py OUTDIR [NAME,NAME...]

Each scenario starts CED in a fresh copy of emu/root (manual_shots.Session), draws a box (20,20)-(60,50) and a line
(20,35)-(10,35), then sends its steps; after each step it saves OUTDIR/<name>_<step>.png and prints the console's
last lines and any errors. Keys as for run.py --keys: CONFIRM is {RESTORE}, IDENTIFY is {ERASE}, D(MACRO) is D{MACRO}.
PIN, local parameters and AREA moves need an area with pin glyphs: NAND fetches the library component SDNAND2
(pins at (31,20), the output, and (30,25), (32,25)).
"""
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
EMU = os.path.dirname(HERE)
OUT = sys.argv[1]
ONLY = set(sys.argv[2].split(',')) if len(sys.argv) > 2 else None
os.makedirs(OUT, exist_ok=True)
sys.path.insert(0, EMU)
sys.path.insert(0, HERE)
from manual_shots import Session  # noqa: E402

BASE = [r'\r', r'{at 20,20}BOX\r{PLACE}{at 60,50}{MARK}\r', r'{at 20,35}LINE\r{PLACE}{at 10,35}{MARK}\r']

NAND = r'{at 30,20}AREA\r/SDNAND2{EXTRACT}{at 30,20}{PLACE}\r'   # a library component: an area with pin glyphs
SCEN = {
    'box_edit': [r'{at 20,30}BOX\r{SELECT}{at 70,60}{MARK}\r'],
    'box_copy': [r'{at 20,30}BOX\r{EXTRACT}{at 70,10}{PLACE}\r'],
    'line_bends': [r'{at 30,10}LINE\r{PLACE}{at 50,10}{MARK}{at 50,5}{MARK}{at 70,5}{MARK}\r'],
    'line_move': [r'{at 15,35}LINE\r{ERASE}{at 15,60}{PLACE}\r'],
    'pin': [NAND, r'PIN\r{at 30,25}{PLACE}', r'A{DEFINE}', r'1{DEFINE}', r'WIRE{DEFINE}', r'INPUT{DEFINE}',
            r'1{DEFINE}', r'\r'],
    'pin_mod': [NAND, r'PIN\r{at 30,25}{PLACE}A{DEFINE}1{DEFINE}\r', r'PIN\r{at 30,25}{SELECT}', r'B{DEFINE}', r'\r',
                r'PIN\r{at 30,25}{SELECT}'],
    'pin_copy': [NAND, r'PIN\r{at 30,25}{PLACE}A{DEFINE}1{DEFINE}\r', r'PIN\r{at 30,25}{SELECT}B{DEFINE}2{DEFINE}{at 32,25}{PLACE}\r',
                 r'PIN\r{at 32,25}{SELECT}'],
    'pin_reassoc': [NAND, r'PIN\r{at 30,25}{PLACE}A{DEFINE}\r', r'PIN\r{at 30,25}{SELECT}{at 32,25}{PLACE}\r',
                    r'PIN\r{at 32,25}{SELECT}'],
    'pin_delete': [NAND, r'PIN\r{at 31,20}{PLACE}Y{DEFINE}\r', r'PIN\r{at 31,20}{SELECT}D{MACRO}\r'],
    'note': [r'{at 30,40}NOTE\rAND{DEFINE}\r', r'{at 30,40}NOTE\r{SELECT}{at 25,30}{PLACE}\r',
             r'{at 45,25}NOTE\rVERT{DEFINE}{at 45,27}{MARK}\r'],
    'note_del': [r'{at 30,40}NOTE\rAND{DEFINE}\r', r'{at 30,40}NOTE\r{SELECT}D{MACRO}', r'U{MACRO}\r'],
    'origin': [r'{at 10,35}ORIGIN\r{PLACE}\r'],
    'parameter': [r'{at 40,55}PARAMETER\r/DT{EXTRACT}', r'5{DEFINE}', r'\r'],
    'param_local': [NAND, r'PIN\r{at 31,20}{PLACE}Y{DEFINE}3{DEFINE}\r', r'{at 33,18}PARAMETER\r/LT{EXTRACT}3{DEFINE}',
                    r'{at 31,20}{ERASE}\r'],
    'param_edit': [r'{at 40,55}PARAMETER\r/DT{EXTRACT}5{DEFINE}\r', r'PARAMETER\r{at 40,55}{SELECT}7{DEFINE}\r',
                   r'PARAMETER\r{at 40,55}{SELECT}D{MACRO}\r'],
    'area_lib': [r'{at 70,20}AREA\r/SDNAND2{EXTRACT}', r'{at 80,20}{PLACE}\r'],
    'area_move': [NAND, r'AREA\r{at 31,22}{SELECT}{at 40,10}{PLACE}\r'],
    'area_delete': [NAND, r'AREA\r{at 31,22}{SELECT}D{MACRO}\r'],
    'bind': [r'BIND\r{at 20,30}{SELECT}{RESTORE}{at 15,35}{SELECT}{RESTORE}\r', r'{at 20,30}AREA\r{SELECT}{at 30,10}{PLACE}\r'],
    'unbind': [r'BIND\r{at 20,30}{SELECT}{RESTORE}{at 15,35}{SELECT}{RESTORE}\r', r'UNBIND\r{at 20,30}{SELECT}\r'],
    'delete': [r'{at 15,35}DELETE\r{SELECT}\r', r'{CANCEL}'],
    'aedit': [r'AEDIT\r{at 70,10}{PLACE}{at 90,30}{MARK}\r', r'{at 75,15}X{SNAP}'],
    'aedit_font': [r'AEDIT\r\r', r'{SNAP}'],
    'plot': [r'PLOT\rQ{MACRO}\r'],
    'plot_raster': [r'PLOT\rQ{MACRO}R{MACRO}TEST{DEFINE}\r'],
    'startmac': [r'STARTMAC\rMYBOX{DEFINE}\r', r'{at 70,10}BOX\r{PLACE}{at 80,20}{MARK}\r', r'ENDMAC \r',
                 r'DIRMAC \r', r'MYBOX{MACRO}'],
    'quit': [r'QUIT\r', r'\r', r'Y\r'],
    'quit_nosave': [r'QUIT\r', r'\r', r'N\r'],
    'origin_del': [r'{at 10,35}ORIGIN\r{PLACE}\r', r'ORIGIN\rD{MACRO}\r'],
    'exit': [r'EXIT\r', r'\r'],
}

for name, steps in SCEN.items():
    if ONLY and name not in ONLY:
        continue
    t = time.time()
    s = Session(program='CED')
    for k in BASE:
        s.keys(k)
    n_err = len(s.errors())
    print(f'== {name}', flush=True)
    for i, k in enumerate(steps):
        s.keys(k)
        s.shot(os.path.join(OUT, f'{name}_{i}.png'))
        errs = s.errors()[n_err:]
        n_err = len(s.errors())
        con = s.console()[-2:]
        print(f'  {i} {k!r}  state={s.state}\n     console: {con}\n     errors: {errs}', flush=True)
        if not s.thread.is_alive():
            break
    files = sorted(f for f in os.listdir(os.path.join(s.root, 'USER', 'DAISY')) if f[0].isdigit() or f.endswith('RAST'))
    print(f'  files: {files}  ({time.time() - t:.0f} s)', flush=True)
    s.close()
