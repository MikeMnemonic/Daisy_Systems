"""omf86.py: reads DED, Daisy's schematic editor, an Intel 8086/286 linked object module (R-module, PL/M-86, 1985).

Records are [type u8] [length u16] [body] [checksum]. Types used: 6E RHEADR, 96 LNAMES, 98 SEGDEF, 80 THEADR (one per
source module), 72 REDATA (data: frame, offset, bytes), 74 RIDATA (iterated data; only SPARC has them), 9C FIXUPP,
88 COMENT, 70 REGINT, 8A MODEND.

    python omf86.py <DED> <outdir>      writes segments.json and image.bin (see build())
"""
import json, os, struct, sys


def records(d):
    p = 0
    while p + 3 <= len(d):
        t, n = d[p], struct.unpack_from('<H', d, p + 1)[0]
        yield p, t, d[p + 3:p + 3 + n - 1]          # body without the checksum
        p += 3 + n


def index(b, q):
    """An OMF index: one byte, or two if the high bit is set."""
    if b[q] & 0x80:
        return ((b[q] & 0x7f) << 8) | b[q + 1], q + 2
    return b[q], q + 1


def iterated(b, q):
    """One iterated data block (RIDATA): repeat count u16, block count u16, then either (block count 0) a length byte
    and that many bytes, or that many nested blocks; the whole repeated. Returns (bytes, next position)."""
    rep, cnt = struct.unpack_from('<HH', b, q)
    q += 4
    if cnt == 0:
        n = b[q]
        body = bytes(b[q + 1:q + 1 + n])
        q += 1 + n
    else:
        body = b''
        for _ in range(cnt):
            part, q = iterated(b, q)
            body += part
    return body * rep, q


def parse(d):
    names, segs, data, fixups, module, modules = [], [], [], [], None, []
    last = None                                       # the data record a FIXUPP refers to
    for p, t, b in records(d):
        if t == 0x96:                                 # LNAMES
            q = 0
            while q < len(b):
                names.append(b[q + 1:q + 1 + b[q]].decode('latin-1'))
                q += 1 + b[q]
        elif t == 0x98:                               # SEGDEF, LTL form: ACBP, LTL dat, max len, group offset, length, names
            acbp = b[0]
            if acbp >> 5 == 6:
                ltl, maxlen, grpoff, length = b[1], *struct.unpack_from('<HHH', b, 2)
                q = 8
            else:
                length, q = struct.unpack_from('<H', b, 1)[0], 3
            ni, q = index(b, q)
            ci, q = index(b, q)
            oi, q = index(b, q)
            segs.append({'n': len(segs) + 1, 'name': names[ni - 1] if ni else '', 'class': names[ci - 1] if ci else '',
                         'length': length, 'acbp': acbp})
        elif t == 0x80:                               # THEADR: a source module
            module = b[1:1 + b[0]].decode('latin-1')
            modules.append(module)
        elif t == 0x72:                               # REDATA: group index, segment index, offset u16, bytes
            gi, q = index(b, 0)
            si, q = index(b, q)
            off = struct.unpack_from('<H', b, q)[0]
            last = {'group': gi, 'seg': si, 'off': off, 'bytes': b[q + 2:], 'module': module}
            data.append(last)
        elif t == 0x74:                               # RIDATA: iterated data (SPARC's tables, e.g. its character classes)
            gi, q = index(b, 0)
            si, q = index(b, q)
            off = struct.unpack_from('<H', b, q)[0]
            q += 2
            out = bytearray()
            while q < len(b):
                chunk, q = iterated(b, q)
                out += chunk
            last = {'group': gi, 'seg': si, 'off': off, 'bytes': bytes(out), 'module': module}
            data.append(last)
        elif t == 0x9c:                               # FIXUPP: only explicit fixups are expected (no threads)
            q = 0
            while q < len(b):
                if not b[q] & 0x80:
                    raise ValueError(f'thread subrecord at {p:#x}')
                locat = (b[q] << 8) | b[q + 1]
                m, loc, doff = (locat >> 14) & 1, (locat >> 10) & 7, locat & 0x3ff
                fixdat = b[q + 2]
                q += 3
                f, frm, tbit, pbit, tgt = fixdat >> 7, (fixdat >> 4) & 7, (fixdat >> 3) & 1, (fixdat >> 2) & 1, fixdat & 3
                fdatum = tdatum = disp = None
                if not f and frm < 3:
                    fdatum, q = index(b, q) if frm < 2 else (struct.unpack_from('<H', b, q)[0], q + 2)
                if not tbit:
                    tdatum, q = index(b, q) if tgt < 3 else (struct.unpack_from('<H', b, q)[0], q + 2)
                if not pbit:
                    disp, q = struct.unpack_from('<H', b, q)[0], q + 2
                fixups.append({'rec': last, 'at': doff, 'self': not m, 'loc': loc, 'frame': frm, 'fdatum': fdatum,
                               'target': tgt, 'tdatum': tdatum, 'disp': disp or 0})
    return names, segs, data, fixups, modules


