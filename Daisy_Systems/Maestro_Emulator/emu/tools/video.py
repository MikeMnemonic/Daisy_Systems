"""video.py: film DED redrawing a page, driven as a person would drive it.

    python tools/video.py OUT.webp|OUT.mp4 DRAWING --root DIR [--fps 30] [--speed 1.0] [--limit N] [--seed S]

DIR is a copy of emu/root whose libraries hold every symbol of DRAWING (for Daisy's 74LS290 page that means
DWTERM: build a library from the page with tools/makelib.py and add it to PROFILE, manual section 9.1); DED draws
on page 1 of its /USER/DAISY, which should not exist yet. OUT's extension picks the format:
  .mp4    H.264 at --fps frames a second (each frame repeated for its time), padded to even size; needs ffmpeg
          from the imageio-ffmpeg package (pip install --user imageio-ffmpeg)
  other   an animated WebP (lossless, frames of varying length), which browsers play; needs only Pillow
videos/ls290_drawing.webp was made with the defaults (ls290_drawing.mp4 was converted from it, to the same frames).

The commands come from tools/redraw.py (the same, tested, page script), but every typed coordinate is replaced by
moving the cursor there and pressing the button: the mouse moves in small relative steps, as the puck does, so
DED's view pans when the cursor is pushed past its edge. Movements follow a minimum-jerk profile with a slight
curve, longer moves take longer (Fitts), and some overshoot and correct. Keys are typed one at a time with
irregular gaps, and there are pauses between commands. A frame is taken each time DED asks for the next key, so
what is filmed is DED's own screen; a pointer, click marks and a caption line naming the keys are drawn over it.
"""
import argparse
import math
import os
import random
import re
import sys

EMU = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, EMU)
sys.path.insert(0, os.path.join(EMU, 'tools'))
from ucpu import UCPU, Memory  # noqa: E402
from maestro import Maestro, WaitingForKeys, Exit  # noqa: E402
from image import Image  # noqa: E402
import run  # noqa: E402
import render  # noqa: E402
import redraw  # noqa: E402
from PIL import Image as PImage, ImageDraw, ImageFont, _webp  # noqa: E402

KEYS = {'MARK': 0x96, 'PLACE': 0x97, 'SELECT': 0x95, 'EXTRACT': 0x94, 'DEFINE': 0x1b, 'ERASE': 0xd3, 'ZOOM': 0xd9}
MOUSE = {'SELECT': ('left button', 'SELECT'), 'MARK': ('right button', 'MARK'), 'PLACE': ('middle button', 'PLACE')}
KEYCAP = {'EXTRACT': 'Ctrl+E  EXTRACT', 'DEFINE': 'Esc  DEFINE', 'ERASE': 'Ctrl+I  IDENTIFY', 'ZOOM': 'Ctrl+Z  ZOOM'}
POINT_BUTTONS = ('PLACE', 'MARK', 'SELECT', 'ERASE', 'EXTRACT')
CAPTION_H = 64
SIZE = (1001, 700 + 9 * 15 + CAPTION_H)      # DED's window (143 x 100 cells of 7 x 7), the console rows, the caption


def parse(cmd):
    """One redraw.py command -> actions: ('move', x, y), ('type', ch), ('key', NAME), ('enter',)."""
    acts = []
    m = re.match(r'(\{at [0-9]+,[0-9]+\})?COMPONENT\\r(/\w+)\{EXTRACT\}(\d+),(\d+)\{PLACE\}\\r$', cmd)
    if m:                                  # a person puts the cursor where the part goes, then fetches it there
        acts.append(('move', int(m.group(3)), int(m.group(4))))
        acts += [('type', c) for c in 'COMPONENT'] + [('enter',)]
        acts += [('type', c) for c in m.group(2)] + [('key', 'EXTRACT'), ('enter',)]
        return acts
    for tok in re.split(r'(\{[A-Z]+\}|\\r)', cmd):
        if not tok:
            continue
        if tok == '\\r':
            acts.append(('enter',))
        elif tok.startswith('{'):
            name = tok[1:-1]
            if name in POINT_BUTTONS and acts and acts[-1][0] == 'coord':
                _, x, y = acts.pop()
                acts.append(('move', x, y))
            acts.append(('key', name))
        else:
            c = re.search(r'(\d+),(\d+)$', tok)
            if c and re.fullmatch(r'.*?(\d+),(\d+)', tok):
                head = tok[:c.start()]
                acts += [('type', ch) for ch in head]
                acts.append(('coord', int(c.group(1)), int(c.group(2))))
            else:
                acts += [('type', ch) for ch in tok]
    out = []
    for a in acts:                         # a coordinate not followed by a point button is typed text after all
        out += [('type', ch) for ch in f'{a[1]},{a[2]}'] if a[0] == 'coord' else [a]
    return out


