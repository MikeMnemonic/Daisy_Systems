"""fastload.py: read a DNIX FASTLOAD_1X program or shared library.

    python fastload.py FILE              statistics
    python fastload.py FILE OUTDIR       write OUTDIR/seg/NNN.bin and OUTDIR/segments.json, as Maestro_Emulator/omf86.py does

The layout is read from the loader in the DNIX 5.01 kernel (MAESTRO2.SYS, module SY2LD4, 0002):

    0x00  0A C7 F2 D3, "FASTLOAD_1X" (the kernel compares only "FASTLOAD_1")
    0x0e  u16  size of this header (0x58)
    0x12  u16  number of segments
    0x14  u32  file offset of the segment table
    0x18  u16  segment, u16 offset: start CS:IP
    0x1c  u16  segment, u16 offset: start SS:SP
    0x20  u16  segment: start DS;  0x22 u16: a second data segment (ES), usually 0
    0x38  u32  number of relocations, u32 file offset
    0x40  u16  must be 0, or the kernel refuses the file
    0x48  u32  length of the names, u32 file offset
    0x50  u32  length of the version text, u32 file offset

    segment (12 bytes):    u32 file offset, u32 length, u8 flags (bit 0: code), u8 0, u16 its name's number
    relocation (9 bytes):  u8 1, u16 segment referred to, u16 not used by the loader, u16 segment, u16 offset of the word
    name:                  u8 length, text; numbered from 1

Segments are numbered from 1. A segment of length 0 does not exist. Each relocated word gets a segment's selector; here it
gets the segment's number, as in omf86.py.
"""
import json
import os
import struct
import sys

MAGIC = b'\x0a\xc7\xf2\xd3FASTLOAD_1'


def is_fastload(d):
    return d[:len(MAGIC)] == MAGIC


def parse(d):
    if not is_fastload(d):
        raise ValueError('not a FASTLOAD file')
    u16 = lambda o: struct.unpack_from('<H', d, o)[0]
    u32 = lambda o: struct.unpack_from('<I', d, o)[0]
    if not u16(0x12) or not u32(0x14) or not u16(0x18) or u16(0x40):
        raise ValueError('the kernel would refuse this header')
    segs = []
    for i in range(u16(0x12)):
        off, length, flags, _, name = struct.unpack_from('<IIBBH', d, u32(0x14) + 12 * i)
        if off + length > len(d):
            raise ValueError(f'segment {i + 1} runs past the end of the file')
        segs.append({'n': i + 1, 'offset': off, 'length': length, 'class': 'CODE' if flags & 1 else 'DATA', 'name': name})
    relocs = []
    for i in range(u32(0x38)):
        kind, to, unused, seg, at = struct.unpack_from('<BHHHH', d, u32(0x3c) + 9 * i)
        if kind != 1 or not 0 < to <= len(segs) or not 0 < seg <= len(segs):
            raise ValueError(f'bad relocation {i}')
        if at + 2 > segs[seg - 1]['length'] or not segs[to - 1]['length']:
            raise ValueError(f'relocation {i} is outside its segment, or refers to an empty one')
        relocs.append((to, seg, at))
    names, q, end = [], u32(0x4c), u32(0x4c) + u32(0x48)
    while q < end:
        names.append(d[q + 1:q + 1 + d[q]].decode('latin-1'))
        q += 1 + d[q]
    for s in segs:
        s['name'] = names[s['name'] - 1] if 0 < s['name'] <= len(names) else ''
    version = d[u32(0x54):u32(0x54) + u32(0x50)].decode('latin-1')
    start = {'cs': u16(0x18), 'ip': u16(0x1a), 'ss': u16(0x1c), 'sp': u16(0x1e), 'ds': u16(0x20), 'es': u16(0x22)}
    return segs, relocs, names, version, start


def load(d):
    """The segments with their relocations applied ({n: bytearray}), the segment list, the far-call targets and the start."""
    segs, relocs, names, version, start = parse(d)
    img = {s['n']: bytearray(d[s['offset']:s['offset'] + s['length']]) for s in segs}
    entries = set()
    for to, seg, at in relocs:
        b = img[seg]
        struct.pack_into('<H', b, at, to)
        if at >= 3 and b[at - 3] == 0x9a and segs[to - 1]['class'] == 'CODE':
            entries.add((to, struct.unpack_from('<H', b, at - 2)[0]))
    return img, segs, sorted(entries), start


def build(d, outdir):
    img, segs, entries, start = load(d)
    os.makedirs(os.path.join(outdir, 'seg'), exist_ok=True)
    for n, b in img.items():
        with open(os.path.join(outdir, 'seg', f'{n:03d}.bin'), 'wb') as f:
            f.write(b)
    segs = [dict(s, module=s['name'].rsplit('_', 1)[0]) for s in segs]
    with open(os.path.join(outdir, 'segments.json'), 'w') as f:
        json.dump({'segments': segs, 'entries': entries, 'start': start}, f, indent=0)
    return segs, entries


if __name__ == '__main__':
    with open(sys.argv[1], 'rb') as f:
        data = f.read()
    if len(sys.argv) > 2:
        s, e = build(data, sys.argv[2])
        print(f'{len(s)} segments written to {sys.argv[2]}; {len(e)} far-call entry points')
    else:
        s, r, m, v, st = parse(data)
        print(f'{v!r}: {len(s)} segments ({sum(1 for x in s if x["length"])} not empty), {len(r)} relocations, '
              f'{len(m)} names, start {st}')
        print(' '.join(f'{x["n"]}:{x["name"]}' for x in s if x['length']))
