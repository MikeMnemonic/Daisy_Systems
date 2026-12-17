"""maestro_live.py: Maestro's command shell in a window.

    python maestro_live.py [--disk DIR] [--reset] [--no-login] [--floppy NAME] [--scale N] [--lowercase] [--log FILE]

CMD> is Daisy's own command interpreter (shell.py) on the sandbox disk (disk.py). The window is its terminal: type a
command and RETURN. When a program that draws starts (DED, CED, DLS, DTV, DTA, TEC), the window shows the Logician's screen, with
the keys and the mouse as in live.py, and goes back to the terminal when the program ends.

The window logs in as SYSTEM, the one user on Daisy's boot floppy; --no-login leaves that to you (USER: SYSTEM,
PASSWORD: SYSTEM). The floppy in the drive, /FLOPPY, is chosen in the panel on the right; all the archive's floppies are
also directories under /FLOPPIES.
"""
import argparse
import os
import queue
import sys
import threading
import time
import traceback

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import disk as disk_module  # noqa: E402
import live  # noqa: E402
import shell  # noqa: E402
from ucpu import CPUError  # noqa: E402
from maestro import WaitingForKeys  # noqa: E402

tk = live.tk
from tkinter import ttk  # noqa: E402

COLS, ROWS, KEEP = 110, 44, 5000

HELP = """Maestro II commands

Looking around
  CHA /USER/DLS_DEMO  go there
  CHA -8086           down one
  CHA ..MICRO         up, then down
  CHA ..              up one
  SHOWCONTEXT         where am I
  INV -               list it
  INV - (L)           with dates
  INV /FLOPPIES       all floppies
  TYPE SIF_CONFIG     show a file

Files: directory, SPACE, name
  COPY /A X TO /B Y
  COPY /FLOPPY TO / (DE,B)
  RENAME X TO Y
  ERASE X
  MKDIR /USER NEW
  COMPARE X Y    DUMP X

Programs
  DED 1     schematic editor
  CED       component editor
  DANCE 1   check a page
  DRINK 1   link the pages
  SIFT - - SIF_CONFIG
  SOM - - SOM_MCF
  DLS       simulator
  DTV       timing verifier
  TEC F     text editor, file F
  HELP      Daisy's help

  %SUBMIT F   run the commands in F

Keys
  Up          earlier command
  Ctrl+V      paste
  Ctrl+G      screen / terminal
  F11         full screen
  Ctrl+Break  break (or Ctrl+C)
  wheel       scroll back"""


# TEC's keys: its own table (INEDCF 07xx), which TEC.CFG could change. The names are TEC's.
TEC_KEYS = {
    'Up': 0xd7, 'Down': 0xdf, 'Left': 0xda, 'Right': 0xdc, 'Return': 0x0d, 'KP_Enter': 0x0d, 'BackSpace': 0x7f,
    'Escape': 0x97, 'F1': 0x97, 'Insert': 0xb0, 'Delete': 0x9a, 'Prior': 0x9d, 'Next': 0x9f, 'Home': 0x9b,
    'Tab': 0x89, 'ISO_Left_Tab': 0xf2}