class Film:
    """An animated WebP: lossless frames, each shown for its own time."""
    def __init__(self, path, size, fps):
        self.path, self.fps = path, fps
        self.enc = _webp.WebPAnimEncoder(size, 0xff000000, 0, False, 9, 17, False, False)
        self.t = 0.0
        self.frames = 0

    def show(self, img, ms):
        self.enc.add(img.convert('RGBA').getim(), round(self.t), True, 0, 100, 1)
        self.t += ms
        self.frames += 1

    def close(self):
        self.enc.add(None, round(self.t), True, 0, 100, 0)
        open(self.path, 'wb').write(self.enc.assemble(b'', b'', b''))


class Mp4Film:
    """An H.264 MP4 at a constant frame rate: each frame is repeated for as many ticks as its time covers. The frames
    go to ffmpeg as they are made; ffmpeg comes from the imageio-ffmpeg package (pip install --user imageio-ffmpeg).
    The picture is padded to even width and height, as H.264 in yuv420p requires."""
    def __init__(self, path, size, fps):
        import subprocess
        try:
            import imageio_ffmpeg
        except ImportError:
            raise SystemExit('an MP4 needs ffmpeg: pip install --user imageio-ffmpeg')
        self.path, self.fps, self.size = path, fps, size
        self.p = subprocess.Popen(
            [imageio_ffmpeg.get_ffmpeg_exe(), '-y', '-loglevel', 'error', '-f', 'rawvideo', '-pix_fmt', 'rgb24',
             '-s', f'{size[0]}x{size[1]}', '-r', str(fps), '-i', '-', '-vf', 'pad=ceil(iw/2)*2:ceil(ih/2)*2',
             '-c:v', 'libx264', '-preset', 'medium', '-crf', '18', '-tune', 'animation', '-pix_fmt', 'yuv420p',
             '-movflags', '+faststart', path], stdin=subprocess.PIPE)
        self.t = 0.0                       # time covered by the frames shown so far (ms)
        self.written = 0                   # ticks written
        self.frames = 0

    def show(self, img, ms):
        self.t += ms
        data = img.convert('RGB').tobytes()
        tick = 1000 / self.fps
        while (self.written + 1) * tick <= self.t + 1e-6:
            self.p.stdin.write(data)
            self.written += 1
        self.frames += 1

    def close(self):
        self.p.stdin.close()
        if self.p.wait():
            raise SystemExit(f'ffmpeg failed writing {self.path}')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('out')
    ap.add_argument('drawing')
    ap.add_argument('--root', required=True)
    ap.add_argument('--fps', type=float, default=30)
    ap.add_argument('--speed', type=float, default=1.0, help='time factor: 2 plays twice as fast')
    ap.add_argument('--limit', type=int, help='only the first N commands (for a test)')
    ap.add_argument('--seed', type=int, default=290)
    a = ap.parse_args()
    rnd = random.Random(a.seed)
    cmds, _ = redraw.script(a.drawing)
    if a.limit:
        cmds = cmds[:a.limit]
    kinds = [c.split('\\r', 1)[0].split('}')[-1] for c in cmds]
    totals = {k: kinds.count(k) for k in set(kinds)}

    mem = Memory()
    img = Image(mem, Maestro.NATIVE, 'DED')
    cpu = UCPU(mem)
    os_ = Maestro(cpu, a.root, native_services=img.services, image=img)
    os_.trace = False
    os_.log = lambda *x, **k: None
    os_.job_dir = '/USER/DAISY'
    os_.context_name, os_.port5_name, os_.options, os_.output_name = '', '', '', ''
    img.start(cpu)

    font = ImageFont.truetype('C:/Windows/Fonts/consola.ttf', 17)
    small = ImageFont.truetype('C:/Windows/Fonts/consola.ttf', 14)
    frame_ms = 1000 / a.fps
    state = {'history': '', 'mouse': '', 'label': '', 'click': None, 'ptr': None}

    def cursor():
        m = os_.mem
        r = os_.window_record(1, 0)
        x0, y0 = m.rw(r[0], r[1]), m.rw(r[0], r[1] + 2)
        return m.rw(r[0], r[1] + 0x0b) - x0, m.rw(r[0], r[1] + 0x0d) - y0, x0, y0

    tiles = {}                      # (cell word, text mode, palette) -> its picture
    regions = {}                    # region -> (cell words, picture) of the last frame

    def tile(v, text, pal):
        key = (v, text, pal)
        t = tiles.get(key)
        if t is None:                # render.draw for one cell: the same picture, made once
            t = PImage.new('RGB', render.cell_size(text))
            fake = type('F', (), {})()
            fake.font_planes, fake.palette, fake.mem = getattr(os_, 'font_planes', None) or [b'\xff' * 0x2000] * 3, \
                getattr(os_, 'palette', [0] * 32), type('M', (), {'rw': staticmethod(lambda s, o: v)})()
            fake.cell = lambda r, c: (0, 0)
            fake.mseg = os_.mseg
            fake.mem.read = os_.mem.read
            render.draw(fake, t, 0, 0, 0, 1, 1, text=text)
            tiles[key] = t
        return t

    def region(x0, y0, cols, rows, text):
        """render.draw's picture of the cells, repainting only the cells changed since the last frame."""
        pal = tuple(getattr(os_, 'palette', [0] * 32))
        m = os_.mem
        words = [m.rw(*os_.cell((y0 + cy) & 0xff, (x0 + cx) & 0xff)) for cy in range(rows) for cx in range(cols)]
        key = (x0, y0, cols, rows, text)
        w, h = render.cell_size(text)
        old = regions.get(key)
        if old and old[2] == pal:
            prev, pic = old[0], old[1].copy()
            changed = [i for i, (a1, b1) in enumerate(zip(prev, words)) if a1 != b1]
        else:
            pic = PImage.new('RGB', (cols * w, rows * h))
            changed = range(len(words))
        for i in changed:
            cy, cx = divmod(i, cols)
            pic.paste(tile(words[i], text, pal), (cx * w, (rows - 1 - cy) * h))
        regions[key] = (words, pic, pal)
        return pic

    def screen():
        x1, y1, c1, r1, t1, zoom, h1, low_rows, low_top = render.screen_layout(os_)
        im = PImage.new('RGB', SIZE)
        view = region(x1, y1, c1, r1, t1)
        if zoom != 1:
            view = view.resize((view.width * zoom, view.height * zoom), PImage.NEAREST)
        im.paste(view, (0, 0))
        im.paste((0, 0, 0), (0, low_top, SIZE[0], h1 + 9 * 15))
        im.paste(region(0, 0, 110, low_rows, True), (0, low_top))
        return im, (x1, y1, c1, r1, zoom, h1)

    film = (Mp4Film if a.out.lower().endswith('.mp4') else Film)(a.out, SIZE, a.fps)

    def to_px(px, py, geo):
        x1, y1, c1, r1, zoom, h1 = geo
        _, _, x0, y0 = cursor()
        sx = (px + x0 - x1 + 0.5) * render.CELL_W * zoom
        sy = ((y1 + r1 - 1) - (py + y0) + 0.5) * render.CELL_H * zoom
        return sx, sy

    def decorate(im, geo):
        d = ImageDraw.Draw(im)
        W, H = im.size
        top = H - CAPTION_H
        d.rectangle((0, top, W, H), fill=(24, 24, 32))
        d.line((0, top, W, top), fill=(90, 90, 110))
        d.text((10, top + 8), 'keys:  ' + state['history'][-70:], font=font, fill=(235, 235, 235))
        d.text((10, top + 36), 'mouse: ' + state['mouse'], font=font, fill=(150, 220, 255))
        d.text((W - 10, top + 38), state['label'], font=small, fill=(170, 170, 170), anchor='ra')
        if state['ptr'] is not None:
            sx, sy = to_px(*state['ptr'], geo)
            if sy < geo[5]:
                if state['click']:
                    col = {'SELECT': (255, 220, 0), 'MARK': (255, 80, 80), 'PLACE': (80, 160, 255)}.get(
                        state['click'], (255, 255, 255))
                    for rr, wd in ((13, 3), (19, 1)):
                        d.ellipse((sx - rr, sy - rr, sx + rr, sy + rr), outline=col, width=wd)
                arrow = [(0, 0), (0, 17), (4, 13), (7, 20), (10, 19), (7, 12), (12, 12)]
                pts = [(sx + x, sy + y) for x, y in arrow]
                d.polygon(pts, fill=(255, 255, 255), outline=(0, 0, 0))
        return im

    def snap(ms):
        im, geo = screen()
        film.show(decorate(im, geo), ms / a.speed)

    # ---- the event stream: each item is (events for DED, ms the frame after it is shown, caption update) ------
    def human_typing(ch):
        base = rnd.lognormvariate(math.log(95), 0.35)
        return min(base + (60 if ch == ' ' else 0) + (250 if rnd.random() < 0.03 else 0), 600)

    def movement(start, goal):
        """Frames of a hand movement from start to goal, page cells (floats)."""
        (sx, sy), (gx, gy) = start, goal
        dist = math.hypot(gx - sx, gy - sy)
        if dist < 0.5:
            return []
        legs = []
        if dist > 18 and rnd.random() < 0.45:      # overshoot, then a short corrective movement
            ux, uy = (gx - sx) / dist, (gy - sy) / dist
            o = rnd.uniform(0.8, 2.5)
            over = (gx + ux * o + rnd.uniform(-0.8, 0.8), gy + uy * o + rnd.uniform(-0.8, 0.8))
            legs = [((sx, sy), over, 1.0), (over, (gx, gy), 0.45)]
        else:
            legs = [((sx, sy), (gx, gy), 1.0)]
        out = []
        for (ax, ay), (bx, by), k in legs:
            d = math.hypot(bx - ax, by - ay)
            T = k * (0.18 + 0.13 * math.log2(1 + d / 1.2)) * rnd.uniform(0.85, 1.2)
            n = max(3, round(T * 1000 / frame_ms))
            bend = rnd.gauss(0, 0.07) * d
            nx, ny = (-(by - ay) / d, (bx - ax) / d) if d else (0, 0)
            for i in range(1, n + 1):
                t = i / n
                s = 10 * t ** 3 - 15 * t ** 4 + 6 * t ** 5
                b = bend * math.sin(math.pi * s)
                out.append((ax + (bx - ax) * s + nx * b, ay + (by - ay) * s + ny * b))
        out[-1] = (gx, gy)
        return out

    def stream():
        yield [ord('\r')], 900, ('history', '[Enter] ')
        n = {}
        for cmd, kind in zip(cmds, kinds):
            n[kind] = n.get(kind, 0) + 1
            state['label'] = f'{kind.lower() or "command"} {n[kind]}/{totals[kind]}'
            yield None, rnd.uniform(250, 700), None             # a moment's thought before each command
            for act in parse(cmd):
                if act[0] == 'type':
                    yield [ord(act[1])], human_typing(act[1]), ('history', act[1])
                elif act[0] == 'enter':
                    yield [0x0d], rnd.uniform(180, 380), ('history', ' [Enter] ')
                elif act[0] == 'move':
                    cx, cy, _, _ = cursor()
                    start = state['ptr'] or (cx, cy)
                    for (px, py) in movement(start, (act[1], act[2])):
                        state['ptr'] = (px, py)
                        cx, cy, _, _ = cursor()
                        dx, dy = round(px) - cx, round(py) - cy
                        yield ([('by', dx, dy)] if dx or dy else None), frame_ms, None
                    cx, cy, _, _ = cursor()
                    if (cx, cy) != (act[1], act[2]):            # land exactly (the cell is what DED reads)
                        yield [('at', act[1], act[2])], frame_ms, None
                    state['ptr'] = (act[1], act[2])
                    yield None, rnd.uniform(70, 180), None      # settle on the target before pressing
                elif act[0] == 'key':
                    name = act[1]
                    if name in MOUSE:
                        state['click'] = name
                        btn, what = MOUSE[name]
                        yield [KEYS[name]], 160, ('mouse', f'{btn} - {what}')
                        state['click'] = None
                        yield None, rnd.uniform(120, 260), None
                    else:
                        yield [KEYS[name]], rnd.uniform(220, 380), ('history', f' [{KEYCAP[name]}] ')
        state['label'] = 'save'
        for ch in 'SAVE ':
            yield [ord(ch)], human_typing(ch), ('history', ch)
        yield [0x0d], 1500, ('history', ' [Enter] ')
        state['label'] = 'zoom out: the whole sheet'
        state['ptr'] = None                                      # the pointer is not mapped through the zoom
        yield [ord('B')], 150, ('history', 'B')
        yield [KEYS['ZOOM']], 6000, ('history', f' [{KEYCAP["ZOOM"]}] ')

    events = stream()
    last = [None]                  # the duration of the frame to take at the next request

    def key_source():
        while True:
            if last[0] is not None:
                snap(last[0])
            try:
                ev, ms, cap = next(events)
            except StopIteration:
                last[0] = None
                return None
            if cap:
                k, v = cap
                if k == 'history':
                    state['history'] += v
                else:
                    state['mouse'] = v
            last[0] = ms
            if ev:
                return ev
            # nothing for DED: the frame is taken now, from the same screen

    os_.keys = []
    os_.key_source = key_source
    try:
        while True:
            cpu.run(2_000_000)
    except (WaitingForKeys, Exit):
        pass
    film.close()
    secs = film.t / 1000
    print(f'{a.out}: {film.frames} frames, {secs / 60:.1f} min, {os.path.getsize(a.out) / 1e6:.1f} MB')


if __name__ == '__main__':
    main()
