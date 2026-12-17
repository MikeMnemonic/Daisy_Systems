"""disk.py: the sandbox disk Maestro's command shell works on (shell.py, maestro_live.py).

    python disk.py [--disk DIR] [--reset]        build the disk (or rebuild it) and say what is on it

The disk is an ordinary folder on this computer, by default %LOCALAPPDATA%\\DaisyMaestro\\disk, outside the archive.
It is filled once, as Daisy's release letter describes installing a system (COPY /FLOPPY TO / (DE,B)): the Maestro boot
floppy, OS disk 3, the ten Design Engineering floppies, the 4.10.00 update's /PROJECT and /SYSERR, then the settings and
drawings of emu/root. Later floppies replace files of the same name.

Every floppy image of the archive also shows, read-only, under /FLOPPIES/<name>, and /FLOPPY is the one "inserted".
They are read straight from Disk_Images/extracted and never written.

Nothing outside these folders can be reached: a path component that is not a plain Daisy name is refused, and the
resolved file must lie inside the disk or inside a floppy's folder.
"""
import argparse
import datetime
import json
import os
import re
import shutil
import stat
import time

HERE = os.path.dirname(os.path.abspath(__file__))
RELEASE = os.path.abspath(os.path.join(HERE, '..', '..', 'Disk_Images', 'extracted'))
WORKING = os.path.join(HERE, 'root')
MARKER = '.daisy_maestro_disk'
ATTRIBUTES = '.daisy_attributes'            # masks and owners of the disk's files, where they are not the usual ones
MARKER_TEXT = 'This folder is a sandbox disk made by disk.py; disk.py --reset may delete it.\n'
REFUSED = '?refused?'                       # not a legal Windows name, so nothing can be made or found there
INSTALL = (['Daisy_bitpile__DAISY_SY__OS_1__BOOT_405', 'Daisy_bitpile__DAISY_SY__OS_3__286_DISK3'] +
           [f'Daisy_bitpile__DAISY1__DESENG{i:02}' for i in range(1, 10)] +
           ['Daisy_bitpile__DAISY1__DESENG10__REL_4510.10', 'Daisy_bitpile__DAISY1__UNK04__FL6'])
RESERVED = {'CON', 'PRN', 'AUX', 'NUL', *(f'COM{i}' for i in range(10)), *(f'LPT{i}' for i in range(10))}


def default_disk():
    base = os.environ.get('LOCALAPPDATA') or os.path.join(os.path.expanduser('~'), '.local', 'share')
    return os.path.join(base, 'DaisyMaestro', 'disk')


def short_names():
    """{short name: folder} for the floppy images: DESENG05, OS_1, FL6, BASIC_5_01_00.4 ... Daisy names have at most
    19 characters; a name already taken gets the number of its image (UNK05), then a digit."""
    out = {}
    for folder in sorted(os.listdir(RELEASE)) if os.path.isdir(RELEASE) else []:
        parts = [p for p in folder.split('__') if p]
        group, name = parts[0], parts[-1]
        if 'DESENG' in folder:
            name = next(p for p in parts if p.startswith('DESENG'))
        elif 'OS_1' in parts:
            name = 'OS_1'
        elif 'OS_3' in parts:
            name = 'OS_3'
        elif len(parts) > 2 and re.match(r'UNK\d+', parts[2]):
            name = parts[2][:5]
        elif group == 'Daisy_bitpile' and len(parts) > 2:
            name = parts[2]
        name = name.upper().removeprefix('DAISY_')
        if parts[1:2] == ['DAISY1_try1']:
            name = 'TRY1_' + name
        name = re.sub(r'[^A-Z0-9_.$#@-]', '_', name)[:19]
        base, k = name, 2
        while name in out:
            name = f'{base[:17]}_{k}'
            k += 1
        out[name] = os.path.join(RELEASE, folder)
    return out


def release_attributes():
    """{image folder: {PATH: (date, mask, owner, group, caf)}} from attributes.tsv (tools/make_attributes.py)."""
    out = {}
    path = os.path.join(HERE, 'attributes.tsv')
    if os.path.isfile(path):
        with open(path, encoding='ascii') as f:
            next(f)
            for line in f:
                image, name, date, mask, owner, group, caf = line.rstrip('\n').split('\t')
                out.setdefault(image, {})[name.upper()] = (datetime.datetime.strptime(date, '%Y-%m-%d %H:%M'),
                                                           int(mask, 16), int(owner), int(group), int(caf))
    return out


EPOCH = datetime.datetime(1970, 1, 1)


