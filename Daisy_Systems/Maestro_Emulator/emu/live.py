"""live.py: run DED live in a window, with the keyboard and the mouse (or CED, or DLS: --program).

    python live.py [--root DIR] [--scale N] [--keys K] [--fix NAME] [--no-softkeys] [--lowercase] [--log FILE]
                   [--full-screen]
    python live.py --program DLS --dir /USER/DLS_DEMO/MICRO       (after SOM; MANUAL.md 13.7)

DED runs on a background thread. When it reads the keyboard, its read blocks until you press a key; between
reads it runs at full speed. The window shows the screen as render.py draws it (DED's window above, the console's
prompt rows and the menu below), redrawn whenever the cell memory, the palette or the fonts change, with blinking
cells blinking. The key map is in the panel on the right (KEYS below):
  - DED's action keys send the codes DED acts on (../OS_CALLS.md, "Keys, buttons and the cursor").
  - F11 is full screen. The display memory holds DED's whole window, 256 x 237 cells, and the Logician shows 143 x 100
    of them; full screen shows as many as the monitor has room for, at the same size (maestro.fit_screen). Ctrl+H hides
    the console's rows there, for more of the drawing. DLS's and the text windows keep their size.
  - F1-F12, with and without Shift, are the soft keys (soft key 11 is Ctrl+F11): their raw codes, which DED_SOFT.SFK's macros expand.
    DED's own path to its soft keys is not known (DESOFT is reached through its function processor), so the soft
    key file is installed at start-up as the console's key macros (--no-softkeys to skip it).
  - The arrows send the Logician's own codes: they move the cursor a cell, and with Ctrl (PAN/CTRL) pan 4 cells, as
    Maestro does. Shift (FAST) repeats them 8 times. On the numeric keypad, with Num Lock off, 7 9 1 3 are the
    diagonal arrows. At the window's edge the cursor goes into the menu, or stops; it does not pan.
  - Tab and Shift+Tab step through the menu's areas; Ctrl+T shows or hides the menu.
  - Ctrl+B is video/GRID, the grid on and off; Ctrl+Shift+B reverses the video, as CTRL with that key did.
  - The mouse is the puck: moving it moves the cursor, in DED's window or on the menu. Left button: SELECT (the
    yellow button, which also picks menu items); right: MARK; middle or Shift+left: PLACE.
  - Ctrl+Break (or Ctrl+C) is the soft abort, SHIFT OUTPUT CONTROL.
Letters are sent in capitals, as DED's names need them (--lowercase sends them as typed).
"""
import argparse
import os
import struct
import sys
import threading
import time
import traceback

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from ucpu import UCPU, Memory, CPUError, CS, SS, DS, ES, SP  # noqa: E402
from maestro import Maestro, Exit, WaitingForKeys  # noqa: E402
from image import Image as DedImage  # noqa: E402
import render  # noqa: E402
import run  # noqa: E402

PILImage = render._pil()
from PIL import ImageTk  # noqa: E402  (render._pil has made the user site-packages importable)
import tkinter as tk  # noqa: E402

