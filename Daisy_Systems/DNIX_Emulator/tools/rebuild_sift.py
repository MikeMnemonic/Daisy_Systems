"""rebuild_sift.py: put back the sector that the only copy of SIFT 5.01 has lost.

    python rebuild_sift.py

Reads BIN/SIFT of UNK18 in Disk_Images/extracted, where 256 bytes from 5FA00h (391,680) are E5, and writes the whole file to
Disk_Images/extracted_joined. THESE 256 BYTES WERE NOT READ FROM A DISK. They are worked out, as follows.

The gap falls in SIFT's stand-ins for the routines of /SYSLIB/UTMISC.LIB. Each is 1Fh bytes of code that passes a call on, and takes
75 bytes of the file: the code, its fixups and two records of line numbers. They differ only in the routine's number, its place, the
line numbers, which go up by 4, and the number of argument bytes that it takes off the stack. The records around the gap leave room
for exactly four, routines 4 to 7. Their argument bytes are the same in every other 5.01 file with this table, SOM on the same disk
among them; that is checked here, as are the bytes on both sides of the gap, the neighbours and every record's checksum.
"""
import glob
import os
import re

DISKS = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'Disk_Images', 'extracted')
GAP, END = 0x5fa00, 0x5fb00
FIRST = 0x5f9e1                                                      # where routine 4's records start
SIZE = 75
ARGS = {4: 4, 5: 4, 6: 4, 7: 8}                                      # argument bytes of the lost routines
KEPT = {2: 6, 3: 6, 8: 6}                                            # and of three that are whole in SIFT
STUB = re.compile(rb'\x1e\x2e\x8e\x1e..\x55\x8b\xec\xb8..\x1e\x50\xb8(.)\0\x50\x9a....\xa3..\x5d\x1f\xca(.)\0', re.S)


def record(kind, body):
    r = bytes([kind]) + (len(body) + 1).to_bytes(2, 'little') + body
    return r + bytes([-sum(r) & 0xff])


def stub(n, args):
    """The four records of the stand-in for routine n."""
    def word(v):
        return v.to_bytes(2, 'little')
    seg, at, line = b'\x00\x80\xad', 0x40 + (n - 2) * 0x1f, 0x16 + (n - 2) * 4
    code = bytes.fromhex('1e2e8e1e0000558becb807001e50b8') + word(n) + bytes.fromhex('509a00000000a304005d1fca') + word(args)
    return (record(0x72, seg + word(at) + code) + record(0x9c, bytes.fromhex('c8155480be')) +
            record(0x94, seg + word(line) + word(at + 0x1f)) +
            record(0x94, seg + word(line + 2) + word(at + 0x28) + word(line + 3) + word(at + 0x39)))


def others():
    """For each other 5.01 file with the table: the argument bytes of routines 4 to 7."""
    for path in glob.glob(os.path.join(DISKS, '*DAISY1_*', '**', '*'), recursive=True):
        if os.path.isfile(path) and os.path.basename(path) != 'SIFT':
            with open(path, 'rb') as f:
                b = f.read()
            if b'/SYSLIB/UTMISC.LIB' in b:
                found = [(m[1][0], m[2][0]) for m in STUB.finditer(b)]
                for i, (n, _) in enumerate(found):
                    if [k for k, _ in found[i:i + 10]] == list(range(10)) and found[i:i + 4] == [(0, 8), (1, 2), (2, 6), (3, 6)]:
                        yield path, dict(found[i + 4:i + 8])


def main():
    source = glob.glob(os.path.join(DISKS, '*DAISY1__UNK18_*', 'BIN', 'SIFT'))[0]
    with open(source, 'rb') as f:
        b = bytearray(f.read())
    assert b[GAP:END] == b'\xe5' * (END - GAP)
    for n, args in KEPT.items():
        at = FIRST + (n - 4) * SIZE
        assert b[at:at + SIZE] == stub(n, args), f'routine {n} does not follow the pattern'
    votes = list(others())
    assert votes and all(v == ARGS for _, v in votes)
    new = b''.join(stub(n, args) for n, args in ARGS.items())
    assert new[:GAP - FIRST] == b[FIRST:GAP] and new[END - FIRST:] == b[END:FIRST + len(new)]
    b[GAP:END] = new[GAP - FIRST:END - FIRST]
    at = count = 0
    while at < len(b):
        size = 3 + int.from_bytes(b[at + 1:at + 3], 'little')
        assert size > 3 and sum(b[at:at + size]) & 0xff == 0, f'bad record at {at:#x}'
        at, count = at + size, count + 1
    assert at == len(b)
    out = os.path.join(DISKS + '_joined', os.path.relpath(source, DISKS))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'wb') as f:
        f.write(b)
    print(f'{len(votes)} other files agree on the argument bytes; {count} records, all checksums right\n{os.path.normpath(out)}')


if __name__ == '__main__':
    main()
