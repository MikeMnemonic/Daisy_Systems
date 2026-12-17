"""manual_scenarios.py: the screenshots of manual/MANUAL.md, scenario by scenario (run by manual_shots.py).

Crops are in screen pixels (one cell = 7 x 7 in DED's window at zoom 1; the console's rows are 15 high). DED's
window occupies the top 700 pixel rows of a screen without the menu; the console rows follow.
"""
import os

DRAW = (100, 230, 600, 600)        # the area around the tutorial's wire, (20,20)-(80,60)
CONSOLE = (0, 700, 1001, 835)      # the console's prompt rows, menu down
WIRE = r'\r{at 20,20}WIRE\r20,60{MARK}80,60{MARK}\r'


def shot(s, out, name, crop=None, scale=1, note=''):
    size = s.shot(os.path.join(out, name + '.png'), crop, scale)
    errs = s.errors()
    print(f'{name}.png {size} {note}  console: {s.console()[-1:] if s.console() else ""}  '
          f'{"last error: " + errs[-1] if errs else ""}')


def basics(S, out, drawings):
    s = S()
    shot(s, out, '01_first_prompt')
    s.keys(r'\r')
    shot(s, out, '02_new_page')
    s.keys(r'{SNAP}')
    shot(s, out, '03_main_menu')
    s.keys(r'WIRE\r')
    shot(s, out, '04_wire_menu')
    s.close()


def wire(S, out, drawings):
    s = S()
    s.keys(r'\r{at 20,20}WIRE\r20,60{MARK}80,60{MARK}')
    shot(s, out, '05_wire_marking', DRAW, 2)
    s.keys(r'\r')
    shot(s, out, '06_wire_done', DRAW, 2)
    s.keys(r'{at 50,60}NAME\r{SELECT}CLK{DEFINE}{at 30,62}{PLACE}\r')
    shot(s, out, '07_named', DRAW, 2)
    s.keys(r'{at 50,60}{SELECT}{at 50,80}{PLACE}\r')
    shot(s, out, '08_moved', (100, 90, 600, 600), 2)
    s.keys(r'{CANCEL}')
    shot(s, out, '09_undone', (100, 90, 600, 600), 2)
    s.close()


def segment(S, out, drawings):
    s = S()
    s.keys(WIRE + r'WIRE\r{at 50,60}G{MACRO}{at 50,80}{PLACE}\r')
    shot(s, out, '10_segment_drag', (100, 90, 600, 600), 2)
    s.close()


def parts(S, out, drawings):
    s = S()
    s.keys(r'\r{at 30,70}COMPONENT\r/SDNAND2{EXTRACT}\r{at 60,70}COMPONENT\r/SDINV{EXTRACT}\r')
    s.keys(r'{at 30,30}COMPONENT\r/R2NAND{EXTRACT}\r{at 70,30}COMPONENT\r/RDFLOP{EXTRACT}\r')
    shot(s, out, '11_parts', (170, 170, 590, 530), 2)
    s.close()


def block(S, out, drawings):
    s = S()
    s.keys(r'\r{at 40,40}BLOCK\r{PLACE}{at 80,100}{MARK}\r')
    s.keys(r'{at 10,90}BUNDLE\r10,70{MARK}40,70{MARK}O{MACRO}\r')
    s.keys(r'{at 10,50}WIRE\r40,50{MARK}T{MACRO}\r')
    s.keys(r'{at 80,70}BUNDLE\r110,70{MARK}\r')
    s.keys(r'{at 50,90}NAME\r{SELECT}ALU{DEFINE}\r')
    shot(s, out, '12_block', (40, 0, 820, 440))
    s.close()


def sheet(S, out, drawings):
    s = S(pages={'1.DRAW': os.path.join(drawings, 'AMY_Top_Sheet', '1.DWG.1')})
    s.keys(r'\r')
    shot(s, out, '13_amy_sheet')
    s.keys(r'4{ZOOM}')
    shot(s, out, '14_zoomed_out', (0, 420, 420, 835))
    s.keys(r'1{ZOOM}{pan right 70}')
    shot(s, out, '15_panned')
    s.close()


def grid(S, out, drawings):
    s = S(pages={'1.DRAW': os.path.join(drawings, 'AMY_Top_Sheet', '1.DWG.1')})
    s.keys(r'\r{GRID}')
    shot(s, out, '35_grid', (130, 300, 630, 600))
    s.close()


def full_screen(S, out, drawings):
    s = S(pages={'1.DRAW': os.path.join(drawings, 'AMY_Top_Sheet', '1.DWG.1')})
    s.keys(r'\r{screen 256,183}')
    shot(s, out, '36_full_screen')
    s.close()


