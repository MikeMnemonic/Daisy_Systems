"""build.py: compile the Unix V7 commands in v7/ and bsd/ for DNIX 5.01, into root/USR/BIN.

    python build.py --watcom DIR [NAME ...]

DIR is an unpacked Open Watcom (only binnt64/wcc, wlib and wlink are used); nasm must be on the path. Without names all are made.

The V7 source is not changed on disk. What has to differ here is done on the way to the compiler:
- '\\n' in strings and characters becomes '\\r', because a line ends with 0D in DNIX;
- a name has 19 characters, not 14;
- PATCHES, below: a few things that today's compilers refuse, and the widths in ls.
The programs are "small model" ones: int and pointers have 16 bits and share one 64 KB segment, as on the PDP-11 that V7 was written for.
The linker makes a DOS program; fastload() writes it as a DNIX one (../fastload.py has the format).
egrep is written for yacc. V7's yacc is compiled too, and run in the emulator to translate it.
"""
import argparse
import os
import re
import struct
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
V7, BSD, SRC, OUT = (os.path.join(HERE, *d) for d in (('v7',), ('bsd',), ('src',), ('root', 'USR', 'BIN')))
EMU = os.path.join(HERE, '..', 'emu')
STACK = 4096
HEAP = {'ls': 24000, 'yacc': 2000, 'sed': 6000, 'egrep': 4000}      # for malloc and the arguments; 8000 for the others
COMMANDS = {n: [f'v7/src/cmd/{n}.c'] for n in
            'basename cal cat cb cmp comm echo ls rev split sum tail tee test tr uniq wc yes'.split()}
COMMANDS.update({n: [f'bsd/{n}.c'] for n in 'colrm expand gets head'.split()})
COMMANDS['sed'] = ['v7/src/cmd/sed/sed0.c', 'v7/src/cmd/sed/sed1.c']
COMMANDS['egrep'] = ['egrep.c']                                      # made by yacc
YACC = [f'v7/src/cmd/yacc/y{i}.c' for i in range(1, 5)]
LIB = [f'v7/src/libc/stdio/{n}.c' for n in ('data filbuf flsbuf fopen fprintf printf sprintf fputs puts setbuf findiop endopen fgetc rdwr rew '
                                            'fputc fgets gets strout freopen ungetc getchar putchar').split()]
LIB += [f'v7/src/libc/gen/{n}.c' for n in ('malloc qsort ctime ctype_ atoi strcmp strcpy strcat strlen strncmp strncpy strncat index '
                                           'rindex getenv perror errlst').split()] + ['src/doprnt.c']
PATCHES = {
    'ls.c': [('\tstruct { char dminor, dmajor;};\n', ''),            # a declaration of nothing
             ('char\tlname[15];', 'char\tlname[DIRSIZ+1];'), ('"%.14s\\n"', '"%.19s\\n"')],
    'egrep.y': [('int line 1;', 'int line = 1;'), ('int nxtchar 0;', 'int nxtchar = 0;'),       # the way before 1978
                ('execute(0);', 'execute((char *)0);')],
    'y1.c': [('error(s,a1) char *s; {', 'int error(char *s, ...) { int a1 = *(int *)(&s + 1);')],    # called with one argument or two
}


def newline(s):
    r"""\n in strings and character constants as \r. Comments are skipped, for they may hold a single quote."""
    def one(m):
        return m[0] if m[0][0] == '/' else re.sub(r'\\(.)', lambda e: '\\r' if e[1] == 'n' else e[0], m[0], flags=re.S)
    return re.sub(r'"(?:\\.|[^"\\\n])*"|\'(?:\\.|[^\'\\\n])+\'|/\*.*?\*/', one, s, flags=re.S)


