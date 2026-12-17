"""redraw.py: write the DED keystrokes that redraw an existing drawing page, and check the result.

    python tools/redraw.py DRAWING OUT.keys [--list FILE]     the key script (and a readable copy, one command a line)
    python tools/redraw.py DRAWING --compare SAVED.DRAW       compare a redrawn page with the original

The script is in run.py's --keys syntax (not raw bytes, so not for --key-file). Run it on a new page, with the
Enter that opens the page before it and a save after it:
    python run.py --root DIR --steps 4000000000 --keys "\\r$(cat OUT.keys)SAVE \\r"
(--steps: the default budget of 5,000,000 instructions stops a long script part way.)
The page in root/USER/LS290 was made this way from Daisy's 74LS290 page
(Daisy_Systems/Disk_Images/extracted/Daisy_8in_1983__daisy_dtv_4_cpy1/INCLUDE/74LS290/1.DRAW).

Every point is a typed coordinate, so the window's view does not matter (manual, section 13):
  parts       {at 70,50}COMPONENT\\r/NAME{EXTRACT}x,y{PLACE}\\r   (the cursor first goes where the part fits)
  wires       WIRE\\rx,y{PLACE}x,y{MARK}...\\r   each net's trunk first, then the branches that end on it
  names       NAME\\rx,y{SELECT}NAME{DEFINE}x,y{PLACE}\\r   global names (VCC, GND) next to a free wire end
  parameters  PARAMETER\\rx,y{SELECT or ERASE}/TYPE{EXTRACT}value{DEFINE}x,y{PLACE}\\r   ERASE = IDENTIFY of a pin
  notes       NOTE\\rx,y{SELECT}text{DEFINE}x,y{PLACE}\\r   further lines on the same object: x,y{EXTRACT} after SELECT

Symbol data (manual, section 9.1 and 9.4): OFF is the saved position minus the typed PLACE point, BODY a point
inside the symbol for SELECT, PINS the pin points for IDENTIFY, all measured in the emulator. Only the symbols of
the 74LS290 page are known; a drawing with others stops with their names, and their entries can be measured by
placing each one at a typed point, saving, and decoding the page.
"""
import argparse
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, *['..'] * 4, 'Atari_IC_Design', '14_Tools_and_Decoded_Outputs',
                                'Decoded_Drawings'))
import dwgfile as f  # noqa: E402
import dwgrender as r  # noqa: E402

OFF = {'R2AND': (0, -1), 'R2NAND': (0, -1), 'RWHOCON': (0, -1), 'R1INV': (-1, -2), 'RWHICON': (-5, -1),
       'RJKFLOP': (0, -4), 'DWTERM': (0, 0), 'BD1': (1, 1)}
BODY = {'R2AND': (4, 1), 'R2NAND': (4, 1), 'R1INV': (3, 2), 'RJKFLOP': (3, 5), 'RWHICON': (2, 1),
        'RWHOCON': (2, 1), 'DWTERM': (0, -1)}
BORDER = {'BD1': (2, 70)}       # an absolute point on the border's left edge: inside the title block finds nothing
PINS = {'R2AND': {0: (0, 3), 1: (0, 1)}, 'R2NAND': {0: (0, 3), 1: (0, 1)}, 'R1INV': {0: (1, 2)},
        'RJKFLOP': {0: (0, 10), 2: (0, 4), 3: (4, 0), 4: (4, 14)}}


def param_types(path=os.path.join(HERE, '..', 'root', 'PROJECT', 'PARAM')):
    """Parameter type number -> name, from the PARAM file ("NAME hex" lines after $END$)."""
    out = {}
    text = open(path, 'rb').read().decode('latin-1').split('$END$', 1)[-1]
    for line in text.replace('\n', '\r').split('\r'):
        w = line.split()
        if len(w) >= 2:
            try:
                out.setdefault(int(w[1], 16), w[0])
            except ValueError:
                pass
    return out


def polyline(ob):
    """A wire object's points, from its origin and route."""
    w = f.wire(ob.record)
    pts = [(ob.x, ob.y)]
    for k, (direction, length, edge, drawn) in enumerate(w.steps):
        length -= 1 if k == len(w.steps) - 1 else 0         # the last step is stored one longer
        ux, uy = r.STEP[direction]
        pts.append((pts[-1][0] + ux * length, pts[-1][1] + uy * length))
    return pts


