"""image.py: lay DED and Maestro out in real-mode memory.

Both are Intel OMF-86 linked modules whose fixups are all segment-base fixups (DED 6,376, Maestro 4,774; loc 2,
frame 5, target 0): each patches a word with the paragraph of a target segment. So each segment is given a
paragraph and every fixup is patched with its target's paragraph.

Memory map (paragraphs; linear address = paragraph * 16):
  0x0050 ...          DED's 508 segments, in segment order (507 KB)
  then                the Maestro segments reachable from the code run natively (about 84 KB; see below)
  then                stub areas for the other Maestro segments' service entry points (INT 0xD1 traps)
  then ... 0xCFFF     the heap (Maestro.alloc: DED's and the service layer's allocations)
  0xD000, 0xE000      the two 64 KB cell-memory pages, where the display hardware has them
  0xF000 ... 0xFFFF   more heap

Which Maestro segments are loaded: the closure, over fixup references, of the segments the native code starts in
(SYMTAB, DBXL, MENU handlers, the screen manager's handlers, MUACT/MUINIT/MUSCR, UTARI2, and the data the service
layer shares with it), not following references into the modules the service layer replaces (FILE_*, SYS_*, SY2*,
CI_*, GIO_*, DISPLAY_INTERFACE, keyboard, MTOS, RAMAIN, CMD_MESSAGE*, SUBMIT, NETUTL). A replaced segment is not
loaded; it gets a paragraph whose service entry points fall in a small stub area (filled with INT 3, which stops the
run with "entered unloaded Maestro code"), where the service layer writes its INT 0xD1 traps.
"""
import collections
import json
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..'))
import omf86  # noqa: E402
import maestro3  # noqa: E402

RELEASE = os.path.join(HERE, '..', '..', 'Disk_Images', 'extracted')
DED = os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG09', 'SYSTEM', 'COMMANDS.EMO', 'DED')
# The programs the image can hold, all V4.10.01 .EMO builds for the same Maestro. CED, the component editor
# (CED_EMO_V41001_19MAR85), shares many of DED's modules and starts the same way (its REGINT record).
PROGRAMS = {
    'DED': DED,
    'CED': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG03', 'SYSTEM', 'COMMANDS.EMO', 'CED'),
    # DANCE (DANCE_V40910_30APR85), the batch program that turns a drawing's pages into netlist files
    'DANCE': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG07', 'SYSTEM', 'COMMANDS0', 'DANCE'),
    # DRINK (DRINK_V40910_01MAY85), which links DANCE's pages into a design tree (TREE.DLNK, TREE.DFR)
    'DRINK': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG04', 'SYSTEM', 'COMMANDS0', 'DRINK'),
    # SPARC (SPARC_V40510_8MAY85), which compiles a model configuration file (.MCF) into a simulator library
    'SPARC': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG03', 'SYSTEM', 'COMMANDS0', 'SPARC'),
    # SIFT (SIFLNK_V40510_16MAY85), which turns the linked design and SPARC's library into the simulator's input
    'SIFT': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG06', 'SYSTEM', 'COMMANDS0', 'SIFT'),
    # SOM (SOM_V40510_3MAY85), which builds the simulator's object model from SIFT's netlists
    'SOM': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG04', 'SYSTEM', 'COMMANDS0', 'SOM'),
    # DLS (DLS_V40510_3MAY85), the logic simulator, which loads SOM's IMAGE.SOM and T0.SOM
    'DLS': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG04', 'SYSTEM', 'COMMANDS0', 'DLS'),
    # the state-machine tools: FIG (FIG_V40510_3MAY85) turns a DANCEd and DRINKed state diagram into a state
    # machine description; FSMC (FSMC_V40510_1MAY85) compiles that into PLA equations; MINI (MINI_V40510_1MAY85)
    # minimises them into the PLA file the simulator loads
    'FIG': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG08', 'SYSTEM', 'COMMANDS0', 'FIG'),
    'FSMC': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG08', 'SYSTEM', 'COMMANDS0', 'FSMC'),
    'MINI': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG08', 'SYSTEM', 'COMMANDS0', 'MINI'),
    # PALVLA (PALVLA_V40510_8MAY85), the PAL assembler: a PAL source file to the PLA file DLS loads
    'PALVLA': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG08', 'SYSTEM', 'COMMANDS0', 'PALVLA'),
    # DTA (DTALNK_V40510_8MAY85), the design timing analyser, interactive like DLS
    'DTA': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG08', 'SYSTEM', 'COMMANDS0', 'DTA'),
    # the two example programs Daisy shipped with libraries for user programs: TIN_DEMO (/USER/TIN/PAS/TIN_DEMO.P
    # linked with TINUTL: simulator output to tester vectors) and TCAL_DEMO (TFUN.P with TCAL: timing calculation)
    'TIN_DEMO': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG06', 'SYSTEM', 'COMMANDS0', 'TIN_DEMO'),
    'TCAL_DEMO': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG07', 'SYSTEM', 'COMMANDS0', 'TCAL_DEMO'),
    # DTV (V4.05.10), the timing verifier, which loads SOM's files and is used like DLS
    'DTV': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG10__REL_4510.10', 'SYSTEM', 'COMMANDS0', 'DTV'),
    # DMLC and DMLI, the compiler and the interpreter of DML, Daisy's language for writing text files by program
    'DMLC': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG05', 'SYSTEM', 'COMMANDS0', 'DMLC'),
    'DMLI': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG05', 'SYSTEM', 'COMMANDS0', 'DMLI'),
    # SED, the stream editor of Daisy's submit files, and SING, which writes text from a drawing (FIG's forerunner)
    'SED': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG03', 'SYSTEM', 'COMMANDS0', 'SED'),
    'SING': os.path.join(RELEASE, 'Daisy_bitpile__DAISY1__DESENG02', 'SYSTEM', 'COMMANDS0', 'SING'),
}
MAESTRO = os.path.join(RELEASE, 'Daisy_bitpile__DAISY_SY__OS_1__BOOT_405', 'MAESTRO2.SYS')