class Build:
    def __init__(self, watcom, work):
        self.watcom, self.work = os.path.abspath(watcom), work
        os.makedirs(os.path.join(work, 'include', 'sys'))
        with open(os.path.join(V7, 'include', 'sys', 'param.h')) as f, open(os.path.join(work, 'include', 'sys', 'param.h'), 'w') as g:
            g.write(re.sub(r'(#define\s+DIRSIZ\s+)14', r'\g<1>19', f.read()))
        lib = [self.compile(n, 'lib_') for n in LIB]
        self.tool('wlib', '-q', '-n', 'v7.lib', *('+' + o for o in lib))

    def tool(self, name, *args):
        exe = name if name == 'nasm' else os.path.join(self.watcom, 'binnt64', name)
        r = subprocess.run([exe, *args], capture_output=True, text=True, cwd=self.work, env={**os.environ, 'WATCOM': self.watcom})
        if r.returncode or 'rror' in r.stdout:
            sys.exit(f'{name} {" ".join(args)}\n{r.stdout}{r.stderr}')

    def source(self, path):
        with open(path, encoding='latin-1', newline='') as f:
            s = f.read().replace('\r\n', '\n')
        for a, b in PATCHES.get(os.path.basename(path), []):
            assert s.count(a) == 1, (path, a)
            s = s.replace(a, b)
        return newline(s)

    def compile(self, name, prefix=''):
        path = os.path.join(self.work if '/' not in name else HERE, name)
        stem = prefix + os.path.basename(name)[:-2]
        with open(os.path.join(self.work, stem + '_.c'), 'w', encoding='latin-1', newline='\n') as f:
            f.write(self.source(path))
        self.tool('wcc', '-ms', '-2', '-ecc', '-s', '-zl', '-os', '-j', '-w0', '-zq', '-dDIRSIZ=19', '-dmain=unix_main',
                  *('-i' + d for d in (SRC, os.path.join(self.work, 'include'), os.path.dirname(path), os.path.join(V7, 'include'))),
                  f'-fo={stem}.obj', stem + '_.c')
        return stem + '.obj'

    def link(self, name, files):
        heap = HEAP.get(name, 8000)
        with open(os.path.join(SRC, 'start.asm')) as f:
            s = f.read()
        with open(os.path.join(HERE, '..', 'calls.tsv')) as f:
            table = {c[2]: c for c in (line.rstrip('\n').split('\t') for line in f)}
        with open(os.path.join(SRC, 'dnix.h')) as f:
            for n in re.findall(r'^CALL (\w+)', f.read(), re.M):     # the stubs, as Daisy's are
                c = table[n]
                s += f'\n global {n}\n{n}: mov ax, {int(c[0]) * 256 + int(c[1])}\n int 1fh\n retf {c[3]}\n'
        with open(os.path.join(self.work, 'start.asm'), 'w') as f:
            f.write(s)
        self.tool('nasm', '-f', 'obj', f'-dHEAP={heap}', f'-dSTACKSIZE={STACK}', 'start.asm', '-o', 'start.obj')
        objects = ['start.obj', self.compile('src/sys.c'), *(self.compile(f, name + '_') for f in files)]
        self.tool('wlink', 'format', 'dos', 'option', 'quiet,dosseg,map,nodefaultlibs', 'name', name + '.exe', 'file', ','.join(objects),
                  'library', 'v7.lib')
        return fastload(os.path.join(self.work, name + '.exe'), f"{name}: Unix V7, compiled for DNIX in 2026. NOT Daisy's".encode())

    def egrep(self):
        """Translate egrep.y with V7's yacc, on DNIX."""
        root = os.path.join(self.work, 'dnix')
        for d in ('W', 'USR/LIB', 'TMP'):
            os.makedirs(os.path.join(root, d))

        def put(path, data):
            with open(os.path.join(root, path), 'wb') as f:
                f.write(data)
        put('W/YACC', self.link('yacc', YACC))
        with open(os.path.join(V7, 'yaccpar'), 'rb') as f:
            put('USR/LIB/yaccpar', f.read().replace(b'\r\n', b'\n').replace(b'\n', b'\r'))
        y = self.source(os.path.join(V7, 'src', 'cmd', 'egrep.y')).replace('\n', '\r').encode('latin-1')
        put('W/EGREP.Y', y)
        r = subprocess.run([sys.executable, os.path.join(EMU, 'run.py'), '--root', root, '--dir', '/W', '/W/YACC', 'EGREP.Y'],
                           capture_output=True, text=True)
        if 'code 0' not in r.stderr:
            sys.exit(f'yacc: {r.stdout}{r.stderr}')
        with open(os.path.join(root, 'W', 'y.tab.c'), 'rb') as f, open(os.path.join(self.work, 'egrep.c'), 'wb') as g:
            g.write(f.read().replace(b'\r', b'\n'))


def fastload(exe, version):
    """A FASTLOAD_1X file with two segments, code and data, from a small-model DOS program."""
    with open(exe, 'rb') as f:
        d = f.read()
    last, pages, nrel, header, _, _, ss, sp, _, ip, cs = struct.unpack_from('<2x11H', d)
    image = bytearray(d[header * 16:pages * 512 - (512 - last if last else 0)])
    with open(exe[:-3] + 'map') as f:                                # where the data group starts; the stack pointer counts from the stack
        group = int(re.search(r'^_NULL .* (\w{4}):0000', f.read(), re.M)[1], 16)
    sp += (ss - group) * 16
    if cs or nrel or sp > 0xfff0:
        sys.exit(f'{exe}: code starts at {cs:x}, {nrel} relocations, {sp} bytes of data: cannot be converted')
    image += bytes(group * 16 + sp - len(image))
    segments = [bytes(image[:group * 16]), bytes(image[group * 16:])]
    names = b'\x04CODE\x04DATA'
    at, table = 0x58 + 24, b''
    for i, s in enumerate(segments):
        table += struct.pack('<IIBBH', at, len(s), 1 - i, 0, i + 1)
        at += len(s)
    h = bytearray(0x58)
    h[:15] = b'\x0a\xc7\xf2\xd3FASTLOAD_1X'                          # the X is also the header's size, 58h
    struct.pack_into('<HHIHHHHH', h, 0x10, 1, 2, 0x58, 1, ip, 2, sp, 2)
    struct.pack_into('<II', h, 0x38, 0, at)
    struct.pack_into('<IIII', h, 0x48, len(names), at, len(version), at + len(names))
    return bytes(h) + table + b''.join(segments) + names + version


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--watcom', required=True)
    p.add_argument('names', nargs='*')
    a = p.parse_args()
    os.makedirs(OUT, exist_ok=True)
    with tempfile.TemporaryDirectory() as work:
        b = Build(a.watcom, work)
        for name in a.names or sorted(COMMANDS):
            if name == 'egrep':
                b.egrep()
            program = b.link(name, COMMANDS[name])
            with open(os.path.join(OUT, name), 'wb') as f:
                f.write(program)
            print(f'{name:10}{len(program):7} bytes')


if __name__ == '__main__':
    main()