def inform(S, out, drawings):
    s = S()
    s.keys(WIRE + r'INFORM\r{at 50,60}{SELECT}')
    shot(s, out, '16_inform')
    s.close()


def validate(S, out, drawings):
    s = S()
    s.keys(WIRE + r'VALIDATE \r')
    shot(s, out, '17_validate', CONSOLE)
    s.close()


def pages(S, out, drawings):
    s = S()
    s.keys(r'\r{at 20,20}WIRE\r20,60{MARK}\rCHANGE 2\r')
    shot(s, out, '18_leave_prompt', CONSOLE)
    s.keys(r'Y\r')
    shot(s, out, '19_page_two', CONSOLE)
    s.keys(r'{at 40,40}WIRE\r90,40{MARK}\rSAVE \r')
    shot(s, out, '20_saved', CONSOLE)
    s.close()


def softkey(S, out, drawings):
    s = S()
    s.keys('\\r\\xb6')
    shot(s, out, '21_soft_key', CONSOLE)
    s.close()


# ---- CED, the component editor (section 13.1) ----
# A cell is 7 x 7 pixels; cell row r is at pixel row (99 - r) * 7 of the screen, column c at c * 7.
CED_BOX = r'{at 20,20}BOX\r{PLACE}{at 60,50}{MARK}\r'
CED_PART = r'{at 30,20}AREA\r/SDNAND2{EXTRACT}{at 30,20}{PLACE}\r'
CED_DRAW = (70, 270, 490, 600)        # around the box (20,20)-(60,50)
CED_PART_AREA = (160, 380, 500, 600)  # around SDNAND2 at (30,20) and the PIN form


def ced_basics(S, out, drawings):
    s = S(program='CED')
    s.keys(r'\r{SNAP}')
    shot(s, out, '22_ced_menu')
    s.keys(r'{MENUTOGGLE}')
    s.keys(CED_BOX)
    s.keys(r'{at 20,35}LINE\r{PLACE}{at 10,35}{MARK}\r')
    s.keys(r'{at 26,45}NOTE\rCOUNTER{DEFINE}\r')
    shot(s, out, '23_ced_drawing', CED_DRAW, 2)
    s.keys(r'SAVE \r')
    shot(s, out, '24_ced_saved', CONSOLE)
    s.close()


def ced_pin(S, out, drawings):
    s = S(program='CED')
    s.keys(r'\r' + CED_PART)
    shot(s, out, '25_ced_library_part', CED_PART_AREA, 2)
    s.keys(r'{SNAP}PIN\r')
    shot(s, out, '26_ced_pin_menu')
    s.keys(r'{MENUTOGGLE}{at 31,20}{PLACE}')
    shot(s, out, '27_ced_pin_form', CED_PART_AREA, 2)
    s.keys(r'Y{DEFINE}3{DEFINE}{RESTORE}OUTPUT{DEFINE}')
    shot(s, out, '28_ced_pin_filled', CED_PART_AREA, 2)
    s.keys(r'\r{at 33,18}PARAMETER\r/LT{EXTRACT}3{DEFINE}{at 31,20}{ERASE}\r')
    shot(s, out, '29_ced_pin_parameter', CED_PART_AREA, 2)
    s.close()


def ced_aedit(S, out, drawings):
    s = S(program='CED')
    s.keys(r'\r' + CED_BOX + r'AEDIT\r{at 70,10}{PLACE}{at 90,30}{MARK}\r')
    shot(s, out, '30_ced_aedit')
    s.close()


def ded_help(S, out, drawings):
    s = S()
    s.keys(r'\rHELP\r')
    shot(s, out, '43_ded_help')
    s.keys(r'{CANCEL}{pick DED Commands}{SELECT}')
    s.keys(r'{pick BLOCK}{SELECT}')
    shot(s, out, '44_ded_help_block')
    s.close()


def route(S, out, drawings):
    s = S()
    s.keys(r'\rBLOCK\r10,20{PLACE}30,45{MARK}\rBLOCK\r70,40{PLACE}90,65{MARK}\rBLOCK\r40,25{PLACE}55,55{MARK}\r')
    s.keys(r'ROUTE\r30,35{PLACE}70,50{PLACE}{RESTORE}\r')
    shot(s, out, '45_route')
    s.close()


SCENARIOS = [basics, wire, segment, parts, block, sheet, grid, full_screen, inform, validate, pages, softkey, ced_basics, ced_pin, ced_aedit,
             ded_help, route]


def run_all(S, out, only, drawings):
    for sc in SCENARIOS:
        if only and sc.__name__ not in only:
            continue
        print(f'== {sc.__name__}')
        sc(S, out, drawings)
