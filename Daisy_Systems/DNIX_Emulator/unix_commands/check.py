"""check.py: run the commands in root/USR/BIN on DNIX and compare what they write with today's tools of the same names.

    python check.py

It needs a Unix-like set of tools for this computer (sh, wc, sed, grep ...); Git for Windows has one. Their files and output have LF as
the end of a line, DNIX's have CR; that is changed before the comparison. V7's sum counts blocks of 512 bytes. Where V7 writes the same in another layout (wc, uniq -c, sum)
only the spacing is left out. Commands that today's tools lack are compared with a text written here.
"""
import os
import re
import shutil
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'emu'))
import run  # noqa: E402

FRUIT = 'apple 10\napple 10\nbanana 7\ncherry\t300\n\ndate 4\ndate 4\ndate 4\nelder berry 12\nfig 9\n'
NUMBERS = ''.join(f'line {i} of the long file, with some text to fill it\n' for i in range(1, 301))
FILES = {'FRUIT': FRUIT, 'A': 'a\nb\nd\ne\n', 'B': 'b\nc\nd\nf\n', 'LONG': NUMBERS, 'EMPTY': '', 'TABS': 'a\tb\tc\nlonger one\tx\n\ty\n',
         'SCRIPT': 's/a/A/g\n/^$/d\n$a\\\nthe end\n'}

