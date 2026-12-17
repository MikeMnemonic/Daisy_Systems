"""make_attributes.py: list each release file's directory record (date, mask, owner ...) in ../attributes.tsv.

    python make_attributes.py

The extracted files do not carry what a Daisy directory says about them besides the size. Maestro's SCAN shows it, so
disk.py reads it from this table. Fields of a 120-byte directory record (traced in Maestro's FSYSP3/FSYSP6 and SCAN's
listing, FUNCS_LBGR FLUINV 02fd): +8 owner, +0xa group, +0xb contiguous allocation factor, +0xe access mask and type
bits, +0x10 day, month, year - 1900, +0x14 hour, minute, +0x18 size.
"""
import glob
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
TOP = os.path.abspath(os.path.join(HERE, '..', '..', '..', '..'))
sys.path.insert(0, os.path.join(TOP, 'Atari_IC_Design', '14_Tools_and_Decoded_Outputs', 'Decoded_Drawings'))
sys.dont_write_bytecode = True
import daisydisk as K  # noqa: E402

IMAGES = os.path.join(TOP, 'Daisy_Systems', 'Disk_Images', 'images')


def walk(d, dirs, db, prefix, seen, out):
    q = K.block(d, db)
    for k, name in enumerate(K.names_at(d, q)):
        r = q + 512 * (1 + k // 4) + 120 * (k % 4)
        rec = d[r:r + 120]
        got = K.record(d, q, k) if name else None
        if not got:
            continue
        owner, group, caf = struct.unpack_from('<HBB', rec, 8)
        mask = struct.unpack_from('<H', rec, 0xe)[0]
        day, month, year, _, hour, minute = rec[0x10:0x16]
        out.append((prefix + name, f'{1900 + year:04}-{month:02}-{day:02} {hour:02}:{minute:02}', f'{mask:04x}',
                    owner, group, caf))
        if got[2]:
            chunks = [b for b in got[1] if b in dirs and b not in seen]
            for b in chunks:
                walk(d, dirs, b, prefix + name + '/', seen | set(chunks), out)


def main():
    rows = []
    for f in sorted(glob.glob(os.path.join(IMAGES, '**', '*.IMD'), recursive=True) +
                    glob.glob(os.path.join(IMAGES, '**', '*.imd'), recursive=True)):
        folder = os.path.splitext(os.path.relpath(f, IMAGES))[0].replace(os.sep, '__')
        d, _ = K.flatten(f)
        out = []
        dirs = K.directories(d)
        if K.ROOT in dirs:
            walk(d, dirs, K.ROOT, '', {K.ROOT}, out)
        rows += [(folder, *o) for o in out]
    rows = sorted(set(rows))
    with open(os.path.join(HERE, '..', 'attributes.tsv'), 'w', newline='\n') as t:
        t.write('image\tpath\tdate\tmask\towner\tgroup\tcaf\n')
        t.writelines('\t'.join(map(str, r)) + '\n' for r in rows)
    print(len(rows), 'records')


if __name__ == '__main__':
    main()
