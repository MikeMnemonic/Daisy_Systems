"""dnix_live.py: run DNIX's shell or DED 5.01 live in a window, with the keyboard and the mouse.

    python dnix_live.py                                              DED on sheet 1 of Daisy's FSMC demo
    python dnix_live.py sh                                           the DNIX shell, which starts the others
    python dnix_live.py [--root DIR] [--dir /FOLDER] [--env NAME=VALUE] [--scale N] [--keys KEYS] [--lowercase] [PROGRAM ARGS]

--root is the folder that stands for DNIX's '/'. Without it, it is the folder `root` beside this file; if that is missing, it is made, with a
copy of the demo and of Daisy's profile. SAVE writes there, never on the release disks.

The program runs on a thread of its own. The window is redrawn when the program has used up its keys and waits for the next. The keys go to
DNIX's own keyboard routines (screen.py). Each program has its own key map, which changes as the shell starts and ends programs; the panel
lists it. DED's is the Maestro window's, as far as 5.01 has the same keys.
  - DNIX starts with the arrows going to the program, which DED only beeps at. Key 8E gives them to the cursor. It is sent when DED or CED
    starts and, if needed, when it ends; Ctrl+W sends it again, for either way.
  - The mouse is the puck, on a tablet as large as the screen.
"""
import argparse
import glob
import os
import shutil
import sys
import threading
import tkinter as tk

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import run  # noqa: E402  (first: Maestro's folder has a run.py too)
from dnix import DISKS  # noqa: E402
import render  # noqa: E402
import live  # noqa: E402  (Maestro_Emulator/emu: the key map, the queue of keys and the drawing of cells)
from screen import key, puck  # noqa: E402
from PIL import ImageTk  # noqa: E402

DEMO = '/USER/FSMC_DEMO/PLA_DEF'
ARROWS_KEY = 0x8e
CTRL_KEYS = {**live.CTRL_KEYS, 'n': (0x93, 'MENU'), 'k': (0xb1, 'SWITCH'), 'b': (0x92, 'GRID'), 'w': (ARROWS_KEY, 'arrows: cursor/DED')}
PLAIN_KEYS = {**live.PLAIN_KEYS, 'Insert': (0xb0, 'INSERT / REPLACE')}

MOUSE_HELP = ['', 'Mouse = puck', '  move       cursor', '  left       SELECT', '  right      MARK', '  middle     PLACE',
              '  Shift+left PLACE']
# the shell and the commands that read lines: the kernel's line editor
SHELL_KEYS = {'Return': 0x0d, 'KP_Enter': 0x0d, 'BackSpace': 0x7f, 'Up': 0x9a}
SHELL_CTRL = {'d': 0x04}
SHELL_HELP = """DNIX shell

  INV         list a folder
  INV -L      with details
  cd /BIN     go to a folder
  TYPE F      show a file
  COPY A TO B
  RENAME A TO B
  ERASE F
  MKDIR D
  GREP, MATCH, COMPARE, DUMP
  TEC F       text editor
  DED 1       schematic editor
  HELP        Daisy's help
  INV /BIN    every command
  logout      end the shell

  A | B       pipe
  > F  >> F  < F
  * and ?     in file names

Keys
  Up          the last line
  Backspace
  Ctrl+V      paste
  Ctrl+D      end of input;
              ends the shell"""
# TEC's: the same codes as in 4.05
TEC_KEYS = {**SHELL_KEYS, 'Up': 0xd7, 'Down': 0xdf, 'Left': 0xda, 'Right': 0xdc, 'Escape': 0x97, 'F1': 0x97, 'Insert': 0xb0, 'Delete': 0x9a,
            'Prior': 0x9d, 'Next': 0x9f, 'Home': 0x9b, 'Tab': 0x89}
TEC_SHIFT = {'Up': 0xc7, 'Down': 0xcf, 'Left': 0xca, 'Right': 0xcc}
TEC_CTRL = {'m': 0x96, 'x': 0xd3, 'v': 0x9c, 'u': 0xb2, 'o': 0xb3, 'l': 0x91, 'f': 0x93, 'b': 0x83}
TEC_HELP = """TEC text editor

  Esc or F1   command line:
    SAVE      save
    EXIT      save and leave
    QUIT      leave
    JUMP 20   go to line 20
    SUB /A/B/ replace A by B
    READ F    insert file F
  then Enter

Cursor
  arrows      one cell
  Shift+arr   to the edge
  PgUp PgDn   previous, next word
  Home, arrow jump a page
  Tab         next tab stop

Editing
  Insert      insert / replace
  Backspace   delete leftwards
  Delete      delete here
  Enter       new line (insert)
  Ctrl+O      open a blank line

Lines
  Ctrl+X      cut the line
  Ctrl+V      paste the cut
  Ctrl+M, move, Ctrl+X
              cut several lines
  Ctrl+U      cancel
  Ctrl+F Ctrl+B  find again
  Ctrl+L      redraw"""
DRAWING = 'DED', 'CED'