# name, arguments, what to type (or None), how to compare: '' exactly, 's' without spacing; another command for today's tools, if it differs
SAME = [
    ('basename', ['/USER/ME/FILE.C', '.C'], None, ''), ('basename', ['x'], None, ''),
    ('cat', ['FRUIT', 'A'], None, ''), ('cat', ['-', 'A'], 'typed\n', ''), ('cat', [], 'typed\nmore\n', ''), ('cat', ['EMPTY'], None, ''),
    ('cmp', ['A', 'B'], None, 's', "echo 'A B differ: char 1, line 1'"), ('cmp', ['A', 'A'], None, ''),
    ('cmp', ['-l', 'A', 'B'], None, 's'),
    ('comm', ['A', 'B'], None, ''), ('comm', ['-12', 'A', 'B'], None, ''), ('comm', ['-3', 'A', 'B'], None, ''),
    ('echo', ['hello', 'there'], None, ''), ('echo', ['-n', 'no end'], None, ''),
    ('egrep', ['an|ch', 'FRUIT'], None, '', "grep -E 'an|ch' FRUIT"), ('egrep', ['^(apple|date) [0-9]+$', 'FRUIT'], None, '', "grep -E '^(apple|date) [0-9]+$' FRUIT"),
    ('egrep', ['-n', 'r.*r', 'FRUIT'], None, '', "grep -E -n 'r.*r' FRUIT"), ('egrep', ['-v', 'a', 'FRUIT'], None, '', 'grep -E -v a FRUIT'),
    ('egrep', ['-c', '1[0-9]?', 'LONG'], None, '', "grep -E -c '1[0-9]?' LONG"), ('egrep', ['-l', 'fig', 'A', 'FRUIT'], None, '', 'grep -E -l fig A FRUIT'),
    ('egrep', ['b', 'A', 'B'], None, '', 'grep -E b A B'), ('egrep', ['b+'], 'abba\nnone\n', '', "grep -E 'b+'"), ('egrep', ['[^a-e ]9$', 'FRUIT'], None, '', "grep -E '[^a-e ]9$' FRUIT"),
    ('expand', ['TABS'], None, ''), ('expand', ['-4', 'TABS'], None, ''),
    ('head', ['FRUIT'], None, ''), ('head', ['-3', 'FRUIT'], None, '', 'head -n 3 FRUIT'), ('head', ['-2', 'A', 'B'], None, '', 'head -n 2 A B'),
    ('head', ['-1'], 'one\ntwo\n', '', 'head -n 1'),
    ('rev', ['FRUIT'], None, '', "perl -pe 'chomp; $_ = reverse($_).\"\\n\"' FRUIT"),
    ('sed', ['s/a/X/', 'FRUIT'], None, ''), ('sed', ['-n', '2,4p', 'FRUIT'], None, ''), ('sed', ['/date/d', 'FRUIT'], None, ''),
    ('sed', ['s/\\([a-z]*\\) \\([0-9]*\\)/\\2=\\1/', 'FRUIT'], None, ''), ('sed', ['-e', 'y/abc/ABC/', '-e', '3q', 'FRUIT'], None, ''),
    ('sed', ['-f', 'SCRIPT', 'FRUIT'], None, ''), ('sed', ['-n', '$=', 'LONG'], None, ''), ('sed', ['$!N;s/\\n/ + /', 'A'], None, ''),
    ('sed', ['G', 'A'], None, ''), ('sed', ['s/b*$/-/', 'A'], None, ''), ('sed', ['-n', '/banana/,/^$/p', 'FRUIT'], None, ''),
    ('sum', ['LONG'], None, 's', "tr '\\\\n' '\\\\r' < LONG | sum -r | (read a b; echo $a $(( ($(wc -c < LONG) + 511) / 512 )))"),
    ('tail', ['-3', 'LONG'], None, '', 'tail -n 3 LONG'), ('tail', ['LONG'], None, ''), ('tail', ['-20c', 'LONG'], None, '', 'tail -c 20 LONG'),
    ('tail', ['+298', 'LONG'], None, '', 'tail -n +298 LONG'), ('tail', ['-2'], 'one\ntwo\nthree\n', '', 'tail -n 2'),
    ('tail', ['-3r', 'FRUIT'], None, '', 'tail -n 3 FRUIT | tac'),
    ('tr', ['a-z', 'A-Z'], FRUIT, ''), ('tr', ['-d', '0-9'], FRUIT, ''), ('tr', ['-s', 'p', 'p'], FRUIT, ''), ('tr', ['-cd', 'a-z'], FRUIT, ''),
    ('uniq', ['FRUIT'], None, ''), ('uniq', ['-c', 'FRUIT'], None, 's'), ('uniq', ['-d', 'FRUIT'], None, ''), ('uniq', ['-u', 'FRUIT'], None, ''),
    ('wc', ['FRUIT'], None, 's'), ('wc', ['FRUIT', 'LONG', 'EMPTY'], None, 's'), ('wc', ['-l', 'LONG'], None, 's'), ('wc', [], 'a b\n', 's'),
]
JAN = '   January 1984\n S  M Tu  W Th  F  S\n 1  2  3  4  5  6  7\n 8  9 10 11 12 13 14\n15 16 17 18 19 20 21\n22 23 24 25 26 27 28\n29 30 31\n\n'
TEXT = [                                                             # what today's tools have in another form or not at all
    ('cal', ['1', '1984'], None, JAN),
    ('cal', ['9', '1752'], None, '   September 1752\n S  M Tu  W Th  F  S\n       1  2 14 15 16\n17 18 19 20 21 22 23\n24 25 26 27 28 29 30\n\n\n\n'),
    ('colrm', ['3', '5'], 'abcdefgh\nab\n', 'abfgh\nab\n'), ('colrm', ['3'], 'abcdefgh\nab\n', 'ab\nab\n'),
    ('gets', ['default'], 'typed\n', 'typed\n'), ('gets', ['default'], '', 'default\n'),
    ('cb', [], 'main(){int i;if(i==0){i=1;}\nelse i=2;\n}\n', 'main(){\n\tint i;\n\tif(i==0){\n\t\ti=1;\n\t}\n\telse i=2;\n}\n'),
]
TESTS = [('-f A', 0), ('-d A', 1), ('-d /BIN', 0), ('-s EMPTY', 1), ('-s A', 0), ('-r NONE', 1), ('-r A', 0), ('-w A', 0), ('-w /BIN/MINI', 1),
         ('a = a', 0), ('a != a', 1), ('5 -gt 3', 0), ('-5 -lt 3', 0), ('3 -eq 4', 1), ('! -f NONE', 0), ('-f A -a -f B', 0),
         ('-f A -a -f NONE', 1), ('-f NONE -o -f B', 0), ('( a = b ) -o x', 0), ('-n x', 0), ('-z x', 1), ('-l abc -eq 3', 0), ('', 1)]
LIMIT = 50_000_000                                                   # instructions: far more than any of these needs
bad = 0