# ---- the key map ---------------------------------------------------------------------------------------------------
MARK, PLACE, SELECT, EXTRACT = 0x96, 0x97, 0x95, 0x94
CTRL_KEYS = {               # Ctrl+letter -> DED code
    'm': (MARK, 'MARK'), 'p': (PLACE, 'PLACE'), 's': (SELECT, 'SELECT'), 'e': (EXTRACT, 'EXTRACT / COPY'),
    'd': (0x1b, 'DEFINE'), 'r': (0x9c, 'CONFIRM / RESTORE'), 'x': (0xb2, 'CANCEL'), 'i': (0xd3, 'IDENTIFY / ERASE'),
    'a': (0xb3, 'MACRO'), 'z': (0xd9, 'ZOOM'), 'n': (0x93, 'SNAP (menus)'), 'k': (0xb1, 'MENU (DED\'s menu key)'),
    'y': (0x9a, 'DITTO'), 'l': (0x91, 'REDRAW'),
}
PLAIN_KEYS = {              # keysym -> DED code
    'Return': (0x0d, 'EXECUTE'), 'KP_Enter': (0x0d, 'EXECUTE'), 'BackSpace': (0x08, 'backspace'),
    'Escape': (0x1b, 'DEFINE'), 'Home': (0x9b, 'PARENT'), 'End': (0xd2, 'CHANGE'),
    'Prior': (0x9d, 'PREVIOUS'), 'Next': (0x9f, 'NEXT'),
}
# soft keys (DED_SOFT.SFK's header): $sfk1$-$sfk13$ and their shifted forms
SOFT = [0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xb9, 0xba, 0xbb, 0xbc, 0x99, 0xbd, 0xbe, 0xbf]
SOFT_SHIFT = [None, 0xa5, 0xa6, 0xa7, 0xa8, 0xa9, 0xaa, 0xab, 0xac, 0x89, 0xad, 0xae, 0xaf]
# the arrows' raw codes: alone, and with PAN/CTRL (maestro.py, "the keys' functions")
ARROWS = {'Up': (0xd7, 0xed), 'Right': (0xdc, 0xfe), 'Down': (0xdf, 0xfc), 'Left': (0xda, 0xeb)}
# the diagonals, on the numeric keypad with Num Lock off. Windows gives those keys the names of the keys beside the
# letters, and tells them apart only by the extended-key bit; X11 has names of its own.
DIAGONALS = {'Home': (0xd6, 0xee), 'Prior': (0xd8, 0xec), 'End': (0xde, 0xfd), 'Next': (0xf0, 0xfb)}
EXTENDED_KEY = 0x40000
FAST = 8                    # FAST only makes the arrows repeat faster; here it repeats them so many times
GRID, VIDEO = 0x92, 0xef
CONSOLE = {'Tab': (0xa9, 'next menu area'), 'ISO_Left_Tab': (0xa8, 'previous menu area')}
MOUSE = {1: (SELECT, 'SELECT (yellow; picks menu items)'), 3: (MARK, 'MARK'), 2: (PLACE, 'PLACE')}


DLS_HELP = """DLS (logic simulator)
Type a command, RETURN.
Space after a command name
completes it (VI -> VIEW >>).

  GET FMT        display format
  VI 0 100       VIEW: time window
  RUN 10000      simulate to time
  ST 0           START of display
  W              WAVE: waveforms
                 (Ctrl+P goes back)
  QUIT           end (asks to save)

Its menu lists the others:
INITIALIZE CHANGE DRAW DISPLAY
SET BREAK FORMAT LIST TRIGGER
ACQUIRE PUT SAVE PROBE HISTORY ...

Keys
  RETURN     enter the line
  BackSpace  delete
  Ctrl+X     CANCEL
  Ctrl+S     SELECT
  Tab        next menu area
  Ctrl+Break soft abort

Run SOM first (MANUAL.md 13.6);
the job's folder is --dir."""


def key_help(program='DED'):
    if program in ('DLS', 'DTV'):
        return DLS_HELP
    lines = [f'{program} action keys']
    lines += [f'  {k:<10} {v[1]}' for k, v in PLAIN_KEYS.items() if k != 'KP_Enter']
    lines += [f'  Ctrl+{k.upper():<5} {v[1]}' for k, v in CTRL_KEYS.items()]
    lines += ['', 'Soft keys', '  F1-F12, Shift+F2-F12', '  (11 is Ctrl+F11)', '', 'Cursor',
              '  arrows     1 cell', f'  Shift+arr  {FAST} cells (FAST)', '  Ctrl+arr   pan 4 (PAN/CTRL)',
              '  keypad     7 9 1 3 diagonal', '             (Num Lock off)',
              '', 'Screen', '  F11        full screen', '  Ctrl+H     its console on/off', '  Ctrl+B     grid on/off', '  Ctrl+Shift+B  reverse video',
              '', 'Menu (console)', '  Tab        next area', '  Shift+Tab  previous area', '  Ctrl+T     menu on/off',
              '', 'Mouse = puck', '  move       cursor', '  left       SELECT', '  right      MARK',
              '  middle     PLACE', '  Shift+left PLACE', '', 'Ctrl+Break  soft abort', '  (or Ctrl+C)']
    return '\n'.join(lines)


