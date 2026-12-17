"""render.py: turn the screen manager's cell memory into a picture.

Each cell is a word (../OS_CALLS.md, "SCRL: the character-cell screen"):
  bits 0-9    glyph number; its bitmap is 8 bytes (rows) per plane at glyph * 8 in each of the 3 font planes
  0x0800      mirror horizontally (x -> 6 - x), 0x1000 flip vertically (row 6 - r). On the screen these are the
              roles DED's wire display gives them (DISPLAY_WIRE 021d: a horizontal end piece gets 0x0800 for "left",
              a vertical one 0x1000 for "down"); the plot rasterizer's normal path has them the other way round.
  0x2000      pixel bit 3, 0x8000 pixel bit 4: the colour column k (pixel = group + 8k)
  0x4000      blink. No Maestro code toggles cells on a timer (the bit is only stored, set or cleared: SCR_TEXT_PROCESSOR
              03f0/0405, SCR_SCREEN 0d19), and it is not part of the pixel value the colour map sees, so the display
              hardware does the blinking. Here a picture with blinking cells is an animated PNG of two frames: the
              cells shown, then blanked to their background (pixel 0 of their colour column). Viewers without APNG
              support show the first frame. The rate is not traced; BLINK_MS is a guess.
The planes are active-low: plane p's bit clear = pixel bit p set, so a glyph pixel is 0-7 (the drawing group) and
the cell's colour bits add 8k. The colour map (message 0x73) gives each pixel value a 3-3-2 byte: red in bits 0-2,
green 3-5, blue 6-7 (../README.md, "The colour table"). Bit 7 of a bitmap byte is the leftmost pixel.

In graphics mode (status bit 0x04 clear, DED's unit) a cell row is 7 scan lines, rows 0-6 of the glyph
(SCR_DISP_UTILITIES 00bf; the flip maps r to 6 - r); text mode uses 15. Only graphics mode is drawn here.

Cells are 7 x 7 pixels: across all 1024 loaded glyphs, bitmap column 7 (bit 0) and row 7 are empty (7 ink pixels
out of ~12,000), the flip maps r to 6 - r, and DED's 143 visible columns x 7 = 1001 pixels fit a 1024-wide screen
(x 8 would be 1144). So the mirror maps x to 6 - x.

Text cells are 8 x 15. The fonts show it: in DLS's waveform font (VLA.FONT) the horizontal lines fill all eight
bitmap columns, so they join up only at 8 apart, while the system font's letters use columns 0-6 and leave the eighth
empty, which is the space between them. Worked out from the fonts, not read from the hardware.
"""
CELL_W, CELL_H = 7, 7
TEXT_W, TEXT_H = 8, 15
REVERSE = 0x01            # status bit: reverse video (request 0x07, SCR_SCREEN 0081; CTRL with video/GRID)
BLINK_MS = 500            # each blink phase (not traced)


def _pil():
    try:
        from PIL import Image
    except ImportError:                     # python -I hides the user site-packages
        import site
        import sys
        sys.path.append(site.getusersitepackages())
        from PIL import Image
    return Image