LOW = 0x50
LOADER_STACK = 0x2000
PAGES = (0xD000, 0xE000)
HIGH_HEAP = (0xF000, 0x10000)
SERVICE_COUNTS = [18, 59, 23, 11, 47, 46, 3, 21, 3, 9, 15, 4]
NATIVE_SEEDS = [182, 184, 186, 188, 193, 172, 170, 174, 176, 178, 257, 74, 79, 179, 181, 183, 189, 192]
STOP = ('FILE_', 'SY2', 'SYS_', 'CI_', 'DISPLAY_INTERFACE', 'GIO_', 'KBD', 'KEYBOARD', 'RAMAIN', 'MTOS',
        'CMD_MESSAGE', 'SUBMIT', 'NETUTL')


def _image(path):
    names, segs, data, fixups, modules = omf86.parse(open(path, 'rb').read())
    img = {s['n']: bytearray(max(s['length'], 1)) for s in segs}
    for r in data:
        if not r['seg']:                    # absolute data: the "MAESTRO V3.0" label at 0:BFFE of the 1983 DTV
            continue
        img[r['seg']][r['off']:r['off'] + len(r['bytes'])] = r['bytes']
    return segs, img, fixups


def regint(path):
    """The start-up registers of the REGINT record (type 0x70): {'CS:IP': (seg, off), 'SS:SP': (seg, off),
    'DS': seg, 'ES': seg}. Each entry is a register byte (bits 7-6: 0 CS:IP, 1 SS:SP, 2 DS, 3 ES), a group and a
    segment index, and for CS:IP and SS:SP an offset. DED: CS:IP 89:0002, SS:SP 3:2000, DS 90."""
    out = {}
    for _, t, b in omf86.records(open(path, 'rb').read()):
        if t != 0x70:
            continue
        q = 0
        while q < len(b):
            reg = b[q] >> 6
            _, q = omf86.index(b, q + 1)
            seg, q = omf86.index(b, q)
            if reg < 2:
                out[('CS:IP', 'SS:SP')[reg]] = (seg, struct.unpack_from('<H', b, q)[0])
                q += 2
            else:
                out[('DS', 'ES')[reg - 2]] = seg
    return out