def key_help(program):
    if program == 'TEC':
        return TEC_HELP
    if program not in DRAWING:
        return '\n'.join([SHELL_HELP, *MOUSE_HELP])
    lines = [f'{program} 5.01 on DNIX', '', 'Type a command; a space', 'or RETURN ends its name.', '']
    lines += [f'  {k:<10} {v[1]}' for k, v in PLAIN_KEYS.items() if k != 'KP_Enter']
    lines += [f'  Ctrl+{k.upper():<5} {v[1]}' for k, v in CTRL_KEYS.items()]
    lines += ['', 'Cursor', '  arrows     1 cell', f'  Shift+arr  {live.FAST} cells', '  keypad     7 9 1 3 diagonal', '             (Num Lock off)',
              *MOUSE_HELP]
    return '\n'.join(lines)


def make_root(root):
    """A root folder with Daisy's FSMC demo and DED 5.01's profile, from the release disks."""
    def disk(*p):
        return glob.glob(os.path.join(DISKS, *p))[0]
    shutil.copytree(disk('*DAISY1__UNK15_*', 'USER', 'DEMO', 'FSMC_DEMO'), os.path.join(root, 'USER', 'FSMC_DEMO'))
    os.makedirs(os.path.join(root, 'USER', 'ME'))
    shutil.copy(disk('*', 'PROJECT', 'CSD', 'PROFILE.DED'), os.path.join(root, 'USER', 'ME', 'PROFILE'))


class Picture(live.Screen):
    """The window of unit 1, drawn cell by cell; only the changed cells are drawn again."""

    def __init__(self, screen):
        super().__init__(screen.card)
        self.parts, self.img = {}, None

    def frame(self):
        card = self.os
        x0, y0, cols, rows, text = render.unit_window(card, 1)
        key = x0, y0, cols, rows, text, self._fonts_key()
        if key != self.layout:
            self.layout, self.tiles, self.parts = key, {}, {}
            w, h = render.cell_size(text)
            self.img = live.PILImage.new('RGB', (cols * w, rows * h))
        ctx = card.font_planes, [render.rgb332(v) for v in card.palette], render.rom_bytes(card), {}

        def words(row, col, n):
            return [card.mem.rw(*card.cell(row, col + i)) for i in range(n)]
        self._update('view', self.img, x0, y0, cols, rows, text, False, ctx, words)
        return self.img.copy()


