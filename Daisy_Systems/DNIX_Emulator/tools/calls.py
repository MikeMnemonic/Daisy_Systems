"""calls.py: DNIX 5.01's system calls, from the release disks.

    python calls.py            write ../calls.tsv (every call) and ../usage.tsv (who makes it)

A program calls DNIX through a stub: MOV AX, library * 256 + function; INT 1F; RETF n (n: bytes of
arguments). Some shared libraries set AH and AL separately, as Maestro's stubs do. Three sources:
  - the names: the public symbols of the stub libraries in the Processor Interface disk's TCAL.LNK (OMF record 0x90);
  - the handlers: the kernel's dispatch table, segment FIX_STR of MAESTRO2.SYS. Each entry is 8 bytes: handler offset and
    segment, bytes of arguments, object call (1 creates, 2 uses or deletes), the object's type, where its pointer is;
  - the use: the far calls into each program's stub libraries. A stub that nothing in the program calls is not counted.
"""
import collections
import glob
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
TOP = os.path.join(HERE, '..', '..')
sys.path[:0] = [os.path.join(TOP, 'Maestro_Emulator'), os.path.join(TOP, 'Maestro_Emulator', 'emu'), os.path.join(HERE, '..')]
import fastload  # noqa: E402
import names as maestro_names  # noqa: E402
import omf86  # noqa: E402

DISKS = os.path.join(TOP, 'Disk_Images', 'extracted')
STUB = re.compile(rb'(?:\xb8(?P<f>.)(?P<l>.)|\xb4(?P<l2>.)\xb0(?P<f2>.))\xcd\x1f(?:\xca..|\xcb)', re.S)


def number(m):
    return (m['l'] or m['l2'])[0], (m['f'] or m['f2'])[0]



LIBS = 9
COUNTS, STARTS = 0x6aa, 0x698            # in FIX_STR: the highest function and the table offset of each library


def read(pattern):
    with open(sorted(glob.glob(os.path.join(DISKS, pattern)))[0], 'rb') as f:
        return f.read()


def omf_image(d):
    """omf86.build without the files: the segments with their bases filled in, the segment list and their modules."""
    _, segs, data, fixups, _ = omf86.parse(d)
    img = {s['n']: bytearray(s['length']) for s in segs}
    for r in data:
        img[r['seg']][r['off']:r['off'] + len(r['bytes'])] = r['bytes']
    calls = collections.Counter()
    for f in fixups:
        at = f['rec']['off'] + f['at']
        b = img[f['rec']['seg']]
        struct.pack_into('<H', b, at, f['tdatum'])
        if at >= 3 and b[at - 3] == 0x9a:
            calls[(f['tdatum'], struct.unpack_from('<H', b, at - 2)[0])] += 1
    return img, segs, calls


def fast_image(d):
    segs, relocs, _, _, _ = fastload.parse(d)
    img = fastload.load(d)[0]
    calls = collections.Counter()
    for to, seg, at in relocs:
        if at >= 3 and img[seg][at - 3] == 0x9a:
            calls[(to, struct.unpack_from('<H', img[seg], at - 2)[0])] += 1
    return img, segs, calls


def public_names():
    """{(library, function): name} from the named stub libraries."""
    d = read('*DAISY1__UNK12*/USER/TCAL/OBJ/TCAL.LNK')
    names, segs, found, stubs = [], [], collections.defaultdict(list), {}
    for _, t, b in omf86.records(d):
        if t == 0x96:
            q = 0
            while q < len(b):
                names.append(b[q + 1:q + 1 + b[q]].decode('latin-1'))
                q += 1 + b[q]
        elif t == 0x98:
            q = 8 if b[0] >> 5 == 6 else 6 if b[0] >> 5 == 0 else 3
            segs.append(names[omf86.index(b, q)[0] - 1])
        elif t == 0x90:
            _, q = omf86.index(b, 0)
            s, q = omf86.index(b, q)
            q += 0 if s else 2
            while q < len(b):
                n = b[q + 1:q + 1 + b[q]].decode('latin-1')
                q += 1 + b[q]
                found[segs[s - 1] if s else ''].append((struct.unpack_from('<H', b, q)[0], n))
                _, q = omf86.index(b, q + 2)
        elif t == 0xa0:                                        # the stubs' code, to turn an offset into a call number
            s, q = omf86.index(b, 0)
            off = struct.unpack_from('<H', b, q)[0]
            for m in STUB.finditer(b, q + 2):
                stubs[(segs[s - 1], off + m.start() - q - 2)] = number(m)
    out = {}
    for lib, lst in found.items():
        for off, n in lst:
            if (lib, off) in stubs:
                out[stubs[(lib, off)]] = n
    return out