def to_mtime(date):
    """A local date and time -> a file time. The C library cannot convert dates before 1971; Daisy's disks have
    some of 1900, written by machines whose clock was not set."""
    if date.year > 1970:
        return time.mktime(date.timetuple())
    return (date - EPOCH).total_seconds() + time.timezone


def from_mtime(t):
    if t > 366 * 86400:
        return datetime.datetime.fromtimestamp(t)
    return EPOCH + datetime.timedelta(seconds=t - time.timezone)


def legal(name):
    """Is this one path component a plain Daisy name? (Never '.', '..', a drive, a stream or a Windows device.)"""
    return (0 < len(name) <= 19 and re.fullmatch(r'[A-Za-z0-9_.$&~#@+-]+', name) is not None
            and name.strip('.') == name and name.split('.')[0].upper() not in RESERVED)


class Disk:
    def __init__(self, folder=None):
        self.folder = os.path.abspath(folder or default_disk())
        self.floppies = short_names()
        self.release = release_attributes()
        self.attributes = {}
        self.load_attributes()
        self.inserted = 'OS_1' if 'OS_1' in self.floppies else next(iter(self.floppies), None)

    # ---- building ---------------------------------------------------------------------------------------------------
    def exists(self):
        return os.path.isfile(os.path.join(self.folder, MARKER))

    def build(self, log=print):
        if os.path.isdir(self.folder) and os.listdir(self.folder) and not self.exists():
            raise SystemExit(f'{self.folder} is not empty and was not made by disk.py; choose another --disk')
        if self.folder.startswith(os.path.abspath(os.path.join(HERE, '..', '..')) + os.sep):
            raise SystemExit('the sandbox disk must be outside the archive')
        os.makedirs(self.folder, exist_ok=True)
        with open(os.path.join(self.folder, MARKER), 'w') as f:
            f.write(MARKER_TEXT)
        self.attributes = {}
        n = 0
        for name in INSTALL:
            src = os.path.join(RELEASE, name)
            if not os.path.isdir(src):
                log(f'note: {name} is not in the archive; skipped')
                continue
            n += self._merge(src)
        n += self._merge(WORKING)
        for d in ('TEMP', 'USER', 'FLOPPY', 'FLOPPIES'):
            os.makedirs(os.path.join(self.folder, d), exist_ok=True)
        self.save_attributes()
        log(f'built the sandbox disk {self.folder} ({n} files copied)')

    def _merge(self, src):
        n = 0
        known = self.release.get(os.path.basename(src), {})
        for d, dirs, files in os.walk(src):
            rel = os.path.relpath(d, src)
            to = self._under(self.folder, [] if rel == '.' else rel.split(os.sep))
            os.makedirs(to, exist_ok=True)
            for f in files:
                at = self._under(to, [f])
                shutil.copyfile(os.path.join(d, f), at)
                os.chmod(at, stat.S_IREAD | stat.S_IWRITE)
                a = known.get(os.path.relpath(os.path.join(d, f), src).replace(os.sep, '/').upper())
                if a:
                    os.utime(at, (to_mtime(a[0]),) * 2)
                    self.set_attributes(at, *a[1:])
                else:
                    self.forget(at)
                n += 1
        return n

    def reset(self, log=print):
        if os.path.isdir(self.folder) and os.listdir(self.folder):
            if not self.exists():
                raise SystemExit(f'{self.folder} was not made by disk.py; not deleted')
            shutil.rmtree(self.folder)
        self.build(log)

    # ---- paths ------------------------------------------------------------------------------------------------------
    @staticmethod
    def _under(path, parts):
        for part in parts:
            want, found = part.upper(), None
            if os.path.isdir(path):
                found = next((e for e in os.listdir(path) if e.upper() == want), None)
            path = os.path.join(path, found or want)
        return path

    def host(self, parts):
        """Daisy path components -> a file on this computer. A refused path gives a name that cannot exist."""
        if not all(legal(p) for p in parts):
            return os.path.join(self.folder, REFUSED)
        up = [p.upper() for p in parts]
        if up[:1] == ['FLOPPY'] and self.inserted:
            return self._under(self.floppies[self.inserted], parts[1:])
        if up[:1] == ['FLOPPIES'] and len(up) > 1:
            base = self.floppies.get(up[1])
            return self._under(base, parts[2:]) if base else os.path.join(self.folder, 'FLOPPIES', REFUSED)
        return self._under(self.folder, parts)

    @staticmethod
    def _within(host, base):
        host, base = (os.path.normcase(os.path.realpath(p)) for p in (host, base))
        return host == base or host.startswith(base.rstrip(os.sep) + os.sep)

    def readable(self, host):
        return REFUSED not in host and (self._within(host, self.folder) or
                                        any(self._within(host, f) for f in self.floppies.values()))

    def writable(self, host):
        """Files and folders inside the disk may be changed; not the disk's root, its marker, /FLOPPY or /FLOPPIES."""
        if REFUSED in host or not self._within(host, self.folder):
            return False
        rel = os.path.relpath(os.path.realpath(host), os.path.realpath(self.folder)).upper()
        return rel not in ('.', MARKER.upper(), ATTRIBUTES.upper(), 'FLOPPY', 'FLOPPIES') and \
            not rel.startswith(('FLOPPY' + os.sep, 'FLOPPIES' + os.sep))

    def entries(self, host):
        """A directory's entries in order: [(name, host path, is directory)]."""
        if os.path.normcase(host) == os.path.normcase(os.path.join(self.folder, 'FLOPPIES')):
            return [(n, p, True) for n, p in sorted(self.floppies.items())]
        out = []
        for e in sorted(os.listdir(host), key=str.upper):
            if e not in (MARKER, ATTRIBUTES) and legal(e):
                p = os.path.join(host, e)
                out.append((e.upper(), p, os.path.isdir(p)))
        return out

    # ---- what a directory record says of a file, besides its size -----------------------------------------------------
    # The date is the file's own. The mask (owner, group and world: erase 8, write 4, read 2), owner, group and
    # allocation factor of a file on the disk are kept in ATTRIBUTES when they are not USUAL. They are shown, as SCAN
    # does, and can be changed, but not enforced: there is one user here.
    USUAL = (0x0fee, 0, 0, 6)

    def load_attributes(self):
        try:
            with open(os.path.join(self.folder, ATTRIBUTES), encoding='utf-8') as f:
                self.attributes = {k: tuple(v) for k, v in json.load(f).items()}
        except (OSError, ValueError, AttributeError, TypeError):
            self.attributes = {}

    def save_attributes(self):
        with open(os.path.join(self.folder, ATTRIBUTES), 'w', encoding='utf-8') as f:
            json.dump(self.attributes, f, indent=0, sort_keys=True)

    def key(self, host):
        return os.path.relpath(host, self.folder).replace(os.sep, '/').upper()

    def set_attributes(self, host, *values):
        values = (values[0] & 0x7fff, *values[1:])
        if values == self.USUAL:
            self.attributes.pop(self.key(host), None)
        else:
            self.attributes[self.key(host)] = values

    def forget(self, host):
        """The file or directory is gone (or new): drop what was kept of it and of all in it."""
        k = self.key(host)
        for x in [x for x in self.attributes if x == k or x.startswith(k + '/')]:
            del self.attributes[x]

    def moved(self, old, new):
        a, b = self.key(old), self.key(new)
        for x in [x for x in self.attributes if x == a or x.startswith(a + '/')]:
            self.attributes[b + x[len(a):]] = self.attributes.pop(x)

    def describe(self, host):
        """(date, mask, owner, group, allocation factor) of a file or directory."""
        for folder in self.floppies.values():
            if self._within(host, folder):
                rel = os.path.relpath(host, folder).replace(os.sep, '/').upper()
                known = self.release.get(os.path.basename(folder), {}).get(rel)
                if known:
                    return known
                break
        date = from_mtime(os.path.getmtime(host)) if os.path.exists(host) else EPOCH
        return (date, *self.attributes.get(self.key(host), self.USUAL)) if self._within(host, self.folder) else \
            (date, *self.USUAL)


def matches(pattern, name):
    """Daisy wildcards: ? one character, * any run."""
    return re.fullmatch(''.join('.*' if c == '*' else '.' if c == '?' else re.escape(c) for c in pattern.upper()),
                        name.upper()) is not None


def main():
    ap = argparse.ArgumentParser(description='Build the sandbox disk for Maestro.')
    ap.add_argument('--disk', help='the folder (default %%LOCALAPPDATA%%\\DaisyMaestro\\disk)')
    ap.add_argument('--reset', action='store_true', help='delete it and build it again; your changes on it are lost')
    a = ap.parse_args()
    d = Disk(a.disk)
    if a.reset or not d.exists():
        d.reset() if a.reset else d.build()
    print('disk    :', d.folder)
    print('floppies:', ', '.join(d.floppies))


if __name__ == '__main__':
    main()
