"""patches.py: fixes for bugs in DED and SOM, applied to the loaded image (never to the program file itself).

A patch has sites, (DED segment, offset, original bytes, new bytes), and optionally caves: named pieces of code
placed in paragraphs taken from the front of the heap (before Maestro allocates anything), which the sites
far-call. In a site's new bytes, ('cave', name) stands for that cave's far address (offset 0, then the paragraph).
apply() checks every site's original bytes before writing anything, so a patch only lands on the build it was made
for. run.py applies patches with --fix NAME.

endglyph: a segment edit (G MACRO, then PLACE or MARK, in WIRE or BUNDLE) destroys the glyph at a wire's end on a
    block. The 4.05.10 letter reports it for ends with a user attribute ("Editing of wires or bundles connected to a
    block causes the endpoint attribute graphics to be changed"); ends without one are hit too.
    - When DECNCT's FUN_0017_13ad builds a wire's end glyphs, DELECT_134d writes the glyph character itself only if
      the end's attribute word ([0x100] start, [0x102] far end, from FUN_0017_1154) is 4. Otherwise 13ad writes it
      (DELECT_0898, stored at 0017:155c / 1621), but only while the WIRE state's attribute flag (+0x16) is set, in
      the command where I, O, T or B was typed, and for the start only if the far end is not on a block too.
    - In any later edit the attribute word comes back from the connection record: the attribute, or 0 (input) for a
      default input end. It is not 4 and the flag is clear, so nobody writes the character. An unchanged composite
      keeps its old one, so IDENTIFY edits look right. A segment edit rebuilds the composite (DEWSEG, then
      DELECT_06df), and the cell keeps leftover bytes (03 06, 00 0B, 08 00 ...).
    The patch lets 13ad write the glyphs in segment mode too (WIRE state +0x29, 0xFF from G MACRO until EXECUTE):
        0017:14fb, 15d7   LES BX,[BP+0x2c] / MOV AL,ES:[BX+0x16] / RCR AL,1 / JNC skip
                     ->   CALLF flags / JNC skip / NOP x4
        flags             LES BX,[BP+0x2c] / MOV AL,ES:[BX+0x16] / OR AL,ES:[BX+0x29] / RCR AL,1 / RETF
        0017:151f         MOV AX,[BP+0x26] / OR AX,[BP+0x24] / JZ 1536         (start: is there a far end?)
                     ->   CALLF farend / JZ 1536 / NOP
        farend            LES BX,[BP+0x2c] / TEST byte ES:[BX+0x29],1 / JNZ +7 /
                          MOV AX,[BP+0x26] / OR AX,[BP+0x24] / RETF / XOR AX,AX / RETF
    so in segment mode the start's glyph is written even when the far end is on a block as well. BP is still 13ad's
    frame inside the caves, and RETF keeps the flags. Edits other than segment edits are unchanged. After a segment
    edit a default end gets the glyph of its attribute word: 7A (explicit input) where it had 5E, since the
    connection record does not say whether the input was a default.

somparent (SOM; run.py applies it to every run of SOM 4.05): SOM finds a name such as XCMP6!QB in a page's name table
    (read from n.SIF) by a binary search, SIFSUP 22b6. Entries are 22 bytes: the name (16), the parent entry's index
    (+0x10, 0xFFFF for a top-level name), a key (+0x12) and the type (+0x14). When the names are equal and the
    parents differ, 2463 compares the keys of the two parents, table[parent] + 0x12. For a top-level entry that is
    table[0xFFFF]: 0xFFFF * 22 wraps to offset 0xFFEA, and the word read, at table + 0xFFFC, is 64 KB above the
    table's start, outside it, in whatever memory is there. SIFT's ordering of the table (QB of XCMP6 before the
    top-level QB) and SOM's own other branch (24a5: a search for a top-level name goes right of every nested one)
    both treat 0xFFFF as the greatest parent. The emulator's memory there is 0, so the search went the wrong way:
    SOM reported "SFS 18: Signal name not found in page" for the DTA demo's
    $INITIALIZE XCMP6!QB. The patch tests the entry's parent for 0xFFFF first and then compares as before (the
    multiplications as IMUL with an immediate, an 80186 instruction Maestro itself uses, to fit the 42 bytes):
        SIFSUP 2463   CMP word [0x1e8],-1 / JE 2499 / IMUL AX,[BP+6],22 / PUSH AX / IMUL AX,[0x1e8],22 /
                      LES BX,[0x146] / POP SI / MOV CX,ES:[BX+SI+0x12] / MOV SI,AX / CMP CX,ES:[BX+SI+0x12] /
                      JA 248d / JMP 2499 / NOP x4
"""