def on_poly(p, pt):
    return any(min(x1, x2) <= pt[0] <= max(x1, x2) and min(y1, y2) <= pt[1] <= max(y1, y2)
               for (x1, y1), (x2, y2) in zip(p, p[1:]))


def wire_order(wires):
    """DED splits wires at every T junction. Join two of the three pieces at each junction into one wire, and draw
    the pieces so that every wire ending inside another comes after it (a wire may end in the middle of a wire,
    not on its end)."""
    ends = {}
    for i, p in enumerate(wires):
        for e in (p[0], p[-1]):
            ends.setdefault(e, []).append(i)
    alive = {i: list(p) for i, p in enumerate(wires)}
    owner = {i: i for i in alive}

    def find(i):
        while owner[i] != i:
            i = owner[i]
        return i

    for node, ids in ends.items():
        if len(ids) < 3:
            continue
        roots = []
        for i in ids:
            ri = find(i)
            if node in (alive[ri][0], alive[ri][-1]) and ri not in roots:
                roots.append(ri)
        if len(roots) < 2:
            continue
        a, b = roots[0], roots[1]
        pa = alive[a] if alive[a][-1] == node else alive[a][::-1]
        pb = alive[b] if alive[b][0] == node else alive[b][::-1]
        alive[a] = pa + pb[1:]
        del alive[b]
        owner[b] = a

    order, left = [], dict(alive)
    while left:
        for i, p in list(left.items()):
            if not any(on_poly(q, e) and e not in (q[0], q[-1])
                       for e in (p[0], p[-1]) for j, q in left.items() if j != i):
                order.append(p)
                del left[i]
                break
        else:
            raise SystemExit(f'cannot order the wires {list(left.values())}')
    return order