def build(d, outdir):
    """Writes outdir/seg/NNN.bin (each segment's bytes, fixups applied) and outdir/segments.json.

    Every fixup is a 16-bit segment base (LOC 2, frame from target, target by segment index). For Ghidra's 16-bit
    protected-mode x86, where an address is selector * 0x10000 + offset, the base written is the target's segment
    number, so segment n is at n * 0x10000. Far calls (9A off seg) whose segment word is fixed up give the function
    entry points, as (segment, offset)."""
    names, segs, data, fixups, modules = parse(d)
    img = {s['n']: bytearray(s['length']) for s in segs}
    owner = {}
    for r in data:
        img[r['seg']][r['off']:r['off'] + len(r['bytes'])] = r['bytes']
        owner.setdefault(r['seg'], r['module'])
    entries = set()
    for f in fixups:
        r = f['rec']
        at = r['off'] + f['at']
        img[r['seg']][at:at + 2] = struct.pack('<H', f['tdatum'])
        if at >= 3 and img[r['seg']][at - 3] == 0x9a and segs[f['tdatum'] - 1]['class'] == 'CODE':
            entries.add((f['tdatum'], struct.unpack_from('<H', img[r['seg']], at - 2)[0]))
    os.makedirs(os.path.join(outdir, 'seg'), exist_ok=True)
    for n, b in img.items():
        open(os.path.join(outdir, 'seg', f'{n:03d}.bin'), 'wb').write(b)
    for s in segs:
        s['module'] = owner.get(s['n'], '')
    for s in segs:
        s.pop('acbp', None)
    json.dump({'segments': segs, 'entries': sorted(entries)}, open(os.path.join(outdir, 'segments.json'), 'w'), indent=0)
    return segs, entries


if __name__ == '__main__' and len(sys.argv) > 2:
    segs, entries = build(open(sys.argv[1], 'rb').read(), sys.argv[2])
    print(f'{len(segs)} segments written to {sys.argv[2]}; {len(entries)} far-call entry points')
    sys.exit()

if __name__ == '__main__':
    d = open(sys.argv[1], 'rb').read()
    names, segs, data, fixups, modules = parse(d)
    print(f'{len(names)} names, {len(segs)} segments, {len(modules)} modules, {len(data)} data records, '
          f'{len(fixups)} fixups; groups used {sorted({r["group"] for r in data})}')
    bad = [r for r in data if not 0 < r['seg'] <= len(segs) or r['off'] + len(r['bytes']) > segs[r['seg'] - 1]['length']]
    print('records that do not fit their segment:', len(bad))
    # does each module's data go only to its own segments (named <module>_CODE / _DATA)?
    own = sum(1 for r in data if segs[r['seg'] - 1]['name'].startswith(r['module'] or '#'))
    print('records in a segment named after their own module:', own, 'of', len(data))
    tg = [f['tdatum'] for f in fixups]
    print('fixup targets within segment range:', sum(1 for t in tg if 0 < t <= len(segs)), 'of', len(tg))
    from collections import Counter
    print('fixup kinds (loc, frame method, target method):', Counter((f['loc'], f['frame'], f['target'], f['self']) for f in fixups).most_common(8))
    print('classes:', Counter(s['class'] for s in segs).most_common(6))
