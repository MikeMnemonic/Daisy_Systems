"""makelib.py: build a DED component library from the symbols stored in drawings.

    python makelib.py OUT.LIB DRAWING [DRAWING ...]

Every drawing carries a copy of each symbol it uses (its library segments; Decoded_Drawings/dwgfile.py). A
library entry holds the same bytes: SBOX read from FSM_LIB.REV2 appears verbatim in a drawing DED saved after
placing it. So a library can be rebuilt from the drawings that used it.

The layout, as DED reads it (LBUUT0 01e9 reads the 32-byte header, LBUFND walks the directory, LBUUT0 087a reads
a symbol), with FSM_LIB.REV2 as the model:

  header, 32 bytes at 0:
    +0  0x20, +1  0x01, +2  directory entry size (0x20), +3  number of directory slots
    +5  u32 end of the directory (0x20 + slots * 0x20)
    +9  u32 lowest symbol offset, +13 u32 end of the symbol data (the file size)
    +17 u32 not used when reading (0x54E in FSM_LIB.REV2; written as 0 here)
  directory, 32-byte entries from 0x20:
    +0  name length, +1 name (15 bytes), +0x10 u32 offset, +0x14 u16 size, +0x1A flags (bit 0: deleted)
  symbols: each starts at its entry's offset + 1 (LBUUT0 087a reads offset + 1, size bytes).

A symbol used by several drawings must have the same bytes in each; otherwise the build stops.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, *['..'] * 4, 'Atari_IC_Design', '14_Tools_and_Decoded_Outputs',
                                'Decoded_Drawings'))
import dwgfile  # noqa: E402
import dwgrender  # noqa: E402


def gather(paths):
    syms = {}
    for p in paths:
        d = dwgrender.unwrap(open(p, 'rb').read())
        for name, body in dwgfile.symbols(d).items():
            if name in syms and syms[name][0] != body:
                raise SystemExit(f'{name}: different bytes in {syms[name][1]} and {p}')
            syms.setdefault(name, (body, p))
    return {n: b for n, (b, _) in syms.items()}


def build(syms):
    names = sorted(syms)
    slots = max(len(names), 1)
    if slots > 255:
        raise SystemExit('too many symbols for one directory')
    dir_end = 0x20 + 0x20 * slots
    data = bytearray(b'\0')                 # the byte at dir_end: the first symbol starts one after its offset
    entries = bytearray()
    for n in names:
        body = syms[n]
        off = dir_end + len(data) - 1        # stored offset = start - 1
        data += body
        nm = n.encode('latin-1')[:15]
        entries += bytes([len(nm)]) + nm.ljust(15, b'\0') + struct.pack('<IH', off, len(body)) + bytes(10)
    entries = entries.ljust(0x20 * slots, b'\0')
    end = dir_end + len(data)
    header = bytes([0x20, 0x01, 0x20, slots, 0]) + struct.pack('<IIII', dir_end, dir_end, end, 0)
    header = header.ljust(0x20, b'\0')
    return header + entries + data


def main():
    if len(sys.argv) < 3:
        raise SystemExit(__doc__)
    syms = gather(sys.argv[2:])
    lib = build(syms)
    with open(sys.argv[1] + '.tmp', 'wb') as f:
        f.write(lib)
    os.replace(sys.argv[1] + '.tmp', sys.argv[1])
    print(f'{sys.argv[1]}: {len(syms)} symbols, {len(lib)} bytes: {" ".join(sorted(syms))}')


if __name__ == '__main__':
    main()