# ---- input from the window to DED ------------------------------------------------------------------------------------
class Input:
    """Keys and cursor moves from the window. DED's keyboard read (maestro key_source) takes everything queued, or
    blocks until something comes. Consecutive cursor positions collapse into the last one."""

    def __init__(self):
        self.cv = threading.Condition()
        self.items = []
        self.closed = False
        self.waiting = False

    def put(self, item):
        with self.cv:
            moving = isinstance(item, tuple) and item[0] in ('at', 'menuat')
            if moving and self.items and isinstance(self.items[-1], tuple) and self.items[-1][0] in ('at', 'menuat'):
                self.items[-1] = item
            else:
                self.items.append(item)
            self.cv.notify()

    def get_all(self):
        with self.cv:
            self.waiting = True
            while not self.items and not self.closed:
                self.cv.wait()
            self.waiting = False
            if self.closed:
                return None
            out, self.items = self.items, []
            return out

    def close(self):
        with self.cv:
            self.closed = True
            self.cv.notify()


# ---- a faster screen: render.py's layout, drawn from cached cell tiles -------------------------------------------------
class Screen:
    def __init__(self, os_):
        self.os = os_
        self.tiles = {}
        self.sig = None
        self.layout = None

    def _signature(self):
        o = self.os
        m = o.mem.flat
        parts = [bytes(m[o.page0 * 16:o.page0 * 16 + 0x10000]), bytes(m[o.page1 * 16:o.page1 * 16 + 0x10000]),
                 bytes(m[o.unit_table * 16:o.unit_table * 16 + 0x5a]),
                 bytes(getattr(o, 'palette', [0] * 32)), bytes([getattr(o, 'menu_rows', 0) & 0xff])]
        return b''.join(parts)

    def _fonts_key(self):
        planes = getattr(self.os, 'font_planes', None)
        return (bytes(getattr(self.os, 'palette', [0] * 32)),
                hash(b''.join(bytes(p) for p in planes)) if planes else 0)

    def changed(self):
        s = self._signature()
        if s != self.sig:
            self.sig = s
            return True
        return False

    def _tile(self, v, text, off, ctx):
        key = (v, text, off)
        t = self.tiles.get(key)
        if t is not None:
            return t
        planes, palette, rom, cache = ctx
        g = v & 0x7ff if v & 0x400 else v & 0x3ff
        if text and v & 0x400:
            g &= ~1                             # as in render.draw

        def bm(gl):
            if gl not in cache:
                cache[gl] = render.glyph_pixels(planes, gl, rom)
            return cache[gl]
        k8 = ((v >> 13) & 1) << 3 | ((v >> 15) & 1) << 4
        w, h = render.cell_size(text)
        if v & 0x4000 and off:
            rows = [[0] * 8] * h
        elif text:
            rows = bm(g) + bm(g + 1)[:7]
        else:
            b = bm(g)
            rows = [b[6 - r] if v & 0x1000 else b[r] for r in range(render.CELL_H)]
        data = []
        for r in range(h):
            src = rows[r]
            for x in range(w):
                p = src[6 - x] if (v & 0x0800 and not text) else src[x]
                data.append(render.cell_colour(palette, p, k8, g))
        img = PILImage.new('RGB', (w, h))
        img.putdata(data)
        self.tiles[key] = img
        return img

    def _update(self, part, img, x0, y0, cols, rows, text, off, ctx, words):
        """Draw only the cells whose word (or blink phase) changed since this part was last drawn into img."""
        w, h = render.cell_size(text)
        prev = self.parts.get(part) or [(None, False)] * rows
        phase = self.parts.get('off') != off
        cur, blinks = [], False
        for cy in range(rows):
            line = words((y0 + cy) & 0xff, x0 & 0xff, cols)
            old, blink = prev[cy]
            if line != old or (blink and phase):
                blink = False
                for cx, v in enumerate(line):
                    if v & 0x4000:
                        blink = True
                    if old is None or old[cx] != v or (v & 0x4000 and phase):
                        img.paste(self._tile(v, text, off, ctx), (cx * w, (rows - 1 - cy) * h))
            blinks |= blink
            cur.append((line, blink))
        self.parts[part] = cur
        return blinks

    def frame(self, blink_off=False):
        """The screen as render.render_screen lays it out; returns (image, any cell blinks)."""
        o = self.os
        fk = self._fonts_key()
        if getattr(self, '_fk', None) != fk:
            self.tiles = {}
            self._fk = fk
            self.parts = {}
        ctx = (getattr(o, 'font_planes', [bytes(b'\xff' * 0x2000)] * 3),
               [render.rgb332(v) for v in getattr(o, 'palette', [0] * 32)], render.rom_bytes(o), {})
        flat = o.mem.flat
        p0, p1 = o.page0 * 16, o.page1 * 16

        def words(row, col, n):                 # n cells of a row, which wraps
            a = (p0 if row < 0x80 else p1) + ((row << 9) & 0xffff)
            line = struct.unpack('<256H', bytes(flat[a:a + 512]))
            return (line + line)[col:col + n]
        # one screen height: the menu's rows cover the bottom of DED's window (render.screen_layout)
        x1, y1, c1, r1, t1, zoom, h1, low_rows, low_top = render.screen_layout(o)
        cw, ch = render.cell_size(t1)
        cols_px = max(c1 * cw * zoom, 110 * render.TEXT_W)
        # The view and the low rows are kept between frames; when the layout changes they start again blank.
        layout_key = (x1, y1, c1, r1, t1, zoom, low_rows)
        if getattr(self, '_layout_key', None) != layout_key or not hasattr(self, 'parts'):
            self._layout_key = layout_key
            self.parts = {}
            self.view_img = PILImage.new('RGB', (c1 * cw, r1 * ch))
            self.low_img = PILImage.new('RGB', (110 * render.TEXT_W, low_rows * 15))
        blinks = self._update('view', self.view_img, x1, y1, c1, r1, t1, blink_off, ctx, words)
        blinks |= self._update('low', self.low_img, 0, 0, 110, low_rows, True, blink_off, ctx, words)
        self.parts['off'] = blink_off
        img = PILImage.new('RGB', (cols_px, h1 + getattr(o, 'CONSOLE_ROWS', 9) * 15))
        view = render.reversed_video(o, self.view_img)
        if zoom != 1:
            view = view.resize((view.width * zoom, view.height * zoom), PILImage.NEAREST)
        img.paste(view, (0, 0))
        img.paste((0, 0, 0), (0, low_top, *img.size))
        img.paste(self.low_img, (0, low_top))
        self.layout = dict(x1=x1, y1=y1, c1=c1, r1=r1, cw=cw * zoom, ch=ch * zoom, h1=h1,
                           low_rows=low_rows, low_top=low_top)
        return img, blinks

    def cell_at(self, px, py):
        """A screen pixel (unscaled) -> ('at', col, row) in DED's window, ('menuat', col, row) on unit 0, or None."""
        L = self.layout
        if not L:
            return None
        if py < L['low_top']:
            cx, cy = px // L['cw'], py // L['ch']
            if cx >= L['c1'] or cy >= L['r1']:
                return None
            o = self.os
            wr = o.window_record(1, 0)
            wx, wy = o.mem.rw(wr[0], wr[1]), o.mem.rw(wr[0], wr[1] + 2)
            col = (L['x1'] + cx - wx) & 0xff
            row = (L['y1'] + (L['r1'] - 1 - cy) - wy) & 0xff
            return ('at', col, row)
        r = L['low_rows'] - 1 - (py - L['low_top']) // 15
        if r < 0:
            return None
        return ('menuat', px // render.TEXT_W, r)


# ---- the window ----------------------------------------------------------------------------------------------------
def use_real_pixels():
    """Ask Windows not to stretch the window on a monitor with display scaling, which would blur it."""
    if sys.platform == 'win32':
        import ctypes
        try:
            ctypes.windll.shcore.SetProcessDpiAwareness(2)
        except (AttributeError, OSError):       # before Windows 8.1, or already set
            pass


def monitor_of(window):
    """(x, y, width, height) of the monitor that holds most of a Tk window, on Windows; None elsewhere."""
    if sys.platform != 'win32':
        return None
    import ctypes
    from ctypes import wintypes

    class Info(ctypes.Structure):
        _fields_ = [('size', wintypes.DWORD), ('monitor', wintypes.RECT), ('work', wintypes.RECT),
                    ('flags', wintypes.DWORD)]
    user32 = ctypes.WinDLL('user32')
    user32.MonitorFromWindow.restype = wintypes.HMONITOR
    user32.MonitorFromWindow.argtypes = [wintypes.HWND, wintypes.DWORD]
    user32.GetMonitorInfoW.argtypes = [wintypes.HMONITOR, ctypes.POINTER(Info)]
    info = Info(size=ctypes.sizeof(Info))
    if not user32.GetMonitorInfoW(user32.MonitorFromWindow(window.winfo_id(), 2), ctypes.byref(info)):
        return None
    m = info.monitor
    return m.left, m.top, m.right - m.left, m.bottom - m.top


class Live:
    full = False                                # full screen (F11)
    frameless = None                            # Windows: where the window was before full screen
    no_console = False                          # in full screen, the console's rows are hidden (Ctrl+H)
    cells_asked = None                          # the visible size last asked for (maestro.fit_screen)

    def __init__(self, a):
        self.a = a
        self.inp = Input()
        self.state = 'starting'
        self.last_error = ''
        self.log_file = open(a.log, 'w', encoding='utf-8') if a.log else None
        mem = Memory()
        img = DedImage(mem, Maestro.NATIVE, a.program)
        if a.fix:
            import patches
            patches.apply(mem, img, a.fix)
        cpu = UCPU(mem)
        self.cpu = cpu
        self.os = os_ = Maestro(cpu, a.root, log=self.log, native_services=img.services, image=img)
        os_.trace = a.trace
        os_.job_dir = a.dir                     # the job's folder (run.py --dir)
        os_.context_name = os_.port5_name = os_.options = os_.output_name = ''
        img.start(cpu)                          # the program's REGINT registers
        # DED's soft keys (CED's own soft-key file is not among the release files)
        if a.program == 'DED' and not a.no_softkeys and not os_.install_softkeys('/PROJECT DED_SOFT.SFK'):
            self.log('          no /PROJECT DED_SOFT.SFK: soft keys off')
        os_.keys = run.unescape(a.keys) if a.keys else []
        os_.key_source = self.inp.get_all
        self.screen = Screen(os_)
        self.blink_phase = False
        self.last_blink = time.time()
        self.blinks = False
        self.photo = None
        self.last_move = None

        self.root = tk.Tk()
        self.root.title({'CED': 'CED (Daisy component editor) - live',
                         'DLS': f'DLS (Daisy logic simulator) - {a.dir} - live',
                         'DTV': f'DTV (Daisy timing verifier) - {a.dir} - live'}.get(a.program, 'DED (Daisy Logician) - live'))
        self.root.configure(bg='black')
        self.root.rowconfigure(0, weight=1)
        self.root.columnconfigure(0, weight=1)
        self.canvas = tk.Label(self.root, bg='black', bd=0, cursor='crosshair')
        self.canvas.grid(row=0, column=0, sticky='nw')
        self.help = tk.Label(self.root, text=key_help(a.program), justify='left', anchor='nw', font=('Consolas', 9),
                             bg='#202020', fg='#c0c0c0', padx=8, pady=8)
        self.help.grid(row=0, column=1, sticky='ns')
        self.side = self.help                   # what full screen leaves out
        self.status = tk.Label(self.root, text='', anchor='w', font=('Consolas', 9), bg='#202020', fg='#e0e0e0')
        self.status.grid(row=1, column=0, columnspan=2, sticky='ew')
        self.root.bind('<KeyPress>', self.on_key)
        self.canvas.bind('<Motion>', self.on_motion)
        for b in (1, 2, 3):
            self.canvas.bind(f'<ButtonPress-{b}>', self.on_button)
        self.root.bind('<Configure>', self.on_resize)
        self.root.protocol('WM_DELETE_WINDOW', self.close)
        self.thread = threading.Thread(target=self.emulate, daemon=True)

    def log(self, msg):
        if self.log_file:
            self.log_file.write(msg + '\n')
        if '*** DED error' in msg:
            self.last_error = msg.strip().lstrip('* ')

    # -- the emulator thread
    def emulate(self):
        self.state = 'running'
        try:
            while True:
                self.cpu.run(run.SLICE)
        except Exit as e:
            self.state = f'{self.a.program} exited: {e}'
        except WaitingForKeys:
            self.state = 'stopped'
        except CPUError as e:
            self.state = f'stopped: {e}'
        except Exception as e:                  # noqa: BLE001 - shown in the window
            self.state = f'emulator error: {type(e).__name__}: {e}'
            traceback.print_exc()

    # -- input
    def send(self, *items):
        for it in items:
            self.inp.put(it)

    def on_key(self, e):
        ks, st = e.keysym, e.state
        shift, ctrl = bool(st & 0x1), bool(st & 0x4)
        if ctrl and ks in ('Cancel', 'Pause', 'Break', 'c', 'C'):
            self.os.break_requested = True
            return 'break'
        if ctrl and ks.lower() == 't':
            self.send(('console', 0xb0))
            return 'break'
        if ctrl and ks.lower() == 'b':
            self.send(VIDEO if shift else GRID)
            return 'break'
        if ks == 'F11' and not shift and not ctrl:
            self.set_full(not self.full)
            return 'break'
        if ctrl and ks.lower() == 'h':
            self.no_console = self.full and not self.no_console
            self.fit()
            return 'break'
        if ctrl and ks.lower() in CTRL_KEYS:
            self.send(CTRL_KEYS[ks.lower()][0])
            return 'break'
        arrow = ARROWS.get(ks.replace('KP_', ''))
        if ks.startswith('KP_') or (sys.platform == 'win32' and not st & EXTENDED_KEY):
            arrow = arrow or DIAGONALS.get(ks.replace('KP_', ''))
        if arrow:
            self.send(*[arrow[ctrl]] * (FAST if shift else 1))
            return 'break'
        if ks in CONSOLE or (ks == 'Tab' and shift):
            code = 0xa8 if shift or ks == 'ISO_Left_Tab' else 0xa9
            self.send(('console', code))
            return 'break'
        if ks.startswith('F') and ks[1:].isdigit():
            n = int(ks[1:])
            if 1 <= n <= 13:
                code = SOFT_SHIFT[n - 1] if shift else SOFT[n - 1]
                if code is not None:
                    self.send(code)
            return 'break'
        if ks in PLAIN_KEYS:
            self.send(PLAIN_KEYS[ks][0])
            return 'break'
        ch = e.char
        if ch and len(ch) == 1 and 32 <= ord(ch) < 127 and not ctrl:
            if not self.a.lowercase:
                ch = ch.upper()
            self.send(ord(ch))
            return 'break'
        return None

    def _scaled(self, e):
        s = self.a.scale
        return e.x // s, e.y // s

    def on_motion(self, e):
        where = self.screen.cell_at(*self._scaled(e))
        if where and where != self.last_move:
            self.last_move = where
            self.send(where)

    def on_button(self, e):
        where = self.screen.cell_at(*self._scaled(e))
        if where:
            self.last_move = where
            self.send(where)
        code = MOUSE[e.num][0]
        if e.num == 1 and e.state & 0x1:
            code = PLACE
        self.send(code)

    # -- full screen: more of DED's window, at the same size, not a stretched picture
    def set_full(self, on):
        self.full = on
        self.no_console = False
        # Tk's own full screen always takes Windows' main monitor, so there the window loses its frame and is laid
        # over the monitor it is on.
        place = monitor_of(self.root) if on else self.frameless
        if place is None:
            self.root.attributes('-fullscreen', on)
            self.arrange()
        else:
            if on:
                self.frameless = f'+{self.root.winfo_x()}+{self.root.winfo_y()}'
                place = '{2}x{3}+{0}+{1}'.format(*place)
            self.root.overrideredirect(on)
            self.arrange()
            if not on:
                self.root.geometry('')              # its natural size again
                self.frameless = None
            self.root.geometry(place)
            self.root.lift()
            self.root.focus_force()
        self.root.after_idle(self.fit)

    def arrange(self):
        """In full screen the picture is centred and the key list beside it left out."""
        self.canvas.grid_configure(sticky='' if self.full else 'nw')
        if self.full:
            self.side.grid_remove()
        else:
            self.side.grid()

    def on_resize(self, e):
        if self.full and e.widget is self.root:
            self.fit()

    def fit(self):
        """Ask for as many cells as the monitor has room for above the console's rows and the status line."""
        cells = (0, 0)
        if self.full:
            width = self.root.winfo_width() // self.a.scale
            height = (self.root.winfo_height() - self.status.winfo_reqheight()) // self.a.scale
            if not self.no_console:
                height -= self.os.CONSOLE_ROWS * 15
            cells = (max(width // render.CELL_W, 1), max(height // render.CELL_H, 1))
        if (cells, self.no_console) != self.cells_asked:
            self.cells_asked = (cells, self.no_console)
            self.photo = None                       # draw again
            self.send(('screen', *cells))

    # -- the display
    def refresh(self):
        if getattr(self, 'closing', False):
            return
        try:
            self._refresh()
        except tk.TclError:                     # the window went away between the timer and the redraw
            return
        self._after = self.root.after(40, self.refresh)

    def _refresh(self):
        now = time.time()
        blink_tick = self.blinks and now - self.last_blink >= render.BLINK_MS / 1000
        if blink_tick:
            self.blink_phase = not self.blink_phase
            self.last_blink = now
        if self.screen.changed() or blink_tick or self.photo is None:
            img, self.blinks = self.screen.frame(blink_off=self.blink_phase and self.blinks)
            if self.no_console:
                img = img.crop((0, 0, img.width, img.height - self.os.CONSOLE_ROWS * 15))
            if self.a.scale != 1:
                img = img.resize((img.width * self.a.scale, img.height * self.a.scale), PILImage.NEAREST)
            self.photo = ImageTk.PhotoImage(img)
            self.canvas.configure(image=self.photo)
        waiting = 'waiting for keys' if self.inp.waiting else self.state
        owner = getattr(self.os, 'cursor_owner', None)
        where = {0: 'menu / console', 1: f"{self.a.program}'s window"}.get(owner[0], '-') if owner else '-'
        self.status.configure(text=f' {waiting}   cursor: {where}   {self.last_error}' + (
            f'   F11: window   Ctrl+H: {"show" if self.no_console else "hide"} the console' if self.full else ''))

    def close(self):
        self.closing = True
        if getattr(self, '_after', None):
            self.root.after_cancel(self._after)
        self.inp.close()
        if self.log_file:
            self.log_file.close()
            self.log_file = None
        self.root.destroy()

    def start(self):
        self.thread.start()
        self.root.after(100, self.refresh)
        self.root.mainloop()


def main():
    ap = argparse.ArgumentParser(description='Run DED live in a window.')
    ap.add_argument('--root', default=os.path.join(HERE, 'root'), help='the folder standing in for the Daisy disk')
    ap.add_argument('--scale', type=int, default=1, help='enlarge the screen N times')
    ap.add_argument('--keys', default='', help='keys to type first, as run.py --keys (e.g. "\\r" for a new page)')
    ap.add_argument('--fix', action='append', default=[], help='apply a DED fix from patches.py (e.g. endglyph)')
    ap.add_argument('--no-softkeys', action='store_true', help='do not install /PROJECT DED_SOFT.SFK')
    ap.add_argument('--program', default='DED', choices=['DED', 'CED', 'DLS', 'DTV'],
                    help='the Daisy program to run: DED (schematic editor), CED (component editor), DLS (simulator) or '
                         'DTV (timing verifier)')
    ap.add_argument('--dir', default='/USER/DAISY',
                    help="the job's folder (default /USER/DAISY); DLS and DTV need the design's, e.g. /USER/DLS_DEMO/MICRO")
    ap.add_argument('--lowercase', action='store_true', help='send letters as typed instead of in capitals')
    ap.add_argument('--log', help='write the emulator log to this file')
    ap.add_argument('--trace', action='store_true', help='log every OS call (with --log)')
    ap.add_argument('--full-screen', action='store_true', help='start in full screen (F11)')
    a = ap.parse_args()
    use_real_pixels()
    live = Live(a)
    if a.full_screen:
        live.root.after(300, live.set_full, True)
    live.start()


if __name__ == '__main__':
    main()