TEC_SHIFT = {'Up': 0xc7, 'Down': 0xcf, 'Left': 0xca, 'Right': 0xcc, 'Tab': 0xf2}
TEC_CTRL = {
    'm': 0x96, 'x': 0xd3, 'v': 0x9c, 'r': 0x9c, 'u': 0xb2, 'o': 0xb3, 'l': 0x91, 'w': 0x9e, 'j': 0x8b, 'f': 0x93,
    'b': 0x83, 'e': 0x94, 's': 0x95, 'd': 0x1b, 'n': 0xd2, 'k': 0xb1}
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
  Ctrl+L      redraw
  Ctrl+W      wrap on/off
  Ctrl+G      the terminal
  F11         full screen"""


class WindowConsole(shell.Console):
    """The terminal, written by the emulator's thread and shown by the window's."""

    def __init__(self, source):
        super().__init__()
        self.source = source
        self.out_queue = queue.Queue()
        self.program = None

    def write(self, text):
        self.out_queue.put(text)

    def started(self, program):
        self.program = program

    def finished(self, program):
        self.program = None


class MaestroLive(live.Live):
    """live.py's keys, mouse and screen, for whichever program the shell is running."""

    def __init__(self, a):
        self.a = a
        self.inp = live.Input()
        self.log_file = open(a.log, 'w', encoding='utf-8') if a.log else None
        self.state, self.last_error = 'starting', ''
        self.disk = disk_module.Disk(a.disk)
        if a.reset:
            self.disk.reset()
        elif not self.disk.exists():
            self.disk.build()
        if a.floppy:
            self.disk.inserted = a.floppy.upper()
        self.con = WindowConsole(self.inp.get_all)
        self.shell = shell.Shell(self.disk, self.con, log=self.log, trace=a.trace)
        if not a.no_login:
            self.con.keys = list(b'SYSTEM\rSYSTEM\r')
        self.os, self.cpu = self.shell, self.shell.cpu
        self.shown = None                       # the program whose screen is shown, or None: the terminal
        self.screen = None
        self.blink_phase = self.blinks = False
        self.last_blink = time.time()
        self.photo = self.last_move = None

        self.root = tk.Tk()
        self.root.title('Maestro II (Daisy Logician) - sandbox')
        self.root.configure(bg='black')
        self.text = tk.Text(self.root, width=COLS, height=ROWS, bg='black', fg='#40e060', font=('Consolas', 11), bd=0,
                            padx=8, pady=8, wrap='char', insertwidth=0, highlightthickness=0, takefocus=0)
        self.text.grid(row=0, column=0, sticky='nsew')
        self.text.tag_configure('cursor', background='#40e060', foreground='black')
        self.canvas = tk.Label(self.root, bg='black', bd=0, cursor='crosshair')
        side = tk.Frame(self.root, bg='#202020')
        side.grid(row=0, column=1, sticky='ns')
        self.side = side                        # what full screen leaves out
        tk.Label(side, text='Floppy in the drive (/FLOPPY)', bg='#202020', fg='#e0e0e0',
                 font=('Consolas', 9)).pack(anchor='w', padx=8, pady=(8, 2))
        self.floppy = ttk.Combobox(side, values=list(self.disk.floppies), state='readonly', width=24)
        self.floppy.set(self.disk.inserted or '')
        self.floppy.pack(anchor='w', padx=8)
        self.floppy.bind('<<ComboboxSelected>>', self.on_floppy)
        self.help = tk.Label(side, text=HELP, justify='left', anchor='nw', font=('Consolas', 9), bg='#202020',
                             fg='#c0c0c0', padx=8, pady=8)
        self.help.pack(anchor='w')
        self.status = tk.Label(self.root, text='', anchor='w', font=('Consolas', 9), bg='#202020', fg='#e0e0e0')
        self.status.grid(row=1, column=0, columnspan=2, sticky='ew')
        self.root.rowconfigure(0, weight=1)
        self.root.columnconfigure(0, weight=1)
        self.text.bind('<Key>', self.on_key)
        self.root.bind('<KeyPress>', self.on_key)
        self.canvas.bind('<Motion>', self.on_motion)
        for b in (1, 2, 3):
            self.canvas.bind(f'<ButtonPress-{b}>', self.on_button)
        self.root.bind('<Configure>', self.on_resize)
        self.root.protocol('WM_DELETE_WINDOW', self.close)
        self.root.focus_set()
        self.thread = threading.Thread(target=self.emulate, daemon=True)

    # -- the emulator thread
    def emulate(self):
        self.state = 'running'
        try:
            self.shell.run()
        except WaitingForKeys:
            self.state = 'stopped'
        except CPUError as e:
            self.state = f'stopped: {e}'
            self.con.write(f'\r*** Maestro stopped: {e}\r')
        except Exception as e:                  # noqa: BLE001 - shown in the window
            self.state = f'emulator error: {type(e).__name__}: {e}'
            self.con.write(f'\r*** emulator error: {type(e).__name__}: {e}\r')
            traceback.print_exc()

    # -- input
    def on_floppy(self, e):
        self.disk.inserted = self.floppy.get()
        self.floppy.selection_clear()
        self.root.focus_set()

    def arrange(self):
        super().arrange()
        if self.shown is None:                  # the terminal keeps its panel, and the text fills the rest
            self.canvas.grid_forget()
            self.side.grid()

    def fit(self):
        if self.shown is not None:
            super().fit()

    def on_key(self, e):
        ks, ctrl = e.keysym, bool(e.state & 0x4)
        if ks == 'F11' and not e.state & 0x5:
            self.set_full(not self.full)
            return 'break'
        if ctrl and ks.lower() == 'z' and self.con.paused:
            self.send(shell.EOF_KEY)            # back to the submit file, whichever screen is shown
            return 'break'
        copying = self.shown is None and ks in 'cC' and self.text.tag_ranges('sel')
        if ctrl and ks in ('Cancel', 'Pause', 'Break', 'c', 'C') and not copying:
            held = self.con.paused
            if self.con.abort_submit():         # if it had handed over to the keyboard, nothing is running
                if not held:
                    (self.con.program or self.shell).break_requested = True
                return 'break'
        if ctrl and ks.lower() == 'g':
            self.show(None if self.shown else self.con.program)
            return 'break'
        if self.shown is not None and self.shown.program == 'TEC' and not (ctrl and ks in ('Cancel', 'Pause', 'Break', 'c', 'C')):
            return self.tec_key(e, ks, ctrl, bool(e.state & 0x1))
        if self.shown is not None:
            return super().on_key(e)
        if ctrl and ks in ('Cancel', 'Pause', 'Break', 'c', 'C'):
            if ks in 'cC' and self.text.tag_ranges('sel'):
                self.root.clipboard_clear()
                self.root.clipboard_append(self.text.get('sel.first', 'sel.last'))
            else:
                (self.con.program or self.shell).break_requested = True
        elif ctrl and ks.lower() == 'v':
            try:
                pasted = self.root.clipboard_get()
            except tk.TclError:
                pasted = ''
            self.send(*[ord(c) for c in pasted.replace('\r\n', '\r').replace('\n', '\r') if c == '\r' or ' ' <= c <= '~'])
        elif ks in ('Return', 'KP_Enter'):
            self.send(13)
        elif ks == 'BackSpace':
            self.send(8)
        elif ks == 'Up':
            self.send(shell.DITTO)
        elif ks in ('Prior', 'Next'):
            self.text.yview_scroll(-1 if ks == 'Prior' else 1, 'pages')
        elif ctrl and ks.lower() == 'z':
            self.send(shell.EOF_KEY)
        elif ctrl and ks.lower() == 'e':
            self.send(shell.END_OF_TEXT)
        elif e.char and len(e.char) == 1 and ' ' <= e.char <= '~' and not ctrl:
            self.send(ord(e.char if self.a.lowercase else e.char.upper()))
        return 'break'

    def tec_key(self, e, ks, ctrl, shift):
        code = TEC_CTRL.get(ks.lower()) if ctrl else (shift and TEC_SHIFT.get(ks)) or TEC_KEYS.get(ks)
        if code is None and not ctrl and len(e.char) == 1 and ' ' <= e.char <= '~':
            code = ord(e.char)                  # text keeps its case
        if code is not None:
            self.send(code)
        return 'break'

    def on_motion(self, e):
        if self.shown is not None and self.shown.program != 'TEC':      # TEC keeps its own cursor
            super().on_motion(e)

    def on_button(self, e):
        if self.shown is not None and self.shown.program != 'TEC':
            super().on_button(e)

    # -- the display
    def show(self, program):
        """Show a program's screen, or the terminal (None)."""
        if program is self.shown:
            return
        self.shown = program
        if program is None:
            self.canvas.grid_forget()
            self.text.grid(row=0, column=0, sticky='nsew')
            self.help.configure(text=HELP)
            self.os, self.cpu = self.shell, self.shell.cpu
        else:
            self.os, self.cpu = program, program.cpu
            self.a.program = program.program    # live.py's status line names it
            self.screen = live.Screen(program)
            self.photo = None
            self.text.grid_forget()
            self.canvas.grid(row=0, column=0, sticky='nw')
            self.cells_asked = None
            self.help.configure(text=TEC_HELP if program.program == 'TEC' else live.key_help(program.program) + '\n\nCtrl+G  the terminal')
        self.arrange()
        if self.full:
            self.root.after_idle(self.fit)
        else:
            self.root.geometry('')

    def put_text(self, text):
        t = self.text
        t.tag_remove('cursor', '1.0', 'end')
        if t.get('end-2c') == '\u00a0':
            t.delete('end-2c')
        for i, part in enumerate(text.replace('\r', '\n').split('\b')):
            if i:
                t.delete('end-2c')
            t.insert('end-1c', part)
        t.insert('end-1c', '\u00a0', 'cursor')  # the cursor: one cell, always last
        extra = int(t.index('end').split('.')[0]) - KEEP
        if extra > 0:
            t.delete('1.0', f'{extra}.0')
        t.see('end')

    def _refresh(self):
        got = []
        while True:
            try:
                got.append(self.con.out_queue.get_nowait())
            except queue.Empty:
                break
        if got:
            self.put_text(''.join(got))
        program = self.con.program
        if program is not self.last_program:    # started or ended: programs that draw get their screen
            self.last_program = program
            self.show(program if program is not None and program.program in shell.GRAPHIC else None)
        if self.shown is not None:
            super()._refresh()
            if self.con.paused:
                self.status.configure(text=' the submit file has stopped for you: Ctrl+Z goes on with it, Ctrl+Break drops it')
            self.keep_on_screen()
            return
        waiting = 'waiting for a command' if self.inp.waiting else self.state
        if program is not None:
            waiting = f'{program.program} ' + ('is waiting for input' if self.inp.waiting else 'is running')
        if self.con.paused:
            waiting = 'the submit file has stopped for you: Ctrl+Z goes on with it, Ctrl+Break drops it'
        self.status.configure(text=f' {waiting}   disk: {self.disk.folder}')

    last_program = None
    last_size = None
    fitted = None                               # the window size last checked against the display

    def keep_on_screen(self):
        """A window that grew past the edge of the display (DED's screen is taller than the terminal) is moved."""
        r = self.root
        if self.full:
            return
        size = r.winfo_reqwidth(), r.winfo_reqheight()
        settled, self.last_size = size == self.last_size, size
        if size == self.fitted or not settled:  # wait for the picture's new size after full screen
            return
        self.fitted = size
        r.update_idletasks()                    # a window that is just being moved is where it was sent
        x, y = r.winfo_x(), r.winfo_y()
        left, top, width, height = live.monitor_of(r) or (0, 0, r.winfo_screenwidth(), r.winfo_screenheight())
        over_x = r.winfo_rootx() + r.winfo_reqwidth() - left - width
        over_y = r.winfo_rooty() + r.winfo_reqheight() + 48 - top - height              # 48: the taskbar
        if over_x > 0 or over_y > 0:
            r.geometry(f'+{max(x - max(over_x, 0), left)}+{max(y - max(over_y, 0), top)}')


def main():
    ap = argparse.ArgumentParser(description="Maestro's command shell in a window.")
    ap.add_argument('--disk', help='the sandbox disk (default %%LOCALAPPDATA%%\\DaisyMaestro\\disk)')
    ap.add_argument('--reset', action='store_true', help='build the disk again first; changes on it are lost')
    ap.add_argument('--no-login', action='store_true', help='do not log in as SYSTEM')
    ap.add_argument('--floppy', help='the floppy in the drive (default OS_1)')
    ap.add_argument('--scale', type=int, default=1, help='enlarge the graphics screen N times')
    ap.add_argument('--lowercase', action='store_true', help='send letters as typed instead of in capitals')
    ap.add_argument('--log', help='write the emulator log to this file')
    ap.add_argument('--trace', action='store_true', help='log every OS call (with --log)')
    a = ap.parse_args()
    live.use_real_pixels()
    MaestroLive(a).start()


if __name__ == '__main__':
    main()
