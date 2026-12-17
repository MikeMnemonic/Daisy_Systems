"""errfiles.py: convert the release's message files (/SYSERR ERR_NNN) to emu/errNNN.json.

    python tools/errfiles.py [SYSERR folder]

Maestro's exception handler looks message n of subsystem NNN (decimal) up in ERR_NNN: 80-character records ending in
CR, record n being message n (a file with a header line, such as DED's ERR_016, starts its messages at record 1).
The text is the record without its trailing number and DED's "ded:" prefix. The rule reproduces 361 of the 373
entries of the hand-made err016.json, which is kept as it is.
"""
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
EMU = os.path.dirname(HERE)
SYSERR = os.path.join(EMU, '..', '..', 'Disk_Images', 'extracted',
                      'Daisy_bitpile__DAISY1__DESENG09', 'SYSERR')


def load(path):
    out = {}
    for i, rec in enumerate(open(path, 'rb').read().decode('latin-1').split('\r')):
        t = re.sub(r'\s+\d+\s*$', '', rec).strip()
        t = re.sub(r'^ded:\s*', '', t)
        if t:
            out[str(i)] = re.sub(r'\s+', ' ', t)
    return out


if __name__ == '__main__':
    src = sys.argv[1] if len(sys.argv) > 1 else SYSERR
    for f in sorted(os.listdir(src)):
        m = re.fullmatch(r'ERR_(\d+)', f)
        if not m or m.group(1) == '016':
            continue
        msgs = load(os.path.join(src, f))
        out = os.path.join(EMU, f'err{int(m.group(1)):03d}.json')
        json.dump(msgs, open(out, 'w', encoding='utf-8'), indent=0)
        print(f, len(msgs), 'messages;', (msgs.get('1') or msgs.get('0') or '')[:70])