def script(path):
    d = f.unwrap(open(path, 'rb').read())
    o = r.decode(d)
    mods = f.modules(d)
    types = param_types()
    unknown = sorted({n for _, _, n in o['parts'] if n not in OFF})
    if unknown:
        raise SystemExit(f'no placement data for {", ".join(unknown)} (see OFF, BODY and PINS)')
    K = []

    parts = {}
    for x, y, name in o['parts']:
        dx, dy = OFF[name]
        cursor = '{at 0,0}' if name in BORDER else '{at 70,50}'
        K.append(f'{cursor}COMPONENT\\r/{name}{{EXTRACT}}{x - dx},{y - dy}{{PLACE}}\\r')
        parts[(x, y)] = name

    order = wire_order(o['wires'])
    for p in order:
        K.append(f'WIRE\\r{p[0][0]},{p[0][1]}{{PLACE}}' + ''.join(f'{x},{y}{{MARK}}' for x, y in p[1:]) + '\\r')

    boxes = [(fr.x_org, fr.y_org, fr.x_org + fr.width, fr.y_org + fr.height)
             for m in mods for fr in m.frames if fr.cls in (2, 5) and fr.width < 100]

    def box_dist(pt):
        return min([max(x0 - pt[0], 0, pt[0] - x1, y0 - pt[1], pt[1] - y1) for x0, y0, x1, y1 in boxes] or [99])

    def wire_point(frame, dangling=False):
        """The point on the net farthest from any part (SELECT takes the nearest object); with dangling, the point
        next to a free wire end (DED gives a global name only through such a wire)."""
        cands, endc = [], {}
        for ob in frame.objects:
            if ob.op == 1 and ob.type == 1 and ob.adr_mode == 0:
                pts = polyline(ob)
                for e, nxt in ((pts[0], pts[1]), (pts[-1], pts[-2])):
                    endc.setdefault(e, []).append((e[0] + (nxt[0] > e[0]) - (nxt[0] < e[0]),
                                                   e[1] + (nxt[1] > e[1]) - (nxt[1] < e[1])))
                for (x1, y1), (x2, y2) in zip(pts, pts[1:]):
                    sx, sy = (x2 > x1) - (x2 < x1), (y2 > y1) - (y2 < y1)
                    cands += [(x1 + sx * t, y1 + sy * t) for t in range(1, max(abs(x2 - x1), abs(y2 - y1)))]
        if dangling:
            free = [v[0] for e, v in endc.items() if len(v) == 1 and box_dist(e) > 0]
            if free:
                return free[0]
        return max(cands, key=box_dist)

    def the_part(frame):
        for ob in frame.objects:
            if ob.op == 1 and ob.type == 1 and ob.adr_mode == 3:
                return parts[(ob.x, ob.y)], ob.x, ob.y

    def part_point(frame):
        name, x, y = the_part(frame)
        if name in BORDER:
            return BORDER[name]
        return x + BODY[name][0], y + BODY[name][1]

    def pin_point(frame, pin):
        name, x, y = the_part(frame)
        return x + PINS[name][pin][0], y + PINS[name][pin][1]

    noted = set()
    for m in mods:
        for fr in m.frames:
            for ob in fr.objects:
                if ob.op != 1 or ob.type not in (2, 3, 7):
                    continue
                s = r.strings16(ob.record[1:])
                if not s or not s[0].strip():
                    continue
                text = s[0]
                if fr.cls == 3:                                       # wirenet
                    sel = wire_point(fr, dangling=ob.type == 3 and ob.visib == 0)
                else:
                    sel = part_point(fr)
                at = f'{sel[0]},{sel[1]}'
                if ob.type == 3:                                      # name
                    if text.startswith('XCMP') or (text.startswith('XSIG') and ob.visib == 0):
                        continue                                      # DED's default names
                    place = '' if ob.visib == 0 else f'{ob.x},{ob.y}{{PLACE}}'
                    K.append(f'NAME\\r{at}{{SELECT}}{text}{{DEFINE}}{place}\\r')
                elif ob.type == 2:                                    # parameter: ends with its pin, 0xffff global
                    pin = int.from_bytes(ob.record[-2:], 'little')
                    if pin == 0xffff:
                        how = f'{at}{{SELECT}}'
                    else:
                        px, py = pin_point(fr, pin)
                        how = f'{px},{py}{{ERASE}}'                   # IDENTIFY the pin: a local parameter
                    K.append(f'PARAMETER\\r{how}/{types[ob.id]}{{EXTRACT}}{text}{{DEFINE}}{ob.x},{ob.y}{{PLACE}}\\r')
                else:                                                 # note
                    more = f'{at}{{EXTRACT}}' if fr.id in noted else ''
                    noted.add(fr.id)
                    K.append(f'NOTE\\r{at}{{SELECT}}{more}{text}{{DEFINE}}{ob.x},{ob.y}{{PLACE}}\\r')
    return K, len(order)


def contents(path):
    o = r.decode(f.unwrap(open(path, 'rb').read()))
    cells = set()
    for w in o['wires']:
        for (x1, y1), (x2, y2) in zip(w, w[1:]):
            if x1 == x2:
                cells |= {((x1, y), (x1, y + 1)) for y in range(min(y1, y2), max(y1, y2))}
            else:
                cells |= {((x, y1), (x + 1, y1)) for x in range(min(x1, x2), max(x1, x2))}
    return {'parts': set(o['parts']), 'wire cells': cells,
            'texts': {t[:3] for t in o['texts'] if t[2].strip()},
            'hidden names': {t[:3] for t in o['hidden'] if not t[2].startswith(('XCMP', 'XSIG'))}}


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('drawing')
    ap.add_argument('out', nargs='?', help='the key script to write')
    ap.add_argument('--list', help='also write the commands one per line, for reading')
    ap.add_argument('--compare', metavar='SAVED', help='compare a redrawn page with DRAWING instead')
    a = ap.parse_args()
    if a.compare:
        want, got = contents(a.drawing), contents(a.compare)
        for k in want:
            print(f'{k}: missing {sorted(want[k] - got[k]) or "none"}, extra {sorted(got[k] - want[k]) or "none"}')
        return
    if not a.out:
        ap.error('give OUT.keys, or --compare SAVED')
    K, nwires = script(a.drawing)
    open(a.out, 'w').write(''.join(K))
    if a.list:
        open(a.list, 'w').write('\n'.join(K) + '\n')
    print(f'{a.out}: {len(K)} commands, {nwires} wires')


if __name__ == '__main__':
    main()
