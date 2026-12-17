"""program.py: put a DNIX program or shared library in memory.

DNIX 5.01 runs programs in the 80286's protected mode, where a segment value is a selector (pcpu.py). Each segment gets its own.
Both file formats are read: Intel object files (the 5.01 tools; Maestro_Emulator/omf86.py) and FASTLOAD_1X (the DNIX commands and
most shared libraries; ../fastload.py).
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
MAESTRO = os.path.join(HERE, '..', '..', 'Maestro_Emulator')
for p in (os.path.join(HERE, '..'), MAESTRO, os.path.join(MAESTRO, 'emu')):
    if p not in sys.path:
        sys.path.append(p)
import fastload  # noqa: E402
import image  # noqa: E402
import omf86  # noqa: E402
from pcpu import CODE, DATA  # noqa: E402


def groups(d):
    """Segments of an object file that the linker joined: member -> (the first one, offset in the joint segment). Only the shell, sh,
    has any: its data and its stack, so that SS can serve as DS."""
    at, out = [0], {}
    for _, t, b in omf86.records(d):
        if t == 0x98:                                         # SEGDEF: the offset in its group
            at.append(struct.unpack_from('<H', b, 4)[0] if b[0] >> 5 == 6 else 0)
        elif t == 0x9a:                                       # GRPDEF: a name, its size and more, then FF and a segment, as often as needed
            members, q = [], b.find(b'\xff')
            while 0 <= q < len(b):
                n, q = omf86.index(b, q + 1)
                members.append(n)
            first = min(members, key=lambda n: at[n], default=0)
            if len(members) > 1:
                out.update({n: (first, at[n]) for n in members})
    return out


class Program:
    """A loaded file. sel[n]: the selector of segment n; start: {'cs', 'ip', 'ss', 'sp', 'ds', 'es'}, the segments as selectors."""

    def __init__(self, path, mem):
        self.path = path
        with open(path, 'rb') as f:
            d = f.read()
        if fastload.is_fastload(d):
            segs, relocs, _, self.version, st = fastload.parse(d)
            img = {s['n']: bytearray(d[s['offset']:s['offset'] + s['length']]) for s in segs}
        else:
            segs, img, fixups = image._image(path)
            joined = groups(d)
            whole = {}
            for n, (first, off) in joined.items():
                whole.setdefault(first, bytearray())
                whole[first] += bytes(max(0, off + segs[n - 1]['length'] - len(whole[first])))
            for n, (first, off) in joined.items():
                part = img.pop(n)[:segs[n - 1]['length']]
                whole[first][off:off + len(part)] = part
            img.update(whole)
            relocs = []
            for f in fixups:
                seg, off = joined.get(f['rec']['seg'], (f['rec']['seg'], 0))
                relocs.append((joined.get(f['tdatum'], (f['tdatum'], 0))[0], seg, off + f['rec']['off'] + f['at']))
            self.version = ''
            regs = image.regint(path)
            (cs, ip), (ss, sp) = regs.get('CS:IP', (0, 0)), regs.get('SS:SP', (0, 0))  # a library may have neither
            ss, sp = joined[ss][0] if ss in joined else ss, sp + joined.get(ss, (0, 0))[1]
            st = {'cs': cs, 'ip': ip, 'ss': ss, 'sp': sp, 'ds': regs.get('DS', 0), 'es': regs.get('ES', 0)}
            for r in 'ds', 'es':
                st[r] = joined.get(st[r], (st[r], 0))[0]
        self.mem = mem
        self.names = {s['n']: s['name'] for s in segs}
        kinds = {s['n']: s['class'] for s in segs}
        self.lengths = {n: len(b) for n, b in img.items()}
        self.sel = {n: mem.alloc(len(b), CODE if kinds[n] == 'CODE' else DATA) for n, b in sorted(img.items()) if len(b)}
        for to, seg, at in relocs:
            struct.pack_into('<H', img[seg], at, self.sel[to])
        for n, p in self.sel.items():
            mem.add(p, bytes(img[n]))
        self.start = {k: v if k in ('ip', 'sp') else self.sel.get(v, 0) for k, v in st.items()}
        self.stack_size = self.lengths.get(st['ss'], 0)
        self.size = sum(self.lengths.values())

    def unload(self):
        for p in self.sel.values():
            self.mem.release(p)

    def where(self, sel):
        """(segment number, name) of a selector of this program, or None."""
        for n, p in self.sel.items():
            if p == sel:
                return n, self.names[n]
        return None