class Live:
    def __init__(self, a):
        self.a, self.inp, self.picture = a, live.Input(), None
        self.state, self.image, self.photo, self.closing = 'starting', None, None, False
        self.program = os.path.basename(a.program)        # the one that reads the keys now
        self.mapped = None                                # the one that the arrows were last set for
        self.queue = [key(k) for k in a.keys]
        self.root = tk.Tk()
        self.root.title(f'{" ".join([a.program, *a.args])} - {a.dir} - DNIX 5.01')
        self.root.configure(bg='black')
        self.canvas = tk.Label(self.root, bg='black', bd=0, cursor='crosshair', anchor='nw')
        self.canvas.grid(row=0, column=0, sticky='nw')
        self.help = tk.Label(self.root, text=key_help(self.program), justify='left', anchor='nw', font=('Consolas', 9), bg='#202020',
                             fg='#c0c0c0', width=32, padx=8, pady=8)
        self.help.grid(row=0, column=1, sticky='ns')
        self.status = tk.Label(self.root, anchor='w', font=('Consolas', 9), bg='#202020', fg='#e0e0e0')
        self.status.grid(row=1, column=0, columnspan=2, sticky='ew')
        self.root.bind('<KeyPress>', self.on_key)
        self.canvas.bind('<Motion>', self.on_motion)
        for b in live.MOUSE:
            self.canvas.bind(f'<ButtonPress-{b}>', self.on_button)
        self.root.protocol('WM_DELETE_WINDOW', self.close)
        self.thread = threading.Thread(target=self.emulate, daemon=True)

    # -- the emulator's thread
    def emulate(self):
        a = self.a
        try:
            code, d = run.run(a.root, a.program, a.args, a.dir, a.env, screen=True, keys=self.next_record, out=self.out)
            self.draw(d.screen)
            self.state = f'{a.program} has ended, with code {code}'
        except Exception as e:                            # noqa: BLE001 - shown in the window
            self.state = f'stopped: {e}'
            print(self.state, file=sys.stderr)

    def out(self, b):
        if sys.stdout:
            sys.stdout.write(b.decode('latin-1').replace('\r', '\n'))

    def draw(self, screen):
        if self.picture is None:
            self.picture = Picture(screen)
        self.image = self.picture.frame()

    def next_record(self, screen):
        """The next key or movement for DNIX; waits for one, with the screen drawn. None when the window is closed."""
        self.program = screen.d.name
        if self.program != self.mapped:
            self.mapped = self.program
            if screen.arrows != (self.program in DRAWING):
                return key(ARROWS_KEY)
        if not self.queue:
            if not self.inp.items:
                self.draw(screen)
            self.state = 'waiting for a key'
            items = self.inp.get_all()
            if items is None:
                return None
            self.state = 'working'
            self.queue = [puck(*i[1:]) if isinstance(i, tuple) else key(i) for i in items]
        return self.queue.pop(0)

    # -- keys and mouse
    def on_key(self, e):
        if self.program not in DRAWING:
            return self.on_text_key(e)
        ks, shift, ctrl = e.keysym, bool(e.state & 1), bool(e.state & 4)
        name = ks.replace('KP_', '')
        arrow = live.ARROWS.get(name)
        if ks.startswith('KP_') or (sys.platform == 'win32' and not e.state & live.EXTENDED_KEY):
            arrow = arrow or live.DIAGONALS.get(name)
        if ctrl and ks.lower() in CTRL_KEYS:
            keys = [CTRL_KEYS[ks.lower()][0]]
        elif arrow:
            keys = [arrow[0]] * (live.FAST if shift else 1)
        elif ks in PLAIN_KEYS:
            keys = [PLAIN_KEYS[ks][0]]
        elif len(e.char) == 1 and 32 <= ord(e.char) < 127 and not ctrl:
            keys = [ord(e.char if self.a.lowercase else e.char.upper())]
        else:
            return None
        for k in keys:
            self.inp.put(k)
        return 'break'

    def on_text_key(self, e):
        """The shell, TEC and the commands."""
        tec = self.program == 'TEC'
        ks, shift, ctrl = e.keysym, bool(e.state & 1), bool(e.state & 4)
        if ctrl and ks.lower() == 'v' and not tec:
            try:
                text = self.root.clipboard_get()
            except tk.TclError:                               # nothing there, or no text
                return 'break'
            keys = text.replace('\r\n', '\r').replace('\n', '\r').encode('latin-1', 'ignore')
            keys = [k for k in keys if 32 <= k < 127 or k == 0x0d]
        elif ctrl:
            keys = [(TEC_CTRL if tec else SHELL_CTRL).get(ks.lower())]
        elif tec and shift and ks in TEC_SHIFT:
            keys = [TEC_SHIFT[ks]]
        elif ks in (TEC_KEYS if tec else SHELL_KEYS):
            keys = [(TEC_KEYS if tec else SHELL_KEYS)[ks]]
        else:
            keys = [ord(e.char)] if len(e.char) == 1 and 32 <= ord(e.char) < 127 else [None]
        for k in keys:
            if k is None:
                return None
            self.inp.put(k)
        return 'break'

    def on_motion(self, e):
        s = self.a.scale
        if self.image and 0 <= e.x // s < self.image.width and 0 <= e.y // s < self.image.height:
            self.inp.put(('at', e.x // s, self.image.height - 1 - e.y // s))

    def on_button(self, e):
        self.on_motion(e)
        self.inp.put(live.PLACE if e.num == 1 and e.state & 1 else live.MOUSE[e.num][0])

    # -- the window
    def refresh(self):
        if self.closing:
            return
        image = self.image
        if image is not None and image is not self.photo_of:
            self.photo_of, s = image, self.a.scale
            if s != 1:
                image = image.resize((image.width * s, image.height * s), live.PILImage.NEAREST)
            self.photo = ImageTk.PhotoImage(image)
            self.canvas.configure(image=self.photo)
        self.status.configure(text=' ' + self.state)
        text = key_help(self.program)
        if text != self.help['text']:
            self.help.configure(text=text)
        self.timer = self.root.after(40, self.refresh)

    photo_of = None

    def close(self):
        self.closing = True
        self.root.after_cancel(self.timer)
        self.inp.close()
        self.root.destroy()

    def start(self):
        self.thread.start()
        self.refresh()
        self.root.mainloop()


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--root')
    p.add_argument('--dir', help=f'default {DEMO}, or /USER/ME for the shell')
    p.add_argument('--env', action='append', metavar='NAME=VALUE', help='default PROFILE=/USER/ME, and HOME=/USER/ME for the shell')
    p.add_argument('--scale', type=int, default=1, help='enlarge the screen N times')
    p.add_argument('--keys', default='', type=run.unescape, help='keys to type first, as in run.py')
    p.add_argument('--lowercase', action='store_true', help='for DED: send letters as typed instead of in capitals')
    p.add_argument('program', nargs='?', default='DED')
    p.add_argument('args', nargs=argparse.REMAINDER)
    a = p.parse_args()
    if a.program == 'DED' and not a.args:
        a.args = ['1']
    shell = os.path.basename(a.program) == 'sh'
    a.dir = a.dir or ('/USER/ME' if shell else DEMO)
    a.env = a.env or ['PROFILE=/USER/ME'] + ['HOME=/USER/ME'] * shell
    if not a.root:
        a.root = os.path.join(HERE, 'root')
        if not os.path.exists(a.root):
            make_root(a.root)
    live.use_real_pixels()
    Live(a).start()


if __name__ == '__main__':
    main()