def rgb332(b):
    r, g, bl = b & 7, (b >> 3) & 7, (b >> 6) & 3
    return (r * 255 // 7, g * 255 // 7, bl * 255 // 3)


ROM_TEXT_INK = 3          # the system font's ink: pixel 3, the text group (an assumption; its colour is not traced)
ROM_TEXT_FALLBACK = (255, 255, 255)


def cell_colour(palette, p, k8, glyph):
    """The colour of pixel value p in a cell of colour column k8. The system font's ink (glyphs 0x400 and up) is
    drawn white when the colour map leaves it black: DLS's colour map sets 12 entries and not 3, so its console text
    would vanish, which it did not on the workstation (where the system font's colour comes from is not traced; DED's
    map has 3 = white)."""
    c = palette[(p | k8) & 31]
    if glyph >= 0x400 and p == ROM_TEXT_INK and c == (0, 0, 0):
        return ROM_TEXT_FALLBACK
    return c


def cell_size(text):
    return (TEXT_W, TEXT_H) if text else (CELL_W, CELL_H)


def glyph_pixels(planes, glyph, rom=None):
    """8 rows x 8 pixel values (0-7) of a glyph. Glyphs 0x400 and up are the system font's character generator
    (font 0, SCFONT 05d0): its bitmaps are Maestro's FONT_DS, 8 active-low bytes per glyph, passed as rom."""
    rows = []
    if glyph >= 0x400:
        base = (glyph - 0x400) * 8
        for r in range(8):
            b = rom[base + r] if rom and base + r < len(rom) else 0xff
            rows.append([ROM_TEXT_INK if not (b >> (7 - x)) & 1 else 0 for x in range(8)])
        return rows
    for r in range(8):
        bytes_ = [planes[p][(glyph * 8 + r) & 0x1fff] for p in range(3)]
        rows.append([sum((((~bytes_[p]) >> (7 - x)) & 1) << p for p in range(3)) for x in range(8)])
    return rows


def rom_bytes(os_):
    sel = os_.mseg(192)                     # Maestro's FONT_DS (TEXT_FONT module)
    return bytes(os_.mem.read(sel, 0, 0x7f0)) if sel is not None else None


def draw(os_, img, top, x0, y0, cols, rows, text=False, blink_off=False):
    """Draw cells [x0, x0 + cols) x [y0, y0 + rows) into img from pixel row top. A graphics row is 7 scan lines,
    rows 0-6 of the glyph; a text-mode row (status bit 0x04) is 15: glyph g's 8 rows over glyph g + 1's first 7,
    the two halves the system font stores for each character. With blink_off, cells with bit 0x4000 are drawn
    blank (the blink's dark phase). Returns whether any drawn cell blinks."""
    planes = getattr(os_, 'font_planes', [bytes(b'\xff' * 0x2000)] * 3)
    palette = [rgb332(v) for v in getattr(os_, 'palette', [0] * 32)]
    rom = rom_bytes(os_)
    px = img.load()
    cache = {}
    mem = os_.mem
    w, h = cell_size(text)
    blank = [[0] * 8] * 16
    blinks = False

    def bm(g):
        if g not in cache:
            cache[g] = glyph_pixels(planes, g, rom)
        return cache[g]
    for cy in range(rows):
        for cx in range(cols):
            v = mem.rw(*os_.cell((y0 + cy) & 0xff, (x0 + cx) & 0xff))     # cell memory wraps both ways
            g = v & 0x7ff if v & 0x400 else v & 0x3ff
            if text and v & 0x400:
                g &= ~1             # a text character is two glyphs, the even one first. HELP's blinking "Hit
                                    # EXECUTE" line has bit 0 set, which would otherwise show it half a character off
            k8 = ((v >> 13) & 1) << 3 | ((v >> 15) & 1) << 4
            if v & 0x4000:
                blinks = True
            if v & 0x4000 and blink_off:
                src_rows = blank
            elif text:
                src_rows = bm(g) + bm(g + 1)[:7]
            else:
                b = bm(g)
                src_rows = [b[6 - r] if v & 0x1000 else b[r] for r in range(CELL_H)]
            for r in range(h):
                src = src_rows[r]
                for x in range(w):
                    p = src[6 - x] if (v & 0x0800 and not text) else src[x]
                    # cell rows increase UP the screen: the highest row is at the top of the picture
                    px[cx * w + x, top + (rows - 1 - cy) * h + r] = cell_colour(palette, p, k8, g)
    return blinks


def save(frames, path, scale):
    """Save one frame as a PNG, or the two blink phases as an animated PNG; returns the image size."""
    Image = _pil()
    if scale != 1:
        frames = [f.resize((f.width * scale, f.height * scale), Image.NEAREST) for f in frames]
    if len(frames) > 1:
        frames[0].save(path, format='PNG', save_all=True, append_images=frames[1:], duration=BLINK_MS, loop=0)
    else:
        frames[0].save(path)
    return frames[0].size


def render(os_, path, x0=0, y0=0, cols=256, rows=256, scale=2, text=False):
    """Draw cells [x0, x0 + cols) x [y0, y0 + rows) to a PNG at path (animated when cells blink). Nothing is written
    for an empty area (a unit with no window: DTA only uses the console); returns None then."""
    if cols <= 0 or rows <= 0:
        return None
    Image = _pil()
    frames = []
    for off in (False, True):
        img = Image.new('RGB', (cols * cell_size(text)[0], rows * cell_size(text)[1]))
        frames.append(img)
        if not draw(os_, img, 0, x0, y0, cols, rows, text, blink_off=off):
            break
    return save(frames, path, scale)


def reversed_video(os_, img, unit=1):
    """img as the unit shows it: in reverse video when its status bit 0x01 is set. Maestro only passes the bit to the
    display's control port. That the hardware turns every colour into its complement is an assumption."""
    if not os_.mem.rb(os_.unit_table, unit * 0x2d + 0x0d) & REVERSE:
        return img
    return img.point(lambda v: 255 - v)


def unit_window(os_, unit):
    """What the display shows of a unit: (left column, bottom row, columns, rows, text mode). The hardware scroll
    registers take the unit's pan position (unit record +0x21 = left column, +0x23 = top row; request 0x0c starts
    them at the window's origin and its top row, SCR_SCREEN 0038 loads them), so the view moves with DED's pans
    and wraps around the 256 x 256 cell memory. Columns and rows are the visible ones (+0x09, +0x0b), which zoom
    changes."""
    m, T, u = os_.mem, os_.unit_table, unit * 0x2d
    cols, rows = m.rw(T, u + 0x09), m.rw(T, u + 0x0b)
    left, top = m.rw(T, u + 0x21), m.rw(T, u + 0x23)
    return left & 0xff, (top - rows + 1) & 0xff, cols, rows, bool(m.rb(T, u + 0x0d) & 4)


def render_window(os_, path, unit=1, scale=2):
    """Draw the visible part of a unit's window: from the descriptor's origin (unit record +1, +3), its visible
    columns and rows (+0x1d, +0x1b), as copied by request 0x0c."""
    x0, y0, cols, rows, text = unit_window(os_, unit)
    return render(os_, path, x0, y0, cols, rows, scale, text)


def render_screen(os_, path, scale=2):
    """The whole screen. Cell rows increase UP the screen: the menu's item lists, which are sorted symbol tables,
    read alphabetically only that way up, as does the help text; the hardware scroll register is loaded with the
    window's top row (y0 + rows - 1, request 0x0c); and DED's schematic y grows with the row. So unit 0 (the
    console's prompt rows 0-8, with the menu's rows above them while the menu is up, in text mode) is at the
    bottom of the screen and DED's window (unit 1, from row 9 + h) above it. How the hardware stacks the two
    units' different row heights is not traced.

    The screen keeps one height: DED's window plus the console's prompt rows. The menu's rows cover the bottom of
    DED's window instead of adding to the screen. DED's window origin (row 9 + h) leaves room below it for the
    prompt rows and h menu rows. When DED defines its window with the menu up, it takes ceil(15h/7) graphics rows
    off its visible height (descriptor 0b, ../OS_CALLS.md "The two window descriptors"): the menu's h text rows
    (15 scan lines each) take the place of that many 7-line graphics rows. When the menu appears later, request 0x6f
    takes them off."""
    Image = _pil()
    x1, y1, c1, r1, t1, zoom, h1, low_rows, low_top = screen_layout(os_)
    cols_px = max(c1 * cell_size(t1)[0] * zoom, 110 * TEXT_W)
    frames = []
    for off in (False, True):
        img = Image.new('RGB', (cols_px, h1 + getattr(os_, 'CONSOLE_ROWS', 9) * 15))
        view = Image.new('RGB', (c1 * cell_size(t1)[0], r1 * cell_size(t1)[1]))
        blinks = draw(os_, view, 0, x1, y1, c1, r1, text=t1, blink_off=off)
        view = reversed_video(os_, view)
        if zoom != 1:
            view = view.resize((view.width * zoom, view.height * zoom), Image.NEAREST)
        img.paste(view, (0, 0))
        img.paste((0, 0, 0), (0, low_top, *img.size))     # the text rows take the screen's whole width
        blinks |= draw(os_, img, low_top, 0, 0, 110, low_rows, text=True, blink_off=off)
        frames.append(img)
        if not blinks:
            break
    return save(frames, path, scale)


def screen_layout(os_):
    """(x1, y1, columns, rows, text, zoom, h1, low_rows, low_top): DED's view (unit_window), its zoom, the height in
    pixels h1 the window has without the menu, the number of console and menu rows drawn below it, and the pixel
    row where they start. The console's prompt rows always lie below h1. While the menu is up its rows take the place
    of DED's lowest ones: request 0x6f has taken those off the window's visible rows (maestro.scr_6f), and the
    pixels left over between the two are black."""
    x1, y1, c1, r1, t1 = unit_window(os_, 1)
    m, T = os_.mem, os_.unit_table
    origin_row = m.rw(T, 0x2d + 3)                   # unit 1's window origin (descriptor 03)
    origin_col = m.rw(T, 0x2d + 1)
    zoom = 2 if m.rb(T, 0x2d + 0x0d) & 0x08 else 1    # status bit 0x08: the hardware shows each cell twice as large
    console = getattr(os_, 'CONSOLE_ROWS', 9)
    menu = getattr(os_, 'menu_rows', 0)               # request 0x6f, maestro.scr_6f
    # DED's window lies above the console's rows in the same columns, so the rows below its origin are the ones
    # left for the console and menu. DLS puts its window beside them instead (origin column 128, row 0 while WAVE
    # shows), so all the console's and menu's rows are free.
    low_rows = console + menu if origin_col >= 110 else min(origin_row, console + menu)
    h1 = (m.rw(T, 0x2d + 0x1b) + getattr(os_, 'covered_rows', 0)) * (15 if t1 else CELL_H) if zoom == 2 else \
        (r1 + getattr(os_, 'covered_rows', 0)) * (15 if t1 else CELL_H)
    low_top = h1 + console * 15 - low_rows * 15
    return x1, y1, c1, r1, t1, zoom, h1, low_rows, low_top
