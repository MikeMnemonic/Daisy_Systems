"""run.py: run a DNIX 5.01 program.

    python run.py --root DIR [--dir /FOLDER] [--env NAME=VALUE] [--trace] MINI PLA_OUT TO PLA_MIN
    python run.py --root DIR [--dir /FOLDER] [--env NAME=VALUE] --screen PICTURE.png [--keys KEYS] DED 1

PROGRAM is a name in /BIN of the release disks, or a path (/BIN/MINI). --root is the folder that stands for DNIX's '/': the only
place the program can write. --screen runs the program on the workstation's screen, drawn by DNIX's own screen manager, until it
ends or waits for a key, and saves the picture. --keys are the keys to type first, with escapes: \\r is RETURN, \\x96 MARK, \\x97 PLACE,
\\x95 SELECT; after \\x8e the arrows (\\xd7 up, \\xdc right, \\xdf down, \\xda left) move the cursor (../DNIX_CALLS.md, "The screen").
dnix_live.py does the same in a window, for typing.
"""
import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from dnix import DNIX, Exit, NeedsKey, NotDone  # noqa: E402
from pcpu import PCPU, ProtectedMemory  # noqa: E402
from screen import key  # noqa: E402
from ucpu import CPUError, CS  # noqa: E402

SLICE = 5_000_000


def unescape(keys):
    """The keys of --keys: text in which \\r is RETURN and \\x96 the key with code 96h."""
    return keys.encode('latin-1').decode('unicode_escape').encode('latin-1')


def run(root, program, args, cwd='/', env=(), limit=20_000_000_000, screen=False, keys=b'', **kw):
    """Run a program to its end. Returns (exit code, or None if it waits for a key, DNIX); raises NotDone or CPUError if it cannot go on.
    keys: the codes of the keys to type, or a function that is given the screen and returns the keyboard's next record or None."""
    cpu = PCPU(ProtectedMemory())
    d = DNIX(cpu, root, cwd, **kw)
    found = d.find(d.resolve(program if '/' in program else '/BIN/' + program, d.cwd))
    if not found:
        raise SystemExit(f'{program} is not in the root folder or on the disks')
    if screen:
        d.use_screen()
        if callable(keys):
            d.screen.next_key = lambda: keys(d.screen)
        else:
            records = map(key, keys)
            d.screen.next_key = lambda: next(records, None)
    env = list(env)
    if os.path.basename(program) == 'sh':                     # what LOGIN gives the shell, from /ETC/PASSWD
        have = [e.split('=')[0] for e in env]
        if not d.find('/TMP'):                                # it keeps here-documents there
            os.mkdir(os.path.join(root, 'TMP'))
        env += [e for e in ('HOME=/USER/SUPER', 'SHELL=/BIN/sh') if e.split('=')[0] not in have]
    try:
        d.start(found[0], list(args), env)
        while cpu.count < limit:
            cpu.run(SLICE)
        raise NotDone(f'stopped after {limit} instructions at {d.where(cpu.s[CS], cpu.ip)}')
    except Exit as e:
        return e.code, d
    except NeedsKey:
        return None, d
    except CPUError as e:
        raise CPUError(f'{e} in {d.where(cpu.s[CS], cpu.ip)}') from None
    finally:
        d.close()


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--root', required=True)
    p.add_argument('--dir', default='/')
    p.add_argument('--env', action='append', default=[], metavar='NAME=VALUE',
                   help='an environment variable, e.g. PROFILE=/USER/ME, the folder that holds your PROFILE')
    p.add_argument('--trace', action='store_true', help='print every system call on the error output')
    p.add_argument('--screen', metavar='PICTURE.png', help='run on the screen and save its picture at the end')
    p.add_argument('--keys', default='', help='the keys to type, with --screen')
    p.add_argument('program')
    p.add_argument('args', nargs=argparse.REMAINDER)
    a = p.parse_args()

    def out(b):
        sys.stdout.write(b.decode('latin-1').replace('\r\n', '\n').replace('\r', '\n'))
        sys.stdout.flush()
    keys = unescape(a.keys)
    if keys and not a.screen:
        p.error('--keys needs --screen')
    trace = (lambda s: print(s, file=sys.stderr, flush=True)) if a.trace else None
    try:
        code, d = run(a.root, a.program, a.args, a.dir, a.env, out=out, trace=trace, screen=bool(a.screen), keys=keys)
    except (NotDone, CPUError) as e:
        sys.exit(f'\n{e}')
    how = 'waits for a key' if code is None else f'ended with code {code}'
    if a.screen:
        how += '; {} x {} pixels saved in {}'.format(*d.screen.picture(a.screen), a.screen)
    elif d.banner.strip():
        print(f'\n[banner: {d.banner.decode("latin-1").strip()}]', file=sys.stderr)
    print(f'[{a.program} {how}; {sum(d.made.values())} system calls]', file=sys.stderr)
    sys.exit(0 if code in (None, 0, 2) else 1)


if __name__ == '__main__':
    main()