def kernel_table():
    img, segs, _ = omf_image(read('*DAISY1__UNK02*/MAESTRO2.SYS'))
    fix = next(img[s['n']] for s in segs if s['name'] == 'FIX_STR')
    table = {}
    for lib in range(LIBS):
        start = struct.unpack_from('<H', fix, STARTS + 2 * lib)[0]
        for fn in range(fix[COUNTS + lib] + 1):
            off, seg, n, kind, what, ptr = struct.unpack_from('<HHBBBB', fix, start + 8 * fn)
            table[(lib, fn)] = (re.sub(r'(__\d.*)?_CODE$', '', segs[seg - 1]['name']), off, n, kind, what, ptr)
    return table


def usage(image):
    img, _, calls = image
    out = collections.Counter()
    for n, b in img.items():
        for m in STUB.finditer(b):
            c = calls.get((n, m.start()))
            if c:
                out[number(m)] += c
    return out


PROGRAMS = {'DED': 'UNK10', 'CED': 'UNK16', 'CMAKER': 'UNK16', 'SMT': 'UNK16', 'DANCE': 'UNK00', 'DRINK': 'UNK00', 'SING': 'UNK00',
            'SPARC': 'UNK17', 'SIFT': 'UNK18', 'SOM': 'UNK18', 'FIG': 'UNK15', 'FSMC': 'UNK15', 'MINI': 'UNK15', 'PALVLA': 'UNK15',
            'VTR': 'UNK15', 'BACKUP': 'UNK09'}


def main():
    names, table = public_names(), kernel_table()
    files = {p: omf_image(read(f'*DAISY1__{d}__*/BIN/{p}')) for p, d in PROGRAMS.items()}
    libs, wants = {}, {}
    for f in sorted(glob.glob(os.path.join(DISKS, '*UNK*', 'SYSLIB', '*.LIB'))):
        with open(f, 'rb') as fh:
            d = fh.read()
        if os.path.basename(f) not in libs:
            try:
                if fastload.is_fastload(d):
                    libs[os.path.basename(f)] = fast_image(d)
                elif d[:1] == b'\x6e':                         # DBX, FORMS, PALETTE, UDIL ...: Intel object files, like the programs
                    libs[os.path.basename(f)] = omf_image(d)
            except (ValueError, IndexError) as e:                            # a damaged copy: another disk may have a good one
                print(os.path.relpath(f, DISKS), 'skipped:', e)
    files.update(libs)
    for p, (img, _, _) in files.items():
        wants[p] = sorted({m.decode() for b in img.values() for m in re.findall(rb'/SYSLIB/([A-Z0-9]+\.LIB)', bytes(b))} - {p})
    use = {p: usage(i) for p, i in files.items()}
    old = {n: c for c, n in maestro_names.NAMES.items()}
    with open(os.path.join(HERE, '..', 'calls.tsv'), 'w', newline='\n') as f:
        f.write('library\tfunction\tname\targument bytes\tkernel handler\tobject call\tobject type\tobject pointer at\t'
                'Maestro 4.05 call\tprograms that make it\tshared libraries that make it\n')
        for (lib, fn), (mod, off, n, kind, what, ptr) in sorted(table.items()):
            nm = names.get((lib, fn), '')
            o = old.get(nm)
            f.write('\t'.join([str(lib), str(fn), nm, str(n), f'{mod} {off:04x}', str(kind), str(what), str(ptr),
                               '%d/%d' % o if o else '', ' '.join(p for p in PROGRAMS if (lib, fn) in use[p]),
                               ' '.join(p for p in libs if (lib, fn) in use[p])]) + '\n')
    with open(os.path.join(HERE, '..', 'usage.tsv'), 'w', newline='\n') as f:
        f.write('file\tcalls used\tcalls linked\tshared libraries it names\tcalls used\n')
        for p, (img, _, _) in files.items():
            linked = {number(m) for b in img.values() for m in STUB.finditer(b)}
            f.write(f'{p}\t{len(use[p])}\t{len(linked)}\t{" ".join(wants[p])}\t'
                    + ' '.join(names.get(c, '%d/%d' % c) for c in sorted(use[p])) + '\n')
    print(len(table), 'calls in the kernel,', sum(c in names for c in table), 'named;', len(files), 'files read')
    for p in PROGRAMS:                                         # a program with every shared library it may load
        need, todo = set(), [p]
        while todo:
            for x in wants[todo.pop()]:
                if x not in need:
                    need.add(x)
                    todo += [x] if x in wants else []
        both = set(use[p]).union(*(use[x] for x in need if x in use))
        print(f'{p}: {len(use[p])} calls itself, {len(both)} with its {len(need)} libraries; not on the disks:',
              ' '.join(sorted(need - set(libs))) or 'none')
    return names, table, files, use, wants


if __name__ == '__main__':
    main()