def _patch(img, fixups, base, only=None):
    for f in fixups:
        r = f['rec']
        if only is not None and r['seg'] not in only:
            continue
        at = r['off'] + f['at']
        img[r['seg']][at:at + 2] = struct.pack('<H', base[f['tdatum']])


def _retf(code, off):
    """The n of the first RETF n from off (Maestro's handlers are PL/M procedures with one exit)."""
    try:
        import capstone
    except ImportError:
        import site
        sys.path.append(site.getusersitepackages())
        import capstone
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_16)
    for ins in md.disasm(bytes(code[off:off + 0x4000]), off):
        if ins.mnemonic == 'retf':
            return int(ins.op_str, 0) if ins.op_str else 0
    return None


class Image:
    """ded[n], maestro[n]: paragraphs; services {(ah, al): (paragraph, offset)}; retf {(paragraph, offset): n};
    heap: free (paragraph, count) ranges; names(paragraph) -> segment name."""

    def __init__(self, mem, native, program='DED', path=None, seeds=(), unstop=(), extra_stop=(), hooks=()):
        """program: a name in PROGRAMS, or any name with path giving the program's file; None loads Maestro alone
        (shell.py runs its command interpreter). seeds: Maestro segments to load as well; unstop: STOP prefixes to
        load after all; extra_stop: more prefixes not to load; hooks: (segment, offset) entry points other than the
        services' that need a stub (shell.py traps them)."""
        para = LOW
        # ---- the program (DED unless another of PROGRAMS is asked for; self.ded holds its segments either way) ----
        self.program = program
        path = path or PROGRAMS.get(program)
        self.path = path
        if path:
            self.regs = regint(path)
            dsegs, dimg, dfix = _image(path)
            # Daisy's utilities (COPY, TYPE ...) have a one-byte STACK segment and SP 0 in their REGINT record: the
            # loader gives them a stack. Its size is not traced; 8 KB is DED's.
            ss, sp = self.regs['SS:SP']
            if sp == 0 and len(dimg[ss]) <= 16:
                dimg[ss] = bytearray(LOADER_STACK)
                self.regs['SS:SP'] = (ss, LOADER_STACK)
        else:
            self.regs, dsegs, dimg, dfix = None, [], {}, []
        self.ded = {}
        self.ded_names = {}
        for s in sorted(dsegs, key=lambda s: s['n']):
            self.ded[s['n']] = para
            self.ded_names[s['n']] = s['name']
            para += (len(dimg[s['n']]) + 15) // 16
        _patch(dimg, dfix, self.ded)
        # ---- a program linked with Maestro 3.0 (the DTV of 1983): its calls into that system go to stubs ----
        self.maestro3 = {}                     # (paragraph, offset) of a stub: the routine's address in Maestro 3.0
        stubs = {}
        for n, at, routine in maestro3.find_calls(path, dimg, dfix):
            if routine not in stubs:
                stubs[routine] = (para, 4 * len(stubs))
                self.maestro3[stubs[routine]] = routine
            struct.pack_into('<HH', dimg[n], at, stubs[routine][1], para)
        if stubs:
            size = (4 * len(stubs) + 15) & ~15
            mem.add(para, b'\xcc' * size)
            para += size // 16
        for n, b in dimg.items():
            mem.add(self.ded[n], bytes(b))
        # ---- Maestro: the service table, with raw segment numbers ----
        msegs, mimg, mfix = _image(MAESTRO)
        mname = {s['n']: s['name'] for s in msegs}
        self.maestro_names = mname
        raw = {n: bytearray(b) for n, b in mimg.items()}
        _patch(raw, mfix, {n: n for n in mimg}, only={223})
        tab = raw[223]
        starts = struct.unpack_from('<12H', tab, 0x418)
        svc_raw = {}
        for ah, (start, count) in enumerate(zip(starts, SERVICE_COUNTS)):
            for al in range(count):
                off, n = struct.unpack_from('<HH', tab, start + 4 * al)
                svc_raw[(ah, al)] = (n, off)
        # ---- which segments to load ----
        refs = collections.defaultdict(set)
        for f in mfix:
            refs[f['rec']['seg']].add(f['tdatum'])
        seeds = set(NATIVE_SEEDS) | {svc_raw[k][0] for k in native} | set(seeds)
        prefixes = tuple(p for p in STOP if p not in unstop) + tuple(extra_stop)
        stop = {n for n in mname if mname[n].startswith(prefixes) and n not in seeds}
        loaded, todo = set(), list(seeds)
        while todo:
            n = todo.pop()
            if n in loaded:
                continue
            loaded.add(n)
            todo += [t for t in refs[n] if t not in loaded and t not in stop]
        self.loaded = loaded
        # ---- paragraphs ----
        self.maestro = {}
        for s in sorted(msegs, key=lambda s: s['n']):
            if s['n'] in loaded:
                self.maestro[s['n']] = para
                para += (max(s['length'], 1) + 15) // 16
        entries = collections.defaultdict(list)
        for (n, off) in svc_raw.values():
            if n not in loaded:
                entries[n].append(off)
        for (n, off) in hooks:
            if n not in loaded:
                entries[n].append(off)
        guard = para
        mem.add(guard, b'\xcc' * 16)
        para += 1
        for n in sorted(mname):
            if n in loaded:
                continue
            offs = entries.get(n)
            if not offs:
                self.maestro[n] = guard
                continue
            lo, hi = min(offs) & ~0xf, max(offs) + 16
            self.maestro[n] = para - lo // 16
            mem.add(para, b'\xcc' * (hi - lo))
            para += (hi - lo + 15) // 16
        _patch(mimg, mfix, self.maestro, only=loaded)
        for n in loaded:
            mem.add(self.maestro[n], bytes(mimg[n]))
        self.maestro_bytes = mimg              # every segment's bytes, loaded or not (initial data of replaced modules)
        self.services = {k: (self.maestro[n], off) for k, (n, off) in svc_raw.items()}
        self.retf = {}
        for k, (n, off) in svc_raw.items():
            r = _retf(mimg[n], off)
            if r is not None:
                self.retf[(self.maestro[n], off)] = r
        for (n, off) in hooks:
            self.services[(n, off, 'hook')] = (self.maestro[n], off)
            r = _retf(mimg[n], off)
            if r is not None:
                self.retf[(self.maestro[n], off)] = r
        if para >= PAGES[0]:
            raise RuntimeError(f'the image does not fit below the cell pages (ends at paragraph {para:#x})')
        self.heap = [(para, PAGES[0] - para), (HIGH_HEAP[0], HIGH_HEAP[1] - HIGH_HEAP[0])]
        self.end = para
        # ---- names by paragraph, for messages ----
        self._spans = sorted([(p, f'{program} {self.ded_names[n]}') for n, p in self.ded.items()] +
                             [(p, 'Maestro ' + mname[n]) for n, p in self.maestro.items() if n in loaded])

    def start(self, cpu):
        """Set the CPU to the program's start-up registers (its REGINT record); ES = DS."""
        from ucpu import CS, SS, DS, ES, SP
        (cs, ip), (ss, sp), ds = self.regs['CS:IP'], self.regs['SS:SP'], self.regs['DS']
        cpu.s[CS], cpu.ip = self.ded[cs], ip
        cpu.s[SS], cpu.r[SP] = self.ded[ss], sp
        cpu.s[DS] = cpu.s[ES] = self.ded[ds]

    def name(self, para):
        best = '?'
        for p, nm in self._spans:
            if p > para:
                break
            best = nm
        return best