PATCHES = {
    'endglyph': {
        'caves': {
            'flags': bytes.fromhex('c45e2c' '268a4716' '260a4729' 'd0d8' 'cb'),
            'farend': bytes.fromhex('c45e2c' '26f6472901' '7507' '8b4626' '0b4624' 'cb' '33c0' 'cb'),
        },
        'sites': [
            (0x17, 0x14fb, bytes.fromhex('c45e2c268a4716d0d8735a'),
             [0x9a, ('cave', 'flags'), 0x73, 0x5e, 0x90, 0x90, 0x90, 0x90]),
            (0x17, 0x151f, bytes.fromhex('8b46260b4624740f'),
             [0x9a, ('cave', 'farend'), 0x74, 0x10, 0x90]),
            (0x17, 0x15d7, bytes.fromhex('c45e2c268a4716d0d87343'),
             [0x9a, ('cave', 'flags'), 0x73, 0x47, 0x90, 0x90, 0x90, 0x90]),
        ],
    },
    'somparent': {
        'program': 'SOM',
        'sites': [
            (21, 0x2463, bytes.fromhex('8b4606b91600f7e1508b06e801b91600f7e1c41e46015e268b48128bf0c41e4601'
                                       '263b4812' '7703' 'e90c00'),
             list(bytes.fromhex('833ee801ff' '742f' '6946061600' '50' '6906e8011600' 'c41e4601' '5e'
                                '268b4812' '8bf0' '263b4812' '7706' 'eb10' '90909090'))),
        ],
    },
}


def _bytes(template, caves):
    out = bytearray()
    for t in template:
        if isinstance(t, tuple):
            p = caves[t[1]]
            out += bytes([0, 0, p & 0xff, p >> 8])
        else:
            out.append(t)
    return bytes(out)


def apply(mem, image, names):
    """Apply the named patches to DED in memory; raises ValueError if any original bytes differ."""
    done = []
    for name in names:
        if name not in PATCHES:
            raise ValueError(f'unknown patch {name!r}; known: {", ".join(PATCHES)}')
        patch = PATCHES[name]
        if patch.get('program', 'DED') != image.program:
            raise ValueError(f'{name} is a patch for {patch.get("program", "DED")}, not {image.program}')
        for seg, off, old, new in patch['sites']:
            have = bytes(mem.read(image.ded[seg], off, len(old)))
            if have != old:
                raise ValueError(f'{name}: {seg:04x}:{off:04x} holds {have.hex()}, not {old.hex()}')
        caves = {}
        for cname, code in patch.get('caves', {}).items():
            n = (len(code) + 15) // 16
            p, k = image.heap[0]
            if k <= n:
                raise ValueError('no room for the caves')
            image.heap[0] = (p + n, k - n)          # Maestro.alloc starts from image.heap later
            mem.write(p, 0, code)
            caves[cname] = p
        for seg, off, old, new in patch['sites']:
            b = _bytes(new, caves)
            if len(b) != len(old):
                raise ValueError(f'{name}: {seg:04x}:{off:04x} changes the code length')
            mem.write(image.ded[seg], off, b)
        done.append(name + ''.join(f' ({c} at {p:04x}:0000)' for c, p in caves.items()))
    return done
