"""sif_for_405.py: put the name table of a SIFT 5.01 file in the order that the 4.05 simulator needs.

    python sif_for_405.py 1.SIF OUT.SIF

Both versions sort the table by name. Where several entries have the same name, 4.05 puts those without a number (FFFF) after the
others, and 5.01 puts them first, as if FFFF were -1. With 5.01's order the 4.05 simulator (DLS) runs, but cannot read a display format
(SIM E 71). This moves those entries to the end of their name and changes nothing else. It is for the numbered files, such as 1.SIF;
TREE.SIF needs no change. OUT.SIF may be the same file. Then run SOM 4.05 on the result: the files of SOM 5.01 do not suit DLS 4.05.

The table: the word at 24h of the file is the number of entries, the next four bytes say where they start, the word after that how long
they are. An entry has 22 bytes: the name (16, filled up with zeros), its number (a word) and two more words.
"""
import sys

ENTRY = 22


def convert(b):
    """The file with its entries in 4.05's order."""
    count, start, size = (int.from_bytes(b[i:j], 'little') for i, j in ((0x24, 0x26), (0x26, 0x2a), (0x2a, 0x2c)))
    end = start + size
    entries = [b[i:i + ENTRY] for i in range(start, end, ENTRY)]
    names = [e[:16] for e in entries]
    if b[:2] != b'\x11\0' or not count or size != count * ENTRY or end > len(b) or names != sorted(names):
        raise ValueError('not a numbered SIF file, such as 1.SIF')
    return b[:start] + b''.join(sorted(entries, key=lambda e: (e[:16], e[16:18] == b'\xff\xff'))) + b[end:]


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    with open(sys.argv[1], 'rb') as f:
        b = f.read()
    try:
        new = convert(b)
    except ValueError as e:
        sys.exit(f'{sys.argv[1]}: {e}')
    with open(sys.argv[2], 'wb') as f:
        f.write(new)
    print(f'{sys.argv[2]}:', 'already in order' if new == b else 'entries put in the order of 4.05')


if __name__ == '__main__':
    main()