def check(what, got, want):
    global bad
    bad += got != want
    print('same     ' if got == want else 'DIFFERENT', what, flush=True)
    if got != want:
        print(f'    DNIX: {got!r}'[:600], f'    here: {want!r}'[:600], sep='\n')


def main():
    sh = shutil.which('sh') or sys.exit('no sh on this computer')
    with tempfile.TemporaryDirectory() as top:
        root, here = os.path.join(top, 'dnix'), os.path.join(top, 'here')
        os.makedirs(os.path.join(root, 'W'))
        os.mkdir(here)
        for name, text in FILES.items():
            for path, end in ((os.path.join(root, 'W'), b'\r'), (here, b'\n')):
                with open(os.path.join(path, name), 'wb') as f:
                    f.write(text.encode().replace(b'\n', end))

        def dnix(name, args, typed=None):
            said = []
            try:
                code, d = run.run(root, '/USR/BIN/' + name, args, '/W', out=said.append, stdin=(typed or '').encode().replace(b'\n', b'\r'),
                                  limit=LIMIT)
            except (run.NotDone, run.CPUError) as e:
                return f'{b"".join(said)[:200]} {e}', None
            return b''.join(said).replace(b'\r', b'\n').decode('latin-1'), code
        for name, args, typed, how, *other in SAME:
            got = dnix(name, args, typed)[0]
            command = other[0] if other else ' '.join("'" + a + "'" for a in (name, *args))
            want = subprocess.run([sh, '-c', command], input=(typed or '').encode(), stdout=subprocess.PIPE, cwd=here,
                                  env={**os.environ, 'LC_ALL': 'C'}).stdout.decode('latin-1')
            if how == 's':
                got, want = (re.sub(r'[ \t]+', ' ', re.sub(r'(?m)^[ \t]+|[ \t]+$', '', t)) for t in (got, want))
            check(' '.join((name, *args)), got, want)
        for name, args, typed, want in TEXT:
            check(' '.join((name, *args)), dnix(name, args, typed)[0], want)
        for args, want in TESTS:
            check('test ' + args, dnix('test', args.split())[1], want)
        for args, want in ((['A'], 0), (['b', 'A'], 0), (['zz', 'A'], 1)):
            if len(args) == 2:
                check('the exit code of egrep ' + ' '.join(args), dnix('egrep', args)[1], want)
        check('ls', dnix('ls', [])[0], ''.join(n + '\n' for n in sorted(FILES)))
        sizes = re.findall(r'(\d+) \w{3} [ \d]\d [\d: ]{5} (\w+)', dnix('ls', ['-l'])[0])
        check('ls -l: the sizes', sizes, [(str(len(FILES[n])), n) for n in sorted(FILES)])
        dnix('split', ['-100', 'LONG', 'part'])
        parts = [open(os.path.join(root, 'W', 'part' + s), 'rb').read().replace(b'\r', b'\n').decode() for s in ('aa', 'ab', 'ac')]
        check('split -100 LONG', parts, [''.join(NUMBERS.splitlines(True)[i:i + 100]) for i in (0, 100, 200)])
        check('tee: the output', dnix('tee', ['COPY'], FRUIT)[0], FRUIT)
        check('tee: the file', open(os.path.join(root, 'W', 'COPY'), 'rb').read(), FRUIT.encode().replace(b'\n', b'\r'))
        keys = r'cat LONG >> LONG\rcat A | tr a-z A-Z | cat > C\rhead -3 < A > D\r'
        code, d = run.run(root, 'sh', [], '/W', out=lambda b: None, screen=True, keys=run.unescape(keys), limit=200_000_000)
        check('cat LONG >> LONG in the shell leaves it as it was', os.path.getsize(os.path.join(root, 'W', 'LONG')), len(NUMBERS))
        check('cat A | tr a-z A-Z | cat > C', open(os.path.join(root, 'W', 'C'), 'rb').read(), b'A\rB\rD\rE\r')
        check('head -3 < A > D', open(os.path.join(root, 'W', 'D'), 'rb').read(), b'a\rb\rd\r')
    print(f'{bad} different')
    sys.exit(bool(bad))


if __name__ == '__main__':
    main()
