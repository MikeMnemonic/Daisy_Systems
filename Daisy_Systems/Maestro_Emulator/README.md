# Maestro emulator and DED analysis

The emulator here (`emu/`) runs Daisy's programs for **Maestro**, the Logician's first operating system: DED and the other
design tools of release 4.05.10, and Maestro's own command shell. It does not run DNIX, the later system, or the 5.01
tools made for it. This folder was called `Emulator` until December 2026.

## Quick start

You need Windows and Python 3. Open a command prompt in `Daisy_Systems\Maestro_Emulator\emu` and type:

```
pip install unicorn capstone pillow
python live.py              DED, the schematic editor
python maestro_live.py      the Maestro command shell
```

The first line is needed only once. The user manuals are [MANUAL.md](emu/manual/MANUAL.md) for DED and
[MAESTRO.md](emu/manual/MAESTRO.md) for the shell. The rest of this page is about how DED was taken apart.

## DED analysis

Reverse engineering of DED, the schematic editor of Daisy Systems' Logician, to establish the drawing file format
from the program itself. Started in November 2026. The program is
`../Disk_Images/extracted/Daisy_bitpile__DAISY1__DESENG09/SYSTEM/COMMANDS.EMO/DED`: the "em0" build of
Design Engineering v4.05.10, compiled with Intel PL/M-86 in March 1985.

## Files

| File | What it is |
|---|---|
| `omf86.py` | Reads DED, an Intel 8086/286 linked object module ("R-module"). `python omf86.py <DED>` prints statistics. `python omf86.py <DED> work` writes each segment with its fixups applied (`work/seg/NNN.bin`) and `work/segments.json` (segment names, classes, lengths, owning modules, and the 872 far-call entry points) |
| `LoadDED.java` | Ghidra script. Builds the program from `work/` in Ghidra's 16-bit protected-mode x86 (segment *n* at address *n*:0000), defines a function at each entry point, and runs the analysis |
| `ExportDED.java` | Ghidra script. Writes the disassembly (`.asm`) and decompiled C (`.c`) of chosen modules to `out/` |
| `FixJumpTables.java` | Ghidra script. Marks the jump tables of PL/M `DO CASE` statements and of the assembly module `DISPLAY_WIRE`, which the analysis misses (see "Jump tables") |
| `ghidra/` | The Ghidra project, which can be opened in the Ghidra GUI (project `DED`, program `001.bin`) |
| `out/` | Disassembly (`.asm`) and decompiled C (`.c`) of every module, exported after the jump tables were marked |
| `emu/live.py` | Runs DED live in a window: `python live.py [--scale 2] [--fix endglyph] [--log FILE]`. DED runs on a thread whose keyboard reads block until you press a key. The screen is redrawn from cached cell tiles whenever cell memory changes; it is pixel-for-pixel what `render.py` draws. The key map is shown beside the screen. DED's action keys send their codes (`OS_CALLS.md`, "Keys, buttons and the cursor"). F1–F12 are the soft keys, expanded from `/PROJECT DED_SOFT.SFK`, which is installed as key macros at start (how DED loads them at boot is not known). The arrows send the Logician's raw codes through Maestro's own key table, with Shift for FAST and Ctrl for PAN (`OS_CALLS.md`, "The keyboard, from key to program"). Ctrl+B is the grid. The mouse is the puck: left SELECT, right MARK, middle PLACE. Ctrl+Break is the soft abort. F11 is full screen: more of DED's 256 × 237 cells, at the same size (`maestro.fit_screen` enlarges the unit's visible size, which DED and Maestro read; manual, section 5). The screen keeps one height (DED's window and the 9 console rows). When the menu is shown (request 0x6f moves the display split), its rows take the place of the lowest rows of DED's window and do not add to the screen (`render.screen_layout`). Typed keys are echoed on the console as the workstation's line editor does (`maestro.echo_port`): onto the line of the console port DED last wrote, so the prompt, the typed text and DED's replies share one line (`DED> WIRE >> 20,60 (MARK) ...`). Before this, typed text was delivered to DED but never shown. The echo follows the prompt port `/:CI` only; the message port `/:CO` ("Block too small") does not take it over. `--program CED` runs CED, the component editor (V4.10.01, DESENG03 `.EMO` build), on the same emulator: `image.PROGRAMS` lists the programs, and the start-up registers come from each program's REGINT record (`image.regint`; DED CS:IP 89:0002, CED 57:0002, both SS:SP 3:2000, DS 90 / 58). CED's SAVE needed three more of the font module's requests: 0x6e, a font's size (SCFONT 0ffc); 0x6c, unload a font, copying it out first (SCFONT 0b51); and 0x6b, load a font into plane 0 only (SCFONT 06f1 with argument 0). It writes `n.CSRC`, `n.COBJ` and `n.DLIB` (the symbol as a Daisy font). CED's command sequences come from its help menus in `/PROJECT CED_MENU` and are listed in `emu/manual/MANUAL.md` 13.1; `emu/tools/ced_scenarios.py` runs each one. Found on the way: PIN's PLACE (DECPIN 0ba9) looks for an area object (kind 6, DEFI10) under the cursor and then a pin glyph in the cell, and with no area returns 0xfed8, DED's "net out of the schematic boundaries" message. MTOS_GET_DATE_TIME's third word is a mode: 1 (from CMD_GET_TEMP_NAME, CMD_UTILITY 0ad4, for PLOT's temporary file) wants three binary words, and the date text written there wrecked the caller's return address. CMD_BUILD_FILE_DSC (4/12) now runs natively; screen request 0x20 (SCR_SCREEN 0b97, clear a window's attachments) is implemented, so EXIT and QUIT end the job in both CED and DED; the rasterizer mailbox refuses requests (PLOT reports an error). CED's macros need `$CED_CMD_MACRO_LIB_REF$`, which the release PROFILE lacks; the emulator's PROFILE now names `/PROJECT CED_MAC_LIB`, a copy of `MAC_LIB`. `--program DANCE --args "1 (T,N)"` runs DANCE V4.09.10 (DESENG07 `SYSTEM/COMMANDS0`; REGINT CS:IP 1:0002, SS:SP 3:3E80, DS 2), see `emu/manual/MANUAL.md` 13.2. The command line reaches it as Maestro's shell would leave it in the job context: the file argument as a file port, port 4, which DANCE hands to DBX_INITIATE, and DBX_INITIATE (DBXMAI 0096-00c4, checking the port's type and calling DBXUTL 01d7) makes it the database context's current file; the options at job context +0x44 (CMD_GET_OPTION_PTR, CMD_MESSAGE_INTERFACE 0388) as a path structure, one 20-byte entry per option (DANSUP 0609 steps 0x14 and matches the first letter against `PBTSXVLRWMFCUN$`). Port 3 is DANCE's message port (the console here). Error messages of any subsystem are read from `emu/errNNN.json` (DANCE's `err019.json` from `/SYSERR ERR_019`: record n is message n, the rule that reproduces `err016.json`). DANCE's outputs agree with those in Bob Hemming's 1984 account (same names in the `.DIF`, same report form and PARAM IDS). `--program DRINK` runs DRINK V4.09.10 (DESENG04 `SYSTEM/COMMANDS0`; same REGINT as DANCE), see `emu/manual/MANUAL.md` 13.3. It needed three more of Maestro's command services, written from CMD_ACCESS: CMD_GET_PORT_INFO (4/1, 0079: a port's type, byte +1 and name), CMD_GET_PORT_PTR (4/2, 0110: a port's descriptor in the job's own context) and CMD_GET_OPTION_COUNT (4/3, 015a: the option list's count byte). On Bob's TIMING pages its `TREE.DFR` lists the same 16 findings as his DRINK 4.07.00 run of 8 May 1984, and its `TREE.DLNK` the same names. `emu/tools/errfiles.py` converts all the release's `/SYSERR ERR_NNN` message files to `emu/errNNN.json` (DRINK's is ERR_051). `--program SPARC --args "(SIF.MCF -ON O)"` runs SPARC V4.05.10 (DESENG03 `SYSTEM/COMMANDS0`; REGINT CS:IP 1:0008, SS:SP 0x7F:7D00, DS 184), see `emu/manual/MANUAL.md` 13.4. SPARC is a Pascal program (its runtime, PASCAL RUNTIME V3.1.7, uses the 8087), and needed: **RIDATA records** (OMF 0x74, iterated data) in `omf86.py`, which no other program has; without them SPARC's initialised tables, among them its scanner's character classes (SINTERPSHARED +0x3a: 1 for 0-9, A-Z, a-z), stayed zero, every identifier ended after one character and no keyword was recognised. The coprocessor: SYS_INIT_8087 (1/51, UT87 001a) sets the engine's FPU to FNINIT's state (control word 0x037F; the emulated x87 started with 0, which SPARC took for "no coprocessor"), SYS_ENABLE_8087 (1/52, UT87 0048) does nothing; both keep AX. SYS_SET_INTERRUPT_VECTOR (1/43) records SPARC's exception handlers. EXEC_BREAK_TEST and EXEC_BREAK_CLEAR now return 2 for a pending break and 1 for none, as Maestro's EXINFC 0708/0727 (CLEAR returned 2, which the Pascal runtime read as "PROGRAM ABORTED BY USER"). CMD_GET_OPTION_STRING (4/4, CMD_ACCESS 019a: option n of the list). Port 6, the command's output (`TO name`, `run.py` parses it), defaults to the console: the runtime's standard output. FILE_FLUSH (5/6) writes the file out. The three demo MCFs (DTA, PAL, FSMC) compile with "No user errors No warnings". `--program SIFT --args "- - SIF_CONFIG"` runs SIFT V4.05.10 (DESENG06 `SYSTEM/COMMANDS0`, SIFLNK 16 May 1985; REGINT CS:IP 1:0002, SS:SP 3:3E80, DS 2), see MANUAL.md 13.5; on the DTA, PAL and FSMC demos, after DANCE, DRINK and SPARC, it writes `1.SIF` and `TREE.SIF`. It needed: CMD_OPEN_STANDARD_PORT (4/25) as Maestro's CMD_MESSAGE_INTERFACE 0171 has it, opening each port whose handle pointer is not null (w0 port 2, w2 port 3, w4 port 1 and w12 port 0 as translate streams, w14 the context; DED asks only for port 0, SIFT for 2, 3 and 0). Port 5 holds the command's third name (CMD_UTILITY 0440: input 1 is port 0, 2 is port 4, 3 is port 5; outputs 1-5 are ports 2, 3, 1, 6, 7); SIFENV 0103 reads its configuration from it, so `run.py` passes the third name of `- - NAME` there (later settled for plain names: see TIN_DEMO below). A bare file name on a context port gets the job directory's open handle, as CMD_BUILD_PORT_DSC does. PRO_FETCH_SP compares only the first n characters of each line, as PRO_CODE 0241 does (SIFT asks for `$SIFT_COMPONEN`, n 14). `emu/root` has the two PROFILE entries PROF_FIX (DESENG05) adds for 4.05.10, `$SIFT_COMPONENT_LIB_REF$` /PROJECT/LIB/SIFT_LIB SIF.LIB and `$SIFT_CONFIGURATION_REF$` /PROJECT/CONFIG SIF_CONFIG, and those two files from DESENG05. `--program SOM --args "- - SOM_MCF"` runs SOM V4.05.10 (DESENG04 `SYSTEM/COMMANDS0`, 3 May 1985; REGINT CS:IP 37:0002, SS:SP 3:0800, DS 38), see MANUAL.md 13.6; it writes `IMAGE.SOM` and `T0.SOM` for DLS. `--dir` sets the job's folder (default /USER/DAISY): the demo MCFs name the design by its folder (`@DTA_DEMO`) and use full paths. SOM needs `patches.py` `somparent`, which `run.py` applies to every SOM run: SIFSUP 2463, the name-table binary search, compares parents' keys as table[parent] + 0x12, and for a top-level entry (parent 0xFFFF) reads table + 0xFFFC, outside the table; SIFT's ordering and SIFSUP 24a5 treat 0xFFFF as the greatest parent, and the patch tests for it first. `patches.apply` now checks which program a patch is for. `--program DLS` runs DLS V4.05.10 (DESENG04 `SYSTEM/COMMANDS0`, 3 May 1985; REGINT CS:IP 169:0002, SS:SP 3:1000, DS 170), interactive (`-i` or `--keys`), see MANUAL.md 13.7; on Daisy's MICRO demo (DESENG05) it simulates 1411 gates and WAVE shows the program in PROG_ROM being fetched and run. `emu/root/PROJECT` has DLS_CONFIG, DLS_MENU and VLA.FONT from DESENG05. New services: SYM_PATH_TO_PORT_NAME (2/0, SYMLOD 0194), GIO_READ (0/4: a file port gives one line up to and including CR, GIO_READ_WRITE 0002; a null port reads as end of file, 0297), GIO_OPEN_DIRECT / GIO_WRITE_DIRECT / GIO_CLOSE_DIRECT (0/0, 0/2, 0/3, GIO_DIRECT), FILE_VOLUME and FILE_BIT_MAP (5/12, 5/32: an empty volume of BITMAP_WORDS map words, all free; UTDSPC counts the free runs), SCR_GET_FONT_PTR (10/2, SCR_MISC_MOD 0002; descriptive name, as TMP_CREATE_FILES and TMP_DELETE_FILES for 8/1 and 8/2). Run natively: SYMLOD 2/3, 2/5, 2/7-2/13 and TMPFIL 8/0-8/2. GIO_READ_TRANSLATE takes argument 8, a translation table for that read only (GIO_TRANSLATE 06e4 puts it in the CI request +0x24, CI_MAIN 0141 in the stream's table slot): DLS's command read (SEPARS 0060) passes one where RETURN gives 2 (parse) and space completes, the stream's own table giving 6 (a menu pick, then a whole-line lookup, SEINPT 0096). SYM_LOAD_SYMBOL_TABLE parses each line with a cursor as SYM_PARSE_DATA_LINE (SYMLOD 062f; types DCAH at SYMLOD_DATA +0x156): A skips blanks and takes identifier characters, C takes the characters as they are, blanks included, up to the width or CR (02b8); SOM's SIFSUP 1141 reads a NESTED path at entry + 16 and skips blanks, which with the MICRO demo's "15A 80C" lands in those blanks. `live.py --program DLS --dir ...` runs DLS in the window (a DLS command panel). The console: CMD_OPEN_STANDARD_PORT's two translate streams share one pending line (DLS reads on one and writes its prompt and the rest of a completed command name on the other), and the key that ends a read is not echoed (a space after a command name; DED's `VALIDATE >>` and CED's `SAVE >>` lines lose an extra blank, manual images 17-20 and 24 regenerated). `render.screen_layout` gives the console all its rows when unit 1's window lies beside it (origin column 128 or more, DLS); `render.cell_colour` draws the system font's ink white when the colour map leaves it black (DLS's map does not set entry 3). `--program FIG|FSMC|MINI` run the state-machine tools (DESENG08 `SYSTEM/COMMANDS0`, V4.05.10 of 1-3 May 1985; all start at REGINT CS:IP 1:0008), see MANUAL.md 13.8: on the FSMC demo's PLA_DEF drawing, FIG TO 1.FSM writes the 13-state description, FSMC (1.FSM PLA_OUT) the 17-row truth table, MINI (PLA_OUT PLA_MIN) 16 product terms; DLS then steps through MINI's states. No new services were needed. `--program PALVLA` (PALVLA_V40510_8MAY85, DESENG08; REGINT CS:IP 21:0008; 12 RIDATA records) assembles the PAL demo's DEMO.ASM into VLAIF.OUT (MANUAL.md 13.9); it reads the PROFILE itself for `$PAL_TAB_REF$`, now in `emu/root` as PROF_FIX has it (/PROJECT/LIB/FSM_LIB PAL.TAB, file from DESENG08). `--program DTA` (DTALNK_V40510_8MAY85, DESENG08; CS:IP 17:0002) runs the testability analyser on SOM's files (13.10): report and auto-insert of test points; `$DTA_LIB_TAB_REF$` changed to PROF_FIX's /PROJECT/LIB/DTA_LIB DTA_LIB, file from DESENG08. GIO_READ on a translate stream (descriptor type 7) goes to the line editor, as GIO_READ_WRITE 02b4 does (GIO_READ_TRANSLATE now takes its arguments as a tuple for this). `render.render` writes nothing for an empty area (DTA has no window). `--program TIN_DEMO` and `--program TCAL_DEMO` run Daisy's two example programs (DESENG06/07 `SYSTEM/COMMANDS0`, built from /USER/TIN/PAS/TIN_DEMO.P with TINUTL and /USER/TCAL/PAS/TFUN.P with TCAL), MANUAL.md 13.11-13.12. On the TIN demo, DLS's DLS.OUT has the same 211 data rows, every value, as the DLS.OUT Daisy shipped (the header's signal names differ: Daisy's file names each net by another alias). Command-line names: CMDPRS 0aec gives a plain name (or one after FROM) the next input number and a name after TO or APPEND the next output number; the keywords CINPUT, ERROR, LOG, COUTPUT (and EAPPEND, LAPPEND, CAPPEND) name the standard ports; CMD_UTILITY 0440 maps inputs 1-3 to ports 0, 4, 5 and outputs 1-5 to ports 2, 3, 1, 6, 7. `run.py port_names`: first name port 4, second port 5 (TIN_DEMO DLS.OUT TIN_MCF needs exactly that; with DLS.OUT on port 0 and TIN_MCF on 4 it reads TIN_MCF as the simulation output), and Daisy's `- - NAME` form name on port 5 ('-' is a path prefix to the parser, class 0x10 like '+'; how the parser counts it was not traced). Ports 5 and 7 left empty get ":NULL" (type 8), as CMD_UTILITY 06a6 fills them (3 and 6 get ":SCREEN"); writes to :NULL are dropped. New services CMD_MATCH_OPTION_STRING (4/5, CMD_ACCESS 0206) and CMD_MATCH_OPTION_PREFIX (4/6, 02a4). CMD_BUILD_PORT_DSC ends a device name at the first blank (TIN_DEMO passes ":SCREEN" with a length running into other text) and a path at the first control character (paths have blanks between levels). `run.py` prints console text the terminal's code page cannot show as escapes |
| `emu/maestro_live.py` | Runs Maestro's own command shell in a window: log in, move around the floppy images, start programs from `CMD>`. Its user manual is `emu/manual/MAESTRO.md` |
| `emu/shell.py`, `emu/disk.py` | The shell without a window (`python shell.py -c SYSTEM -c SYSTEM -c "INV /"`), and the sandbox disk it works on, outside the archive. See `OS_CALLS.md`, "The command shell" |
| `emu/attributes.tsv` | Dates, protection and owners of the files on the floppy images, made by `emu/tools/make_attributes.py` |
| `emu/manual/MANUAL.md` | User manual for running DED on the emulator. It covers starting it, the screen, the disk folder, the keys, how DED reads input, tutorials with screenshots, scripted use, limitations and DED's known bugs |
| `emu/tools/manual_shots.py`, `manual_scenarios.py` | Take the manual's screenshots by driving DED headless: `python tools/manual_shots.py [OUTDIR] [--only NAME,...]` |
| `emu/patches.py` | Fixes for DED bugs, applied to the emulator's loaded image with `run.py --fix NAME` (DED's file is not changed). `endglyph`: end glyphs on blocks lost in segment edits (see "The 4.05.10 letter's bundle and endpoint problems") |
| `emu/tools/redraw.py` | `python redraw.py DRAWING OUT.keys [--list FILE]`: writes the DED keystrokes (typed coordinates throughout) that redraw an existing page; `--compare SAVED` checks the redrawn page against the original. Made `emu/root/USER/LS290/1.DRAW` from Daisy's 74LS290 page (manual, section 13) |
| `emu/tools/video.py` | `python video.py OUT.webp DRAWING --root DIR` (or `OUT.mp4`, with imageio-ffmpeg installed): films DED redrawing a page (redraw.py's commands, with each point reached by moving the cursor as a person would, and keys typed one at a time), with a pointer and a caption line of the keys and buttons. `emu/videos/ls290_drawing.webp` and `.mp4` are the 74LS290 page (10 minutes) |
| `emu/tools/rettrace.py` | `python rettrace.py "<keys>" SEG:OFF[,…] [--root DIR]`: runs DED in the emulator and prints each call of the given procedures (DED segment numbers, near or far) with the value they return in AX |

### Re-running

```
python omf86.py <DED> work
analyzeHeadless ghidra DED -import work\seg\001.bin -overwrite -loader BinaryLoader ^
    -processor "x86:LE:16:Protected Mode" -cspec default -noanalysis ^
    -scriptPath . -postScript LoadDED.java work out DEREAD+DELOAD
analyzeHeadless ghidra DED -process 001.bin -noanalysis -scriptPath . -postScript FixJumpTables.java ALL
analyzeHeadless ghidra DED -process 001.bin -noanalysis -scriptPath . -postScript ExportDED.java out DEPRT+DETEXT
```

To export every module, give the prefixes `A+B+C+…+Z`. All 247 modules with code are in `out/`.

### Jump tables

PL/M-86 compiles `DO CASE` as `SHL BX,1 ; JMP word ptr CS:[BX + table]`. Ghidra's analysis did not follow these
jumps. It disassembled the table words as instructions, and the decompiler ran on into data. 1,664 bad-data markers
in `DSHDSP` alone came from this, and `DEVFLT`'s C was unreadable. `FixJumpTables.java` finds the tables from the
raw bytes. It marks them as data, disassembles again from each function entry and case target, and adds the
references and a jump-table override. It also creates functions at call targets that were hidden behind tables
(for example 00bf:0179). DED uses three layouts:

| Layout | Count | How the table's end is found |
|---|---|---|
| jump, table, case bodies | 154 | the table ends where the lowest target begins |
| jump, case bodies, table (e.g. `DSHDSP`) | 9 | at the first word that does not point between the jump and the table |
| table, case bodies, jump (`DO CASE` on a function's result) | 5 | the targets lie between the table and the jump |

The hand-written assembly module `DISPLAY_WIRE` (`DSHWIR`) dispatches instead through four 4-entry tables in its
data segment (`JMP [BX + 0x25]`, `0x2d`, `0x35`, `0x3d`), one entry per route direction. That makes 172 tables in
71 modules, all with overrides. No exported module now has bad-data or unrecovered-jump-table warnings.

Module lists are separated by `+`, because the Windows launcher splits arguments at commas.

## The object module

- **Records:** 5,973, all with valid checksums.
  - **Types:** `6E` R-module header, `96` names, `98` segment definitions (long-term locatable form), `80` one
    header per source module (260 modules), `72` data (`[group index] [segment index] [offset u16] [bytes]`), `9C`
    fixups, `88` comment, `70` register initialisation, `8A` end.
  - **Segments:** 508 in all. 259 are code and 246 data, plus a stack and a memory segment. Every data record fits
    inside its segment.
- **Fixups:** all 6,376 are of one kind, a 16-bit segment base selected by segment index. In protected mode each
  becomes a selector. Written as the target's segment number, they make every far call resolve to the right module.
- **The compiler** is named in the comment record: `PLM86 … 03/28/85`.

## What has been established

**The object descriptor**, from the column headings and field sizes of DED's own debug dump (in `DEPRT4`'s data,
segment 120). The dump works on the in-memory copy, which has an opcode byte in front; in a drawing file every
offset is one less.

| Field | Size | In memory | In the file | Notes |
|---|---|---|---|---|
| OP CODE | 1 | 0 | (memory only) | opcodes: illegal, no_op, display, branch, end_seq, skip |
| SIZE | 2 | 1 | 0 | record length |
| TYPE | 1 | 3 | 2 | the decoder's "kind" |
| ID | 1 | 4 | 3 | the decoder's "sub" |
| VISIB | 2 | 5 | 4–5 | 16 bits. The decoder had read only byte 4 as VISIB; byte 5, set to 0x20 on the 1985 sheet, is its high byte |
| ATTRIB | 2 | 7 | 6–7 | zero in every drawing seen |
| ADR_MODE | 1 | 9 | 8 | inline, pointer, indexed, library, empty. Components are 3, library |
| ORIGIN X, Y | 2 + 2 | 0A, 0C | 9, 11 | the position |
| BODY INDEX | 2 | 0E | 13 | for a component, the name-table (library) index |
| SUBOBJ | 2 | | | relative offsets 04, 06, 08 in the heading |
| INDEX, LOCAL ID | 2 + 2 | | | |

**Enumerations**, as name tables in the same data segment, in order:

- object and address-mode names: area, wire, rect, comp, end_comp; inline, pointer, indexed, library, empty;
- sub-objects: symbol, parameter, name, end_point, connection, note, pinblk, parmblk, noteblk;
- directions: right, left, up, down, end. Route steps use 0–3 for right, left, up and down, and the `04` that ends
  every route is "end";
- text sizes: small, medium, large;
- font kinds: ascii_txt, graph_txt, graph_rot, graph_sym, graph_lin, matching the five font slots in the editor
  profile;
- object classes: pin, block, wire_bundle, wire_junction, external, dangling, name;
- pin and connector kinds: pin_dummy, pin_input, pin_output, page_bi_conn, page_in_conn, page_out_conn,
  hier_bi_conn, hier_in_conn, hier_out_conn, pin_tristate, pin_passin, pin_passout, pin_passbi, pin_bidir,
  pin_conn, input, output, tri_state, bi_direction, no_graphics, bpin_output, bpin_input, bpin_bi, pin_wire,
  pin_bundle, connector_pin.

**Per-type body fields printed by the dump:** text has FONT_ID[1], WIDTH[2], HEIGHT[2] and the TEXT. The others are
AREA FILL, ATTACH[2], BRUSH[1], ORIENT[1], LENGTH[2], EDGE_CODE[1], X_REL[2] and Y_REL[2], and library PARAMETER
with X_REL and Y_REL.

**The display mask.** DED's configuration table (`DECNFG`, segment 26) sets `VISIBILITY_MASK` to `0xFFFE` and has
`BORDER_VISIB` and `BORDER_TYPE` entries. An object is drawn when its VISIB shares a bit with the mask. Bit 0 is
not in the mask, which is why it never meant "visible". Default names, with VISIB 0, are never drawn unless turned
on.

### The numbering of the enumerations

The name tables are one table of 84 far pointers at offset `0x78` of `DEPRT4`'s data. The dump prints each
enumeration through one routine, `DEPRT3`:0002, called with a table address, a count and a value. The value is a
field of the descriptor or body. So each call fixes both a field and its numbering, and all of them number from 0:

| Field (offset in memory, in the file) | Values |
|---|---|
| OP CODE (0, —) | 0 no_op, 1 display, 2 branch, 3 end_seq, 4 skip |
| **TYPE (3, 2): the sub-object type** | **0 empty, 1 symbol, 2 parameter, 3 name, 5 end_point, 6 connection, 7 note, 8 pinblk, 9 parmblk, 10 noteblk** |
| ADR_MODE (9, 8) | 0 inline, 1 pointer, 2 indexed, 3 library |
| text body, byte 3 | FONT_ID: 0 ascii_txt, 1 graph_txt, 2 graph_rot, 3 graph_sym, 4 graph_lin |
| byte 3 of another body | size: 0 small, 1 medium, 2 large |
| route step, byte 0 | direction: 0 right, 1 left, 2 up, 3 down, 4 end |
| connection end, byte 4 (CONNECT_TYPE) | 0 pin, 1 block, 2 wire_bundle, 3 wire_junction, 4 external, 5 dangling, 6 name |
| connection end, byte 5 (PIN_ATTRIB) | pin kind: 0 pin_dummy … 14 pin_conn (15 values, in the table's order) |
| pin record, byte 16 (block pin) or 0E (symbol pin): PIN_TYPE | 0 pin_dummy, 1 pin_wire, 2 pin_bundle, 3 connector_pin |
| pin record, byte 17 (block pin) or 0F (symbol pin): ATTRIB | 0 input, 1 output, 2 tri_state, 3 bi_direction, 4 no_graphics, 5 bpin_output, 6 bpin_input, 7 bpin_bi |

(Corrected November 2026: the first two rows were labelled "pin body" and the last two "connection body". The
routines that print them, `DEPRT4` 0077:0dad and 0077:0f75–1088, show the opposite; see "Connectivity". A symbol's pins
in fact hold the pin-kind numbering at byte 0F (1 input, 2 output, 13 bidir), which `DED` copies into connections
as it is. The dump prints that byte with the 8-value table all the same.)

What this settles about the drawing files:

- **The decoder's "kind" is the sub-object type.** Components and wires carry a symbol (1). Text is a parameter
  (2), a name (3) or a note (7).
- **For a name, ID is the class** that DED's VISIBILITY command calls NREGULAR (0, user-defined), NDEFAULT (1, the
  automatic `XCMPnn`/`XSIGnn`) and NGLOBAL (2, `GND`/`VCC`).
- **For a parameter, ID is its code** in Daisy's `/PROJECT/PARAM` file
  (`../Disk_Images/extracted/…UNK04__FL6/PROJECT/PARAM`). Every value in the 141 drawings
  fits its name:
  - `01` WIDTH and `02` CONTS for buses (`8`, `IB(0:7)`);
  - `1D` TYPE, `25` VALUE (transistor sizes such as `50/3`) and `AE` LREF (library cell, `DL`);
  - `E4` PART_NM (`74LS32`) and `E5` PHY_LOC (`U10`);
  - `0E` DT, `FD` SHT, `FE` WD, `FC` SRL and `FB` AS: timing;
  - `A1` CTL, `AB` MPW and `AF` NUMBER;
  - `66`–`6D` B1–B8: the sheet border's title-block fields (designer, dates, sheet number, revision).

  Only `C4` and `F8` are not in this release's PARAM file.
- **A record header is DED's descriptor without its opcode byte:** `[SIZE u16] [TYPE] [ID] [VISIB u16] [ATTRIB u16]
  [ADR_MODE] [X i16] [Y i16]`, then, for address mode 0 (inline), the body. A body is `[OP] [SIZE u16]` followed by
  its fields. Text is `[FONT_ID] [WIDTH u16] [HEIGHT u16] [characters, 16 bits each]`. For example `XCMP48` is
  FONT_ID 1 (graph_txt), 6 wide, 1 high. The decoder's old "count, 00 01 00" pattern is WIDTH and HEIGHT.
### Wires (November 2026)

A wire is a symbol object (TYPE 1, ADR_MODE 0, inline) in a wirenet or bundlenet frame, with VISIB in the wire
(`0x08`) or bundle (`0x10`) class. Its body is a **composite** (body type 3), the same structure DED uses for any
inline symbol. All 33,439 live wires in the 141 drawings parse exactly as follows:

```
object      [OP 1] [SIZE u16] [TYPE 1] [ID 0] [VISIB u16] [ATTRIB u16] [ADR_MODE 0] [X i16] [Y i16]   X, Y = origin
body        [3 comp] [SIZE u16]
  piece     [X_REL 0] [Y_REL 0]   [1 wire] [SIZE u16] [BRUSH]  steps [ORIENT] [LENGTH u16] [EDGE_CODE] ... [4 end]
  piece     [X_REL 0] [Y_REL 0]   [0 area] [SIZE u16] [FONT_ID 4] [WIDTH 1] [HEIGHT 1] [character u16]
  piece     [X_REL] [Y_REL]       [0 area] [SIZE u16] [FONT_ID 4] [WIDTH 1] [HEIGHT 1] [character u16]
  comp_end  [X_REL] [Y_REL]       [5]
```

- **Read from the code.**
  - **The pieces:** `DEFI17` (0142:0002) walks a composite's pieces: the first at body + 3, each piece's body type
    at +4 and its SIZE at +5, counting from its X_REL.
  - **Drawing:** `DSHDSP` 00bf:039c draws each piece at the object's origin + (X_REL, Y_REL): text (area) bodies
    with the text code, routes through `DSHWIR`, rectangles. It stops at body type 5 and does not use comp_end's
    position.
  - **Validation:** `DEVAL4` (00a1:0230) checks that the piece sizes plus 8 equal the composite's SIZE and that
    the last piece is followed by a 5.
  - **Names:** DEPRT4's dump names the body types (`area`, `wire`, `rect`, `comp`), the piece positions
    (`X_REL[2]`, `Y_REL[2]`) and the terminator (`comp_end`).
- **The end glyphs are one-character texts** in font 4, `graph_lin`: `LINE.FONT`. The first is drawn at the
  origin, the wire's start; the second at its own offset, which is the route's far end in every wire. The
  characters are line-font codes: a plain line end (3, 6), a junction dot (`B2`–`B5`), an arrowhead (`C1`, `C5`,
  `7A`, `80`), or flagged and triangular ends (`33`, `6F`, `8C`). The arrows fit DED's WIRE command, which gives a
  wire end an attribute: Input, Output, Bidirectional or Tristate.
- **Correction (November 2026).** The decoder had read these pieces as two 14-byte "end items"
  `[OP 0][SIZE 14][TYPE 4][ID 1][VISIB 0x0100][ATTRIB][ADR_MODE][X][Y]`. Its "TYPE 4, ID 1, VISIB 0x0100" were
  FONT_ID 4, WIDTH 1 and HEIGHT 1. Its "ATTRIB high byte" was the character. Its "X, Y" were the *next* piece's
  X_REL and Y_REL. So it paired each glyph with the wrong position. It drew the origin's glyph at the far end, and
  the far end's at the origin, in every wire. What it took for the start item's own position was comp_end's.
  Paired correctly, every plain line glyph (3 horizontal, 6 vertical) lies along the step it ends: 15,448 at
  origins and 14,239 at far ends. The "17% across their step" puzzle came from the swap.
- **The route format is from DED's own printer** (`FUN_0077_0554` in `DEPRT4`). It prints BRUSH from the size table
  (small, medium, large), then for each step ORIENT from the direction table, LENGTH and EDGE_CODE.
- **BRUSH** is 0 for wires and 1 for buses: the line weight.
- **ORIENT** 0 right, 1 left, 2 up, 3 down, 4 end. The wire display, `DSHWIR`, masks it with `0x7f`; bit 7 marks a
  step that moves without drawing. No wire in the drawings has one.
- **EDGE_CODE is an index into `LINE.FONT`'s table**, the glyph drawn where the step starts. Only six values occur:
  3 (horizontal), 6 (vertical), 9 (┌), 12 (└), 15 (┐) and 21 (┘). The table holds each piece in three weights, so
  a bus, with BRUSH 1, uses the same codes and is drawn one weight heavier. When a wire is rotated or mirrored,
  `DEOB12` (01a2:0a97) remaps each ORIENT and recomputes the EDGE_CODE from the previous and new directions
  (`DEWR10`).
- **`DEWR10` (01e0:0002)** gives the EDGE_CODE from the previous and the current ORIENT, by its two jump tables
  (read from the raw bytes):

  | previous \ current | 0 right | 1 left | 2 up | 3 down |
  |---|---|---|---|---|
  | 0 right | 3 | 3 | 21 ┘ | 15 ┐ |
  | 1 left | 3 | 3 | 12 └ | 9 ┌ |
  | 2 up | 9 ┌ | 15 ┐ | 6 | 6 |
  | 3 down | 12 └ | 21 ┘ | 6 | 6 |

  Every step after the first matches it in all 33,439 wires, and every step of the line records in symbols
  matches it too. A first step is the straight piece in its own direction, or in 7,223 wires a corner.
- **First-step corners come from splitting a wire at a junction (November 2026, from the code).**
  - **New routes start straight.** Both route builders give a new wire's first step the straight piece:
    `DEWRUT_0345` (00b1:0345) uses 3 or 6, and `FUN_00ad_06bf` uses `DEWR10(o, o)` when there is no route before
    it. When `06bf` appends a route to an existing one (`FUN_00ad_0837` joins up to three: an extended wire, the
    new route, the wire at the far end), it does compute the corner, `DEWR10(new, previous)`. But that corner is a
    later step of the joined wire.
  - **The split copies the step unchanged.** When a new wire meets an existing one in a T, `FUN_0017_0303` splits
    the existing wire in two. The second half is a copy of the original's steps from the hit step *k* onward,
    EDGE_CODE included. Only step *k*'s length is rewritten: set to the remaining part when the split falls inside
    the step, left whole when it falls on a bend (descriptor byte 0x0d = 2). So whenever *k* follows a bend, the
    second half starts with that bend's corner.
  - **Checked.** All 7,223 first-step corners start at a junction (their origin end is wire_junction). In 5,964
    the corner is exactly the bend from the last direction of the wire ending there, a split on a bend. In 1,147
    that wire runs straight on in the same direction. There the split fell inside the step, and the half has
    inherited a corner that belongs to a bend further back. DED does not recompute it, so the glyph is stale. The
    other 112 involve halves split again later, or no wire ending there.

  So the first-step EDGE_CODE is not always the glyph at the wire's start. The renderer draws lines from ORIENT
  and LENGTH and is not affected.
- **Symbols use the same structure.** A compiled symbol (`.COBJ`, and the copies stored in each drawing) is a
  composite body. Its tile blocks are text pieces (fonts 1–3, graph_txt, graph_rot, graph_sym). Its line records,
  in the sheet borders, are route pieces whose "tag" byte is this EDGE_CODE (see `../../Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings/README.md`,
  "Line records in symbols").
- **A new wire** is built by `DEWRU1` (00af:0002) as a 19-byte object with a plain route body
  (`[1 wire] [SIZE 5] [BRUSH] [4 end]`). It becomes a composite when it is connected (below).
- **How a wire gets its composite** (read from the code):
  1. The WIRE command builds a plain route (`DEWRU1`, below).
  2. When the wire is connected into its net (`DECNCT_2e09`, 0017:2e09), `DELECT_06df` (0051:06df) turns the route
     into the composite in place. It moves the steps 7 bytes along and writes the composite header, the route
     piece's position (0, 0) and its header. It grows the object by 0x28 bytes: the composite and piece headers,
     two empty 14-byte glyph slots, comp_end's 4 bytes and the 5.
  3. `FUN_0017_13ad` fills the two glyph slots, one call to `DELECT_134d` (0051:134d) per end. Each writes
     X_REL = end − origin, the text body `00 0e 00 04 01 00 01 00` (SIZE 14, font 4, 1 × 1) and the character. The
     character is chosen by what lies at that end: a plain end piece (`DEWR06`), a pin's mark on a block or
     component, or a junction dot (`FUN_0051_103a`, `DELECT_0ee6`, codes `B2`–`B9`) where it meets another wire.
  4. It then appends the 32-byte connection object (OP 4, TYPE 6) after the wire.
- **comp_end's Y_REL is never written.** `DELECT_06df` ends:

  ```
  0051:07c9  MOV byte ptr ES:[BX + 0x20],0x5     comp_end's 5
  0051:07d4  MOV word ptr ES:[BX + 0x1c],AX      AX = 0: comp_end's X_REL
  0051:07db  MOV word ptr ES:[BX + 0x1c],AX      the same word again; 0x1e, its Y_REL, is never written
  ```

  The second store was surely meant for offset 0x1e: a slip in DED's source. So comp_end's X_REL is 0 in all
  33,439 wires. Its Y_REL holds whatever was already in memory where the wire grew: 0 in fresh space (12,400
  wires), otherwise bytes of earlier objects, often other wires' glyph codes (`B2`–`B5`, 3, 6…). The "(0, 37)" of
  the SAMP wires is such a leftover byte pair, `25 00`. When `DECNCT` splits a wire at a junction (`FUN_0017_0303`),
  it copies the old wire's tail, comp_end included, into both halves, so the leftover bytes spread to them. Nothing
  reads the value: `DSHDSP` stops at the 5, `DEFI17` never returns it, and `DEVAL4` only counts its length.

### Connectivity (November 2026)

Each wirenet or bundlenet frame holds one **connection object** (OP 4 skip, TYPE 6) after its wires. It records
what each end of each wire touches. Read from DED's dump of it and the code that builds it:

```
object   [OP 4] [SIZE u16] [TYPE 6]  10 bytes left as they were (ID, VISIB, ATTRIB, ADR_MODE, X, Y)
body     NUM_NODES[2] WIRES[2]
         per wire, two ends (the wire's origin, then its far end), 7 bytes each:
           ID[2] PIN[2] CONNECT_TYPE[1] PIN_ATTRIB[2]
         per node: CONNECTED_WIRES[2] x 4
```

- **The dump** (`DEPRT4` 0077:0b5x, with 0077:0dad for one end) names the fields: `NUM_NODES[2] WIRES[2] ID[2]
  PIN[2] CONNECT_TYPE[1] PIN_ATTRIB[2]`, `WIRE%D`, `NODE%D … CONNECTED_WIRES[2] = %D, %D, %D, %D`. It prints
  CONNECT_TYPE from the table pin, block, wire_bundle, wire_junction, external, dangling, name, and PIN_ATTRIB from
  the 15 pin kinds (pin_dummy … pin_conn) and in hex. It steps 7 bytes per end and 8 per node.
- **The builder** is `FUN_0017_13ad` in `DECNCT`, the same routine that gives a wire its end glyphs (see "Wires").
  It fills a 32-byte template at DS:0x10e: OP 4, SIZE 0x20, TYPE 6, NUM_NODES 0, WIRES 1. It then fills the two
  ends at 0x120 and 0x127 with `DELECT_0002` (0051:0002), passing the frame found at each end of the wire, and
  appends the template after the wire. The header's ID to Y (0x112–0x11b) are never written. So in the files
  they hold leftovers: all ten bytes are zero in 3,388 of the 13,891 objects; the rest hold bytes such as
  `E5 E5`. This one-wire object is only for a wire that touches no other wire.
- **Joining nets: DED never edits a connection object in place.** It builds a new frame for the whole net, with a
  new connection object, then frees the old frames. Which routine does this depends on what the new wire's ends
  land on (all in `DECNCT`; read from the code):
  1. **On no wire** (pins, blocks, open ends): `FUN_0017_13ad`. It builds a new one-wire net from the template
     above.
  2. **On a wire of one existing net, making a T** (`FUN_0017_19e6`):
     - **The new frame** is the old net's objects, with the new wire in place of the wire it lands on (number *k*).
       `FUN_0017_0303` then splits wire *k* in two at the junction, and the two halves are put just before the
       connection object.
     - **Its connection object** is the old one, edited:
       - entry *k* is refilled for the new wire by `DELECT_0002`, once per end;
       - two entries are added for the halves, W+1 and W+2. Half one keeps the old origin end and half two the old
         far end; each gets a wire_junction end (CONNECT_TYPE 3) at the new node, N+1;
       - in the old nodes, each reference to *k* is changed to the half that now holds that end;
       - a node `[k, W+1, W+2, 0]` is appended. So WIRES += 2, NUM_NODES += 1 and SIZE += 0x24.

     A junction end's ID is set to the frame's ID, which is why every wire_junction end points at its own net.
  3. **On wires of two different nets** (`FUN_0017_25e5`; the same net twice is refused, error `-0x229`):
     - **A work frame** large enough for both nets is allocated (`DEFR04_06cf`). `FUN_0017_0c7c` copies each net's
       wires into it, except the one hit, and splits the hit wire (`0303`). The joining wire comes last.
     - **The new connection object** starts from net A's header, with NUM_NODES and WIRES set to 0.
       `FUN_0017_09b1` appends each net's wire ends in that order, dropping the hit wire's entry. It adds the two
       halves' entries, which meet at a new node, and shifts net B's node numbers by A's NUM_NODES + 1.
       `DELECT_0002` fills the joining wire's ends: node A.N+1 at net A, node A.N+B.N+2 at net B.
     - **`FUN_0017_07e8`** copies each net's nodes. It renumbers their wires (removed wire: the half that holds
       that end; later wires: shifted down one; net B's: offset by A's count) and appends the new node
       `[half, half+1, joining wire, 0]`.
     - **SIZE** is then set to NUM_NODES × 8 + WIRES × 14 + 0x12, and `FUN_0017_075f` copies each net's other
       objects.
     - **The final frame** gets the exact size and its CLASS (`DEWRUT_0626`: 3 wirenet or 4 bundlenet). Every
       wire_junction end's ID is set to the new frame's ID, the work frame is freed (`DEFR05`), and the old frames
       go on the undo list (`DEPG02`).

  Both keep WIRES = 2 × NUM_NODES + 1: a T adds two wires and one node, and joining two nets adds three wires and
  two nodes. In the files, the last node of 3,522 of the 3,659 nets with nodes has the shape `[k, h, h+1, 0]`, and
  wires *h* and *h*+1 meet at it, end to start. Earlier nodes have been renumbered by later edits.
- **Texts are attached by a word after their characters** (at body + 0x16 + WIDTH × HEIGHT × 2, the dump's
  SUBOBJ). `FFFF` attaches the text to the frame's item as a whole. Any other value is the index, counting from 0,
  of a part of that item:
  - **In a net it is a wire index.** When a net is rebuilt, `FUN_0017_075f` loops over the old wires with a
    counter from 0 to WIRES − 1, and `DEDISC_0002`/`004e` (0025:004e) moves each text whose word equals the counter
    to the wire's new index. The joining wire's texts get WIRES − 1, the last wire (`FUN_0017_25e5`).
    `DEDISC_0ab2` gives a wire's index as its position among the frame's objects, counting from 0; wires come
    first in a net's frame.
  - **In a component it is a pin index.** `DETEXT` (`out/DETEXT_18_DEC_84.c`, line 1117) sets the word back to `FFFF` when
    it is at or above the symbol's pin count.
  - **`DEVFLT`** (00a7:0002) and `DECHNG`, `DEFNDT_07be` select texts by it: `FFFF` versus attached, or one
    index.

  So **a word of 0 attaches the text to the first wire** (wire 1 in the connection object's numbering, which counts
  from 1). It is not a missing value. In the files it is `FFFF` on all 14,060 names and parameters in nets and on
  281 notes. 115 notes are attached to a wire:
  - 72 hold 0. 45 of them are in one-wire nets, where 0 is the only wire.
  - 43 hold 1 to 6, each less than their net's number of wires.
  - Counting from 0, the attached wire is the one nearest the note for 96 of the 115. Counting from 1 fits only 6.

  **In a component it is the index of a symbol pin**, counting from 0 in the symbol's pin list. It is set when a
  text is placed (`DETSEL_0547`, 0095:0547). That routine calls `FUN_0095_00e5` with the picked frame. If the call
  fails, or the text command does not ask for attachment, the word is `FFFF`. `00e5` chooses by the frame's
  CLASS and by **how the designer gave the target** (byte 0x28 of the editor state; see "Target modes" below):
  - **mode 0, by point (also modes 2 and 4):** for a component, `DEFNDT_08e0` (002f:08e0) returns the index of the pin whose position
    (component origin + the pin's X, Y) equals the indicated point exactly, or fails. For a net, `DEFNDT_00e6`
    finds the wire under the point and counts the wires before it. For a block, `DETSEL_0002` is used;
  - **mode 5, by pin number:** `DEFI24_0002` takes the pin whose NUMBER byte (pin record byte 5) equals the number
    typed, and moves the text's point to that pin. `DEFI24_00d6` does the same for a block's pin objects (byte
    0x1d), returning the pin's ID;
  - **mode 3, by pin name:** `DEFI24_01fe` (component) and `016b` (block, name at 0x1e) do the same, matching the
    name.

  In the files, 2,035 component texts carry a pin index, all below their symbol's pin count; the indexed pin is
  the one nearest the text in 1,941. They are parameters `AF` NUMBER (1,265: the package pin numbers), `25` VALUE
  (316), `FE` WD (176), `FD` SHT (101), `AB` MPW (63) and `FC` SRL (21), plus 93 notes. 532 parameters hold 0, the
  first pin. Names, and all other parameter codes, hold `FFFF`.

  **In a block it is the ID of a block pin** (a pinblk object, TYPE 8), read from `DEBPIN`, the block-pin command:
  - **`FUN_000f_17e6`** renumbers a block's pins. It walks the pin objects in order and gives each the next ID from
    0 (the object's ID byte). Through `FUN_000f_1768`, every text whose word equals that pin's old ID gets the new
    one. The new value is marked with `0x8000` so it is not renumbered twice, and the marks are cleared at the end.
  - **`FUN_000f_18b9`** and **`FUN_000f_1951`** delete a pin. They size and copy the block's frame without the pin
    object and without every text whose word equals its ID, so a pin's label goes with it.

  So a block note holding 0 is the label of the block's first pin. In the files, pin IDs run 0, 1, 2… in object
  order in all 509 block frames. All 585 block notes with a word other than `FFFF` (115 of them holding 0) name a
  pin that exists, and that pin is the one nearest the note. 569 of them read exactly the pin's name: they are the
  pin labels. A block's names and parameters all hold `FFFF`.

  **Which texts get attached is the designer's choice in the TEXT command** (`DETEXT`, input loop at 0091:14c5).
  It switches on the kind of input, which `DEINPT_0a1c` returns; the kind names are in `DEINPT`'s data at 0x30:
  MARK, PLACE, SELECT, EXTRACT, DEFINE, CONFIRM, EXECUTE, CANCEL, IDENTIFY, MACRO.
  - **SELECT (kind 2)** calls `DETSEL_0547` with its attach flag 0. That sets the word to `FFFF`, the whole item.
  - **IDENTIFY (kind 8)** calls `DETSEL_0f8c`, which calls `DETSEL_0547` with the flag `FF`. It attaches the text
    to the part at the indicated point, through `FUN_0095_00e5` as above.
  - **For a block, by point,** that is `DETSEL_0002` (0095:0002). It walks the block's pin objects (TYPE 8) and
    returns the ID byte of the one whose X, Y equals the point. If there is none it fails (`FDBB`) and the word
    stays `FFFF`.

  These routines do not check the text's type in the by-point mode, so a block name placed with IDENTIFY on a pin
  would carry that pin's ID. (`DETSEL_0547` refuses only one case: target mode 1 for a text that is not a
  parameter.) None in the archive does: all 509 block names (and all 941 block parameters) were placed with
  SELECT or away from a pin, and only notes were placed on pins.
  The pin ID is also what a connection end records as PIN for a block (see the table above).

  **Target modes** (corrected November 2026; this byte was first taken for a configuration value). For SELECT
  and IDENTIFY, `DEINPT` (`FUN_004b_0924`, case table at its data 0xf4: IDENTIFY is handled as SELECT) reads the
  target into the editor state: the point at +0x20 and a mode at +0x28 (`FUN_004b_076f`).
  - **A cursor point** gives mode 0.
  - **Typed text** is classified by `DEINPT_0608` (004b:0608) from its first character:

    | Typed | Mode | Used in `FUN_0095_00e5` as |
    |---|---|---|
    | a cursor point | 0 | by point |
    | `/name` | 1 | a parameter's name (below) |
    | `^…` | 2 | by point (not implemented; see below) |
    | `:name`, or any text that is not a number | 3 | a pin by name |
    | `[…` | 4 | by point (not implemented; see below) |
    | `!n`, or a plain number | 5 | a pin by number |

  - **Mode 1, `/name`, names a parameter.** `DETSEL_0547` accepts it only when the text being placed is a
    parameter; otherwise it returns `FDBD`. It then calls `DEFNDT_0653` (002f:0653), which looks the typed name up
    with `SYML_0090` in the name table at +0x7a of the editor state. The first byte of the entry found becomes the
    text's ID byte, which for a parameter is its PARAM code (`FE8C` if the name is unknown). `FUN_0095_00e5` then
    keeps the text's word if it already holds an attachment; if the word is `FFFF`, it tries the by-point lookup
    and ignores a failure. So `/WD` on a component's text gives (or changes) the parameter code WD and leaves the
    pin it is attached to. `DEFNDT_06ee` echoes the parameter's name on the screen afterwards.
  - **Finding the frame.** Every command that picks an item (FIND, TEXT, WIRE, DELETE, CHANGE… 17 modules) does it
    through `DEFI22_0267`, which calls `DEFI22_0002` (014c:0002). That routine switches on the same mode:

    | Mode | `DEFI22_0002` | Result if nothing is found |
    |---|---|---|
    | 0, point | `DEFI01`: the frame at the point | `FDD4` |
    | 1, `/` | refused at once | `FDBD` |
    | 2, `^` | refused at once | `FE61` |
    | 3, name | `DEFI02`: the frame whose name matches | `FDD2` |
    | 4, `[` | no case: nothing is searched, so nothing is found | `FEF9` |
    | 5, number | `UTNTX1` parses it, then `DEFI13`: the frame with that ID (`FEF8` if it isn't a number) | `FDD3` |
    | other | | `FE6E` |

    The FIND command (`DEFINC`, 002b:0d6e) confirms the meanings in its message (`FUN_002b_0909`): "Begin search
    for … at cursor loc (%D,%D)" for mode 0, "by name %S" for 3 and "by ID %S" for 5. It falls back to mode 6,
    " on page", when a point finds nothing. For modes 1, 2 and 4 it has no message and returns `FE6E`.
  - **So modes 2 and 4 are not implemented in this release.** `DEINPT_0608` still recognises `^` and `[`, but
    nothing in the code acts on them: `^` is refused, and `[` finds nothing. The prefixes were evidently reserved
    for selection methods DED never got. In the TEXT command's IDENTIFY, a typed target is applied within the frame
    already selected (`DETSEL_0547` skips `DEFI22` when the mode is not 0). There, modes 2 and 4 fall through
    `FUN_0095_00e5` to the by-point lookup at the last cursor point, like mode 0.
  - **Mode 6, "on page", is internal to FIND** (`DEFINC`; main loop `DEFINC_124f`, 002b:124f). It is never typed.
    - **How FIND works.** DEFINE (input kind 4, `FUN_002b_0b47`) sets the class to search for from the typed
      keyword. The keywords are in `DEFINC`'s data at 0x103: `W` wirenet, `C` component, `CE` cell, `B` bundlenet,
      `BL` block, `E` external, anything else all classes (with the help line "SELECT FROM [Wire, Component, CEll,
      Bundle, BLock, External]" when the keyword is not recognised).
    - **SELECT (kind 2, `FUN_002b_0d6e`)** looks for the target with `DEFI22_0267` and the typed mode. If a point
      (mode 0) finds no frame, FIND reports " -> found 0." and switches the mode to 6. It then prints "Begin search
      for <class> on page" and searches the whole page. A typed name or ID that finds nothing ends the search
      instead.
    - **The search step, `FUN_002b_0413`.** It walks the page's frames from the last match (`DEFI10`, restricted to
      the chosen class) and tests each by the mode:
      - mode 0: the point lies in the frame's recognition area (`DEFI20` on X_ORG, Y_ORG, HEIGHT, WIDTH), then a
        finer hit test (`DEFI06`);
      - mode 3: the frame's name object (TYPE 3) matches the typed name (`DEFI15`);
      - mode 5: the frame's ID equals the typed number;
      - **mode 6: no test, so every frame of the class on the page matches;**
      - any other: `FE6E`.
    - **What happens to the matches.** `FUN_002b_056e` counts them (up to 0x7FFF), highlights the first through
      `FUN_002b_0088` (it sets the highlight bit in the ATTRIB of the frame's objects through `DEOB04` with `0x6000`
      and redraws them; see "ATTRIB bits 13–15"), and prints " -> found %D." (or "… before search stopped." if the user
      interrupts, code `FD9C`). Input kind 9 (MACRO, `FUN_002b_0fa6`) steps to the next match, wrapping round to the
      first. It moves the highlight and scrolls the view onto the frame (`FUN_002b_0297`, `DESCR1`).

    So "on page" lists every wirenet, component, etc. on the sheet, one at a time: what you get by pointing at
    empty space.
  - **The same numbers mean different things at the two levels.** For a frame, 3 is a name and 5 a frame ID; for
    a part of a frame (`00e5`), 3 is a pin name and 5 a pin number.
- **An end, `DELECT_0002`.** It is a DO CASE on byte 5 of the frame descriptor, the frame's CLASS (jump table at
  0051:008a: `0100 0121 009a 00ca 00b6 00dd 0100 0121`). ID is always the frame's ID (descriptor word 3):

  | Frame CLASS at the end | CONNECT_TYPE | PIN | PIN_ATTRIB |
  |---|---|---|---|
  | 2 component | 0 pin | the pin's index in the symbol | that pin's type from the symbol (`DEEX04` 011e:0002: word 0F of pin record *n*) |
  | 5 external (connector) | 4 external | the same | the same |
  | 1 block, 7 cell | 1 block | the ID byte of the block's pin object (TYPE 8, pinblk) at that point, or `FFFF` if none | that pin's ATTRIB byte (0x2f) recoded 0→1 input, 1→2 output, 2→9 tristate, 3→13 bidir; with no pin object, from the side of the block the wire meets (left or top 1, right or bottom 2), unless the wire has an attribute (`DELECT_0806`, `0898`, `FUN_0051_0b93`) |
  | 3 wirenet | 3 wire_junction | the node number, counting from 1 | 0 |
  | 4 bundlenet | 2 wire_bundle if a wire is being drawn, 3 wire_junction if a bus is (see below) | | 0 |
  | none | 5 dangling, with ID 0 | 0 | 0 |
  | 0 empty, 6 area | 5 dangling | | |

- **The bus flag (November 2026).** The choice between wire_bundle and wire_junction depends on byte 3 of the
  editor state (the block at context + 2): 0 while a wire is drawn, 1 while a bus (bundle) is. The command
  interpreter (`DEMAIN`, 0059:05e1) sets it from the entry of the command typed. It copies the entry's byte 0x0f
  into state + 1, the command code `DEDCMD` switches on, and its byte 0x10 into state + 3; WIRE and BUNDLE thus run
  the same code (`DEWIRE`) with this byte telling them apart. (The command table itself is outside DED; it was
  not identified in the release-disk menu files.) Everything that differs between wire and bus reads it:
  - `DEWRTN` makes the new net's frame CLASS 3 (wirenet) when it is 0 and 4 (bundlenet) when it is 1;
  - `DELECT_134d` chooses the end glyph's weight from it;
  - `DECNCT` (`FUN_0017_19e6`, 0017:1606) joins a new wire's end into the net it touches only when the kinds
    agree: a wire into a wirenet, or a bus into a bundlenet. Otherwise the end only records a connection;
  - `DELECT_0002`, for an end on a bundlenet: a wire drawn onto a bus gets CONNECT_TYPE 2, wire_bundle, with ID
    the bus net's frame. The wire stays in its own wirenet: it **taps** the bus. A bus drawn onto a bus gets 3,
    wire_junction, and the two buses are one net. On a wirenet the end is always a junction.

  In the files, every end of a wire (BRUSH 0) on a bus net is wire_bundle with the bus net's ID (851). Every end of
  a bus (BRUSH 1) on a bus net is a junction of its own net (54). No bus ends on a wire net.
- **CONNECT_TYPE 6, name,** is set by `DEFNDT` (002f:01a7) when a net's name is attached at a wire's dangling end.
  It finds the net's connection object, changes that end from 5 to 6 and redraws the end's glyph. `DEFNDT_0556`
  turns them back to 5. Their glyphs differ: named ends use `21`, `33`, `3C`, dangling ends `24`–`2E`.
- **Nodes** are the net's junctions. Their wire numbers count from 1 in the order of the frame's wire objects. Each
  junction end's PIN gives its node, and its ID is the net's own frame ID.

Checked on all 13,891 nets of the 140 readable drawings:

- every wirenet and bundlenet frame has exactly one connection object, and WIRES equals its number of wires;
- every end's ID is a live frame whose CLASS fits the CONNECT_TYPE as above (65,314 of 65,314; plus 428 dangling
  ends and 1,136 named ends with ID 0);
- component and connector ends: the symbol's pin *n*, placed with the part, lies exactly at the wire's end in 32,055
  of 32,057, and PIN_ATTRIB equals that pin's type in all 32,057;
- block ends: the pin object's ID and recoded ATTRIB match PIN and PIN_ATTRIB in all 2,690. The 394 ends with PIN
  `FFFF` all lie on the block's outline, where it has no pin object;
- junction ends: PIN is a node in 1..NUM_NODES, and that node lists the wire, in all 29,322. Every node lists three
  wires and leaves the fourth slot 0, so WIRES = 2 × NUM_NODES + 1 in every net. Each T splits a wire in two and
  adds the branch.

### The display test (November 2026)

Exported modules: `DEVFLT` (the VISIBILITY filter), the display modules `DSHDSP`, `DSHMOD`, `DSHMGR`, `DSHRDR`,
`DSHGLB`, `DSHTAB`, `DSHUTL`, `DSHOVR`, `DSHPRM` (display primitives, not parameters) and `DRAW_RECT`.

**The test is `DSHDSP` 00bf:000c.** It is called for each object with the object's descriptor and the view's
display mask (pushed from the display request at offset 8):

```
old   = VISIB;  VISIB &= 0x7fff
eff   = (VISIB & 0x4000) ? 0 : VISIB & 0x7ffe
if view scale != 1:  mask &= 0x841e          ; zoomed out: blocks, components, wires, bundles, 0x400 only
if eff & mask:              drawn
else if old & 0x8000 & mask: drawn
else: restore 0x8000, not drawn
```

- **The mask** is set in `DSHMOD` (00bd:04xx) to `0x7ffe`, or to `~view[0x16] & 0x7ffe` followed by a second pass
  over the `view[0x16]` classes with another drawing attribute (`0x80`/`0x81`). Both passes draw, so with default
  settings every class is drawn. The `DEDR` modules pass `0x7ffe` directly.
- **Bit 0 is never tested,** and parameters are tested like everything else. So the title-block fields (VISIB
  `0x0201`) and the parameters with VISIB `0x0200` or `0x2200` are all drawn. The earlier rule, "hide text whose low
  VISIB byte is 0", was wrong for the latter.
- **`0x4000` hides an object** whatever its classes.
- **Default classes, `DEVFLT` 00a7:0230** (a DO CASE on the sub-object TYPE, read once its jump table was marked;
  see "Jump tables"):

  | TYPE | VISIB |
  |---|---|
  | 1 symbol | by the CLASS of its frame (see "The file structure"): 1 block → `0x02`, 2 component or 5 external → `0x04`, 3 wirenet → `0x08`, 4 bundlenet → `0x10`, 7 cell → `0x400` (no drawing has a cell frame) |
  | 2 parameter | `0x200` |
  | 3 name | `0x20` |
  | 6 connection | `0x8018` (wire and bundle classes, plus the redraw flag) |
  | 7 note | `0x40` |
  | 8 pinblk | `0x02` |
  | 0, 4, 5, 9, 10 | error `0xfe9c` |

- **The VISIBILITY action, `DEVFLT` 00a7:03da,** applied to each object the filter selects:
  - mode 0, *on*: VISIB = the default class `| 0x2000`;
  - mode 1, *off*: VISIB = `0x8000`, or 0 if the object had no class bit. `0x8000` asks the display to erase the
    object; the display test then clears it, leaving 0;
  - mode 2: sets `0x2000` and stores a 3-bit value in ATTRIB bits 13–15 (`00a7:039e` swaps ATTRIB bits 0–2 and
    13–15, keeping `0x1ff8`), or with value 0 clears `0x2000` again (an object whose VISIB was exactly `0x2000`
    gets `0x8000`, to be erased);
  - mode 3: clears `0x2000` and ATTRIB bit `0x4000`.

  So **`0x2000` marks objects the VISIBILITY command has acted on**. The redraw after a command asks for class
  `0x2000` (`DEIDSH` with `0x2000`, or `0xa000` to include the erase flag). On the 1985 AMY top sheet nearly every
  object has `0x2000` plus its default class (wires `0x2008`, bundles `0x2010`, components `0x2004`, blocks
  `0x2002`, names `0x2020`, notes `0x2040`, parameters `0x2200`): VISIBILITY *on* was run over the sheet.
- **`0x8000` is the erase/redraw flag,** cleared by the display test after one pass.
- **`0x4000` hides an object while it is edited.** `DEOB11` (01a0:0002) sets it (when VISIB is not 0) or clears it.
  The WIRE command, for example, hides the working copy of the wire it is drawing this way.
- **Bit 0 plays no part in display.** In this release only the WIRE command's working copy is given it (VISIB 9 or
  `0x11`, `DEWIRE` 00ab:09ed); the finished wire gets 8 or `0x10`. A VISIBILITY command clears it (`&= 0x7ffe`,
  `DEVFLT` 00a7:05a3) on every object it walked. The 1983–84 sheets, made with earlier releases, have it on nearly
  every object (wires 9, components 5, blocks 3); the 1985 sheet, edited with this one, mostly does not.
- **The create commands write the default classes** too: `DECOMP` 4 for components, `DEBPIN` 2 for pin blocks,
  `DETEXT` `0x20` for names (0 for a default name), `0x200` for parameters and `0x40` for notes, `DETSEL` `0x200`.
- **The filter predicate** (`DEVFLT` 00a7:0002) selects objects by type through a per-type table, and parameters by
  ID (the PARAM code) and names by ID (the class), matching the TYPE and ID readings above. It also tests ATTRIB
  bit `0x4000`.

### ATTRIB bits 13–15: colour and highlight (November 2026)

The top three bits of an object's ATTRIB word are its drawing attribute, read from the code:

- **Colour is bits 13 and 15.** The COLOR command (`DEPCOL`, "LEGAL MACROS ARE: 0, 1, 2, 3 OR A VALID COLOR NAME")
  reads an object's colour as `ATTRIB & 0xA000` (`FUN_0065_021c`): 0 → colour 0, `0x2000` → 1, `0x8000` → 2,
  `0xA000` → 3.
  As a field *k* = bit 13 + 2 × bit 15, colour 1 of the COLOR command and the colour file is *k* = 0, colour 2 is
  *k* = 2 and colour 3 is *k* = 3. *k* = 1 (bit 13 alone) is never given as a colour: it is the **highlight
  colour** (see "The colour table" below).
- **Bit 14, `0x4000`, is blink** (corrected November 2026; earlier called "the highlight"). Daisy's help text for
  the DED configuration file (`DED_PROF.HELP`, release disk `DESENG10`) lists every `*_PROMPT_ATTRIB` item with the
  default "BLINK", hex `4000`. DED's own display code never tests this bit; it is passed to the screen service
  with bits 13 and 15. A FIND or COLOR highlight is `0x6000`: blink plus the highlight colour. In the notes below,
  "highlighted" for an ATTRIB of exactly `0x4000` therefore means blinking in the object's normal colour.
- **Bits 0–2 can hold a saved copy of bits 13–15**, so a temporary attribute can be undone:
  - **`DEOB04`** (0192:0002, asm; Ghidra's C is wrong here). "Saved" means `0x2000` set and `0x8000` clear.
    - Called with `0x6000` (highlight), it first saves bits 13–15 into bits 0–2 (`ROL 3 & 7`) and sets `0x2000`,
      unless they are already saved. Then it sets `0x4000`; with any value lacking `0x4000`, it clears it.
    - Called with 0 (restore), it moves bits 0–2 back (`ROR 3`) and keeps only `0xA000`, the colour. If nothing
      was saved, it just clears `0x4000`. Both the save and the restore return only these bits. The caller
      stores the result as the whole ATTRIB, so any other ATTRIB bits of a highlighted object are lost.
    - FIND (`FUN_002b_0088`) applies it to every object of a match: `0x6000` to highlight, 0 to restore.
  - **`DEVFLT` 00a7:039e** (COLOR and VISIBILITY mode 2). With a value *v*, ATTRIB becomes
    `(ATTRIB & 0x1FF8) | v | (old bits 13–15 ROL 3)`; with 0, it puts bits 0–2 back into 13–15. `DEPCOL_0660`
    highlights the chosen objects this way, with `0x4000`.
- **The display.** For each object, `DSHDSP` (00bf:0712) takes the display request's attribute for the object's
  TYPE (request + 0x0a + 2 × TYPE). `FUN_00bf_04f1` then picks the attribute to draw with:
  - if the request's word has bit 0 set, the request's word & `0xE000` (the request forces its own attribute);
  - otherwise, the object's own ATTRIB.

  The result goes unchanged to the drawing routines (text, wire, rectangle, composite) and from them to `SCRL`.
  `SCRL` is a 135-byte stub whose entries are all `MOV AH,0x0A ; MOV AL,n ; INT 0xD0 ; RETF`: the operating
  system's screen service. Which colour each value shows is set by DED's own colour map, which it loads into the
  display at start-up (see "The colour table"; corrected November 2026: this said the workstation set it).
- **The colour table.** Read from `DECOLR` (segment 0x1b) and checked against Daisy's own files (November 2026).
  - **Two files from the profile.** `DESIGN_COLOR_TABLE_REF` (Daisy's `/PROJECT COLOR_TAB`) names the colours the
    hardware can show; `DED_COLOR_INFO_REF` (`/PROJECT DED_COLOR`, the "Color Information File") picks DED's
    colours from it. Both are TEC text files. Copies are on the release disks (`DESENG05/PROJECT/CONFIG`, `UNK04__FL6/PROJECT`), and
    the AMY project's own colour file is `../../Atari_IC_Design/07_Schematic_Drawings/Daisy_Drawings_1985/Daisy_Project_Settings/DED.CLR.1`.
  - **Colours are 8-bit RGB, packed 3-3-2:** red in bits 0–2, green in bits 3–5, blue in bits 6–7. `COLOR_TAB`
    proves it: RED `07`, GREEN `38`, BLUE `C0`, YELLOW `3F`, MAGENTA `C7`, CYAN `F8`, WHITE `FF`, and also VIOLET
    `9F`, ORANGE `26`, TURQUOISE `B0`, GREY `A4`. The colours below scale each field linearly (the real output
    levels of the display are not known):

    | Name | Value | ≈ RGB |
    |---|---|---|
    | RED | `07` | `#FF0000` |
    | GREEN | `38` | `#00FF00` |
    | BLUE | `C0` | `#0000FF` |
    | YELLOW | `3F` | `#FFFF00` |
    | MAGENTA | `C7` | `#FF00FF` |
    | CYAN | `F8` | `#00FFFF` |
    | WHITE | `FF` | `#FFFFFF` |
    | VIOLET | `9F` | `#FF6DAA` |
    | ORANGE | `26` | `#DB9200` |
    | TURQUOISE | `B0` | `#00DBAA` |
    | GREY | `A4` | `#9292AA` |

  - **Twelve slots, in three groups of four.** The slot names are in `DECOLR`'s data at 0x180. Slot *g* × 4 + *k*
    holds the colour for drawing group *g* (0 symbol graphics, 1 lines, 2 text) at colour field *k*:

    | *k* | Symbols | Lines | Text |
    |---|---|---|---|
    | 0 (colour 1) | `SYMBOL_COLOR_1` | `LINE_COLOR_1` | `TEXT_COLOR_1` |
    | 1 (highlight) | `HT_FOREGROUND_COLOR` | `HT_BACKGROUND_COLOR` | `DUMMY` |
    | 2 (colour 2) | `SYMBOL_COLOR_2` | `LINE_COLOR_2` | `TEXT_COLOR_2` |
    | 3 (colour 3) | `SYMBOL_COLOR_3` | `LINE_COLOR_3` | `TEXT_COLOR_3` |

    The *k* = 1 column only stores the two highlight colours. Every group draws *k* = 1 in `HT_FOREGROUND_COLOR`,
    whatever its own slot holds.
  - **The colour map DED sends (`FUN_001b_0490`).** A message of class `0x0f`, code `0x73` (`SYSL_0009` on the
    mailbox at state + 0x4a), to the port whose handle is at `DECOLR` data 0x37e. +0x1a = 1, +0x1c = 16 entries,
    +0x1e = far pointer to 16 pairs (word index, word value). The index is a pixel value, group base + 8 × *k*,
    with bases 1 (symbols), 4 (lines) and 3 (text) from the table at data 0x270:

    | Pixel | 0 | 8 | 16 | 24 |
    |---|---|---|---|---|
    | +0 (background) | 0, black | `HT_BACKGROUND` | 0 | 0 |
    | +1 (symbols) | `SYMBOL_1` | `HT_FOREGROUND` | `SYMBOL_2` | `SYMBOL_3` |
    | +4 (lines) | `LINE_1` | `HT_FOREGROUND` | `LINE_2` | `LINE_3` |
    | +3 (text) | `TEXT_1` | `HT_FOREGROUND` | `TEXT_2` | `TEXT_3` |

    So a highlighted object (*k* = 1) is drawn in the highlight foreground, and the background under it in the
    highlight background. Before sending, DED refuses a highlight foreground equal to the background (error 264,
    "Background and foreground highlight cannot be the same color.") and any other slot equal to either highlight
    colour (243, "Fonts color cannot be the same as highlight color"). If either check fails, it restores the
    previous table.
  - **Start-up (`DEINIT`).** `DECOLR_0b14` reads the system block (`SYSL_013b`) and sets state + 0xe8 to `0xFF` when
    its byte 0x0f is 1: a colour display. Only then does DED do the rest:
    - `DECOLR_07cb` installs a built-in table (data 0x276: 12 × {name 20, value}, header {count 12, name 20, record
      22}) and sends it;
    - DED loads `COLOR_TAB` (`SYML_0009`; error 240 "Cannot load system design color table");
    - DED loads the colour file (error 253) and parses it with `DECOLR_0862`, then sends the map again.

    The built-in table, slot by slot: `PURPLISH_BLUE EA`, `LIGHT_WHITE BE`, `VIOLET DE`, `PINK 9F`,
    `LIGHT_GREEN 78`, `REDDISH_ORANGE 0F`, `YELLOWISH_BROWN 1F`, `BLUE F0`, `LIGHT_BROWN 66`, `dummy FF`, `GREY BF`,
    `LIGHT_YELLOW 7F`. Some of these names do not fit their 3-3-2 values (`BLUE F0` is a sky blue, `GREY BF` a pale
    yellow), and `PINK 9F` is `COLOR_TAB`'s `VIOLET`: the table is from an earlier palette.
  - **The colour file (`DECOLR_0862`).** Each line is a keyword and a value:
    - **a slot name and a colour name.** `FUN_001b_0002` finds the slot; `FUN_001b_00d2` looks the colour up in
      `COLOR_TAB` (state + 0xdc; error 242 "Undefined color in system design color table") and stores its name and
      value in the slot;
    - **an object keyword and an index 1–3** (error 252 "Object color index must be 1, 2 or 3"). Index 1 is stored
      as *k* = 0, 2 and 3 as themselves. At the end `FUN_001b_06f0` writes each one into the object type's
      `*_PROMPT_ATTR` configuration item, setting bits 13/15 (`FUN_001b_06be`: `((k<<1|k) & 5) << 13`) and keeping
      the blink bit. New objects take their ATTRIB from these items. That is why, as Daisy's help says, changing the
      file "will not affect existing drawings".

      The keyword tables are at data 0x000 for the symbol editor (`LINE`, `BOX`, `PIN`, `AREA`, `ORIGIN`,
      `PARAMETER`, `NOTE`) and 0xa8 for the schematic editor (`WIRE`, `BUNDLE`, `BLOCK`, `BLK_PIN`, `COMPONENT`,
      `EXTERNAL`, `NAME`, `NOTE`, `PARAMETER`). Each entry pairs a 9-character keyword with its configuration
      item. State byte 0 bit 0 picks which table is searched first. A keyword found only in the other table is
      skipped silently (`FE26`), so one file can serve both editors.
  - **The COLOR command (`DEPCOL`)** takes 0–3 or a colour name. 1 → *k* 0, 2 → 2, 3 → 3; 0 means "the default",
    the type's `*_PROMPT_ATTR` colour, and is refused without a colour display. A colour name is looked up among
    the 12 slots (`FUN_0065_007c`). Its slot gives the group (*slot* / 4: symbols, lines or text) and *k*
    (*slot* mod 4; the highlight column is refused, `FEBE`). So `COLOR BLUE` on a wire means "line colour 2" if
    BLUE is in `LINE_COLOR_2`.
  - **The two files:**

    | Slot | Daisy `DED_COLOR` | AMY `DED.CLR.1` (1985) |
    |---|---|---|
    | `SYMBOL_COLOR_1/2/3` | RED / VIOLET / YELLOW | RED / YELLOW / VIOLET |
    | `LINE_COLOR_1/2/3` | GREEN / BLUE / MAGENTA | GREEN / BLUE / MAGENTA |
    | `TEXT_COLOR_1/2/3` | WHITE / ORANGE / TURQUOISE | WHITE / TURQUOISE / ORANGE |
    | `HT_BACKGROUND` / `HT_FOREGROUND` | GREY / CYAN | GREY / CYAN |
    | object colours | WIRE 1, BUNDLE 2, BLOCK 3, BLK_PIN 2, COMPONENT 1, NAME 1, NOTE 1, PARAMETER 1 | the same |

    So on the AMY project's colour display, new objects were drawn like this:
    - wires: green lines (line colour 1);
    - buses: blue lines (2);
    - blocks: magenta outlines (line colour 3; see "Which group an object draws in" below);
    - block pins: blue (line colour 2: they are glyphs of the line font);
    - components: red symbol graphics (colour 1);
    - names, notes and parameters: white text;
    - highlighted objects: cyan on grey.

    The 65 colour-2 wires and buses in Daisy's samples are blue.
  - **Which group an object draws in: the font of its glyphs** (traced November 2026). The screen is a grid of
    character cells. Each cell is a word: a glyph number | (ATTRIB & `0xE000`). `DRAW_RECT` 00d5:012d builds the
    word as the font's glyph base + the glyph's index, OR'd with the attribute. Bits 13 and 15 become pixel bits 3
    and 4 (8 × *k*), and the glyph's own pixels supply bits 0–2: the group. The glyph pixels come from the four
    graphic fonts. `DEINIT` (`FUN_0049_071c`) loads them through `DELOAD_03b3`, which sends each one to the display
    as message class `0x0f`, code `0x71`, with +0x1c = font number, +0x1d = a mode byte and +0x20 = the font:

    | Font | Profile item (errors) | Mode byte | Glyph pixels on a colour display | Group |
    |---|---|---|---|---|
    | 1 text | graphic text font (190, 194) | 3 | font 3's character set (planes 0 + 1) | 3, text |
    | 2 rotate | graphic rotate font (191, 195) | 3 | font 3's character set (planes 0 + 1) | 3, text |
    | 3 symbol | graphic symbol font (193, 197; `DELOAD_09b0`) | `0xFF` | plane 0 | 1, symbols |
    | 4 line, `graph_lin` | graphic line font (192, 196) | `0xFF` | plane 2 | 4, lines |

    - **Mode `0xFF` fonts are converted by DED.** `FUN_0055_0154` does it, when state + 0xe8 is set: a colour
      display. Daisy fonts are 8 bytes per 8 × 8 glyph and active-low (0 = ink): the "!" of `ATARI.FNT.1`, the
      AMY project's "GRAPHIC SYMBOLS" font, is `EF EF EF EF EF FF EF FF`. DED rebuilds the font as three planes of
      8 bytes per glyph (24 bytes), all filled with `0xFF` (blank), and sets the font's +0x0e to 2.
      - The line font's bitmap goes into plane 2, so its ink is pixel 4.
      - The symbol font's bitmap goes into plane 0, so its ink is pixel 1.
      - When state byte 0 bit 0 is set, DED also copies the symbol font's first 192 glyphs into plane 1, which makes
        their ink 3, the text group. Bit 0 set is the schematic editor: `DECOLR` searches its schematic keyword
        table first then. So in DED, those glyphs of the symbol font (its character set; the "!" above is one of
        them) take the text colours.
    - **Mode 3 fonts are not touched** (`FUN_0055_0154` returns at once). **The mode byte is a font number, not a
      pixel value** (corrected November 2026 from Maestro's loader, `SCFONT` 06f1). A mode below 0x10 makes the
      font a character table over font[mode]'s glyphs. Nothing goes into the planes (0ade); the font takes
      font[mode]'s bitmap offset and glyph base. If font[mode] is not loaded yet, the font is marked not loaded,
      and loading a three-plane font later fixes up every font whose mode byte names it (0a83). DED loads fonts 1
      and 2 before font 3, so it relies on that fix-up. `GRAPHIC.FONT` and `ROTATE.FONT` hold no glyphs, only a
      128-entry table mapping character *c* to glyph 2 × (*c* − 32) of the symbol font. Glyph 2 is the "!" above,
      and the odd glyphs are the alternate forms `MUSCR`'s bit `0x0001` selects. So text is drawn with the symbol
      font's character set, in plane 0 + plane 1 = pixel 3, the text group, because DED copied those first 192
      glyphs into plane 1. In the emulator, `NOTE HELLO` draws "HELLO" in the text colour this way.
    - **The drawing routines pick the font:**
      - wires (`DISPLAY_WIRE` 00d3:05a8) and rectangles (`DSHDSP` 00bf:023a → `DSHPRM_055f` → `DRAW_RECT`) are
        hard-wired to font 4;
      - text (area) bodies use the font in their FONT_ID byte.

    In the 185 readable drawings, all 134 symbol objects in block frames have a rect body (`02 08 00` …). So
    **blocks draw in the lines group**: a
    BLOCK colour of 3 is `LINE_COLOR_3`, magenta in both colour files. Their pin markers (`pinblk`) are area bodies
    in font 4, so they are lines too (BLK_PIN 2, blue). Their names, notes and parameters are font-1 text: white.
  - **The BLOCK command starts with a default block at the cursor** (traced November 2026, from a magenta square
    seen in the emulator).
    - **The frame.** `FUN_0009_0d65`, the command's main routine, fills the work frame (context + 0x38) at once:
      - type 1, record size 0x16, body kind 2 (a rectangle) with +0x0f = 8;
      - width and height 5 (+0x11, +0x13);
      - position = the cursor's grid point (editor state + 0x14/+0x16);
      - attribute byte (+0x15) from the command's parameter block (+6).
    - **The corners and the drawing.** It sets the corners to the cursor and the cursor + 4 (state +0x1c/+0x1e and
      +0x18/+0x1a), checks the size (`DEHK06_004e(5, 5, …)`), and draws the frame with `DEDR06_0002`. That routine
      clears the frame's hide bit (VISIB `0x4000`, through `DEOB11`) and sends request 0x29 ("draw these frames",
      one frame, class mask `0x7FFE`).
    - **On screen.** The result is a 5 × 5-cell outline in the line font: corners glyph 0x3a, flipped or
      mirrored per corner; edges 0x37 and 0x34. Its cells carry `0xE000`: colour 3 (magenta, `LINE_COLOR_3`)
      plus blink. Only then does the command wait for a button (`DEINPT_0a1c`):
      - MARK (0) or PLACE (1) moves a corner;
      - SELECT (2) and EXTRACT (3) pick an existing block;
      - EXECUTE (6) creates the block;
      - CANCEL (7) abandons it;
      - MACRO (9) runs a macro.
  - **"Mark on beginning of wire" (0xFD8A, message 374)** (traced November 2026, from the emulator's wire tests).
    - **How WIRE starts.** `DEWIRE_0b99` starts the wire at the command's point (editor state +0x14): the cursor
      when the command line ends. It copies that point to the wire's start (+0x1c) and current end (+0x18), and
      builds an empty wire record from it (`DEWRU1_0002`, start at record +10/+0x0c). Then it loops on
      `DEINPT_0a1c`; MARK (0) goes to `DEWRU1_07f1` → `DEWRU1_0757`.
    - **What a MARK does.** `DEWRUT_004d` walks the wire's steps from its start (direction 0–3 and a length each)
      and tests whether the point lies on one (`DEFI20`, point in rectangle). Then:
      - off the wire, `DEWRUT_1169` extends the wire to the point, adding a corner when needed;
      - on the wire, `DEWRUT_09ee` cuts the wire back to the point. When that point is the start itself, with no
        step before it (+0x1e = 0), it returns -0x276 and nothing changes. `DEHK07` shows the message and the
        command goes on.
    - **When it appears: `WIRE`, a space, then MARK.** The space, not the MARK, ends the command line. The WIRE
      command then starts at the cursor, and the MARK, still unread, becomes its first point at that same place.
      - **The keyboard read returns everything at once.** It ends only on a key with translate flag 0x81, a button,
        so `WIRE`, the space and the MARK (`57 49 52 45 20 96`) arrive together in DED's key stream (context +0xED:
        +6 keys left, +0x0A read position, keys from +0x0C).
      - **DEKBDR's scanner** (`DEKBDR_0002` → `0474` → `0b6e`) cuts the stream into command lines. It is table driven:
        each key gets a category; a button (flag 0x81) and, in some states, a space are category 2, the line
        terminator. The state table holds the next state, the action and a stop flag, at DS:0x14, 0x1E and 0x28 +
        state × 0x17. A state's bit at DS:0x29 decides whether a space ends the line (`0c50`).
      - **In state 2 (inside a word) a space ends the line.** So the scan stops after the 5 keys `WIRE `. The
        consumed keys come off the stream (`0db9`: +0x0A += 5, +6 −= 5), and the MARK stays in it.
      - **The command runs.** `DEWIRE_0b99` takes the cursor (request 0x21) as the start point. On the workstation
        the cursor is already where the MARK was pressed, since the whole line arrived only with the MARK.
      - **The MARK is then read as a point.** WIRE's first `DEINPT_0a1c` calls `DEKBDR_0002` in mode 0. That call
        empties the old line (`0263`, editor state +0xAD clear) and scans the stream, which holds just `96`: a
        one-key line, button 0, MARK. Its point equals the start, so `DEWRUT_09ee` returns 0xFD8A.
      - **Not involved:** the scanner's put-back action (`0d61`, which steps the index back so a key stays unread)
        does not run here, and `DEINPT` keeps nothing of its own.

      Traced in the emulator with hooks on `DEKBDR` (scanner state, key, category and action per key):

      | Keys | What the scanner does | Result |
      |---|---|---|
      | `WIRE ` MARK | `WIRE ` ends at the space; the MARK is the next line | the message, then the wire as drawn |
      | `WIRE` MARK, no space | the MARK ends the line and is used up as its terminator | no wire started; "Range of coordinate is outside of schematic size" (below) |
      | cursor at the start, `WIRE` RETURN, then MARKs | RETURN ends the line | no message; the MARKs are corners |
      | `WIRE` RETURN at (0,0), then MARK (20,20) … | RETURN ends the line | (0,0)–(20,0)–(20,20)–…: the first MARK is a corner |
  - **Typed coordinates, and "Range of coordinate is outside of schematic size" (0xFEF6, message 10)** (traced
    November 2026).
    - **What happens to a line.** `DEINPT_0c16`, DED's command loop, gets each line from `DEKBDR` and hands it to
      `FUN_004b_0924`. When the line ends in a button, `0924` stores the button at editor state +2 and looks up
      its kind in the table at DEINPT DS:0xF4 (`00 01 02 03 04 05 05 05 02 04` for buttons 0–9).
    - **MARK and PLACE take a point.** For MARK (kind 0, the point goes to state +0x18) and PLACE (kind 1, +0x1C),
      `DEINPT_01c8` makes the point from **the text typed before the button**:
      - only spaces: the point is the cursor (state +0x14, copied by `DEINPT_005f`);
      - any character outside `+-, 0123456789` (DS:0x227, 14 characters): 0xFEF6;
      - otherwise two numbers, X then Y, separated by a comma or a space (`FUN_004b_0086`; a number over 65535
        gives 0xFEF7). Either may be signed: `+n` adds n to the cursor's coordinate and `-n` subtracts it. Each
        result is checked against the sheet size, X against state +0x5C and Y against +0x5A (`FUN_004b_0177`);
        outside it is 0xFEF6;
      - one signed and one unsigned number gives 0xFEF5, "Please use either relative or absolute values for
        coordinate X and Y".
    - **So the message also means "this is not a coordinate".** `WIRE` followed directly by MARK sends `WIRE` to
      `01c8` as coordinates. The `W` is not in the set, so the result is 0xFEF6, and the loop reports it
      (`DEINPT` 0eea). The line never runs as a command. To start a command with a point, end the command word
      with a space or RETURN first.
    - **In the emulator, after `WIRE` RETURN:**
      - `30,40` MARK, `60 40` MARK, `60,70` MARK and `30,40` MARK, `+30,+0` MARK, `+0,+30` MARK both save the wire
        (0,0)–(0,40)–(60,40)–(60,70). The cursor moves to each marked point, so relative values count from the
        last point. (30,40) lies on the straight run from (0,40) to (60,40) and is not kept as a separate point.
      - `+30,40` MARK gives 0xFEF5;
      - `5000,40` MARK and `30,4x` MARK give 0xFEF6.
  - **"No design object is selected, cannot perform operation" (0xFDD1, message 303)** (traced November 2026).
    It is a button pressed at the `DED>` prompt, with no command running, that needs a selection when there is
    none.
    - **Buttons at the prompt.** When a line holds no command and ends in a button, `DEINPT_0c16` passes it to
      `FUN_004b_119d`. That routine echoes the button's name and looks up its class, from 16-byte entries at
      DEINPT DS:0x11E + 16 × button (name, length at +14, class at +15):

      | Button | Echo | Class | At the prompt |
      |---|---|---|---|
      | 0 MARK, 1 PLACE, 3 EXTRACT, 4 DEFINE, 8 ERASE | `(MARK) >>` … | 0 | acts on the selection; without one, -0x22F = 0xFDD1 |
      | 2 SELECT, 5 RESTORE | `(SELECT) >>` … | 2 | makes a selection (context +0x119 = 0xFF on success) |
      | 6 EXECUTE, 7 CANCEL | `(EXECUTE) !!` … | 1 | with nothing selected, EXECUTE simply returns |
      | 9 | — | 3 | refused (-0x10E) |

    - **The test.** Context +0x119 is the "something is selected" flag. With it clear, a class-0 button returns
      -0x22F at once (`119d`). Otherwise the button goes to its `DEACC1` handler: MARK `05e5`, PLACE `0a16`,
      SELECT `1295`, EXTRACT `0ff7`, DEFINE `07f1`, RESTORE `0c03`, EXECUTE `1470`, CANCEL `141d`, ERASE `0db2`.
      The class-0 handlers return 0xFDD1 again when the selection is of a kind they cannot use: for MARK, the
      kinds 1 and 6 that `FUN_0001_0087` reports.
    - **Where it came from in the emulator.** After `WIRE` MARK (no space) failed as a coordinate (above), no
      command was running, so the following MARKs reached the prompt with nothing selected.
    - **Checked in the emulator:**
      - after drawing a wire, a MARK at the prompt gives 0xFDD1;
      - SELECT on the wire, then MARK, is accepted (`(SELECT) >> (MARK) >> (EXECUTE) !!`) and leaves the wire
        unchanged. MARK only sets the starting point of a move (next entry).
  - **MARK on a selection sets the "from" point of a move; PLACE moves by the difference** (traced November
    2026).
    - **The two points.** MARK's point is stored before its handler runs: `FUN_004b_0924` gives button kind 0
      (MARK) editor state +0x18 and kind 1 (PLACE) +0x1C.
    - **DEACC1's state** (word at its DS:6, `FUN_0001_007a` sets it, `0087` reads it):
      - SELECT `1295` sets 2, PLACE `0a16` 3, RESTORE `0c03` 4, DEFINE `07f1` 5, ERASE `0db2` 6;
      - EXECUTE `1470` and CANCEL `141d` set 8; `FUN_0001_0002` turns 8 back into 1.
    - **SELECT** picks the object under the cursor. It sets +0x18 and +0x1C to the cursor, or for an object with a
      reference point (+0x28 set) to that point (`DEOB09`).
    - **MARK** (`05e5`): in states 1 and 6 it returns 0xFDD1. Otherwise it only refreshes the prompt (`DEPRMP`
      043f, 03e0). Its whole effect is the new +0x18, and a second MARK replaces the first.
    - **PLACE** (`0a16`) moves state 2 or 5 to 3. Through `FUN_0001_091a` it moves the selection by (+0x1C − +0x18):
      it checks the moved extent (`DEHK06_0261`), shifts the frame (`DEFR02`), and copies +0x1C to +0x18, so the
      next PLACE continues from there.
    - **EXECUTE** (`1470` → `FUN_0001_02d0`) completes the state's operation and sets state 8. For state 2 (only
      selected) that means just `DEACC2_01d5`; for 3–6 it means the erase and connection updates (`DERASE`,
      `DEDLTE`).
    - **In the emulator**, on the wire (0,0)–(0,40)–(60,40), saved and decoded:

      | Keys | Moved by | Wire |
      |---|---|---|
      | SELECT (40,40), PLACE (40,60), EXECUTE | (0,20) | (0,20)–(0,60)–(60,60) |
      | SELECT (40,40), MARK (50,40), PLACE (50,60), EXECUTE | (0,20) | the same |
      | SELECT (40,40), MARK (50,40), MARK (10,10), PLACE (20,10), EXECUTE | (10,0) | (10,0)–(10,40)–(70,40) |

      Without a MARK the last case would move by (20,10) − (40,40) = (−20,−30). The last MARK set the "from" point.
  - **RESTORE puts back a copy of the last erased object, at the cursor** (traced November 2026).
    - **DERASE keeps one saved copy.** Its far pointer is at DERASE DS:6: `0002` reads it, `0025` sets it, and
      `003d` frees the copy (`SYSL_0090`) and clears the pointer. `0085` makes the copy: it takes the object's
      frame (`DEFR03_02b0`), shifts it by minus a reference point (`DEFR02`), copies it into a new segment
      (`SYSL_0087`), and removes the object from the drawing (`DEFI04`, `DEFR05`).
    - **ERASE** (`0db2`, state 6, completed through `FUN_0001_0cf8`) frees the previous copy and saves the
      selection relative to editor state +0x18, the SELECT or MARK point.
    - **RESTORE** (`0c03`) checks, in this order:
      1. no saved copy: 0xFDD0, "Cannot restore because no object has been erased";
      2. state 2 (an object only selected): 0xFDCF, "Cannot restore because an object is actively selected";
      3. states 3–6 (an operation in progress): it completes that operation (`02d0`), drops the selection
         (`DEACC2_01d5`), and goes on.
    - **Then it places.** Through `FUN_0001_0af5` (PLACE's "copy at the cursor") it adds a copy of the saved frame
      with its reference point at the cursor (+0x14), and sets state 4. A PLACE moves the copy further (`0a16`,
      state 4), and EXECUTE commits it. The saved copy stays, so each RESTORE adds another copy: an
      erase-and-paste.
    - **DEFINE edits the selected object's text** (`DEACC1_07f1`). It needs a selection (states 1 and 6 give
      0xFDD1) and works in one of two ways.
      - **Nothing typed (input line empty): fetch.** `FUN_0001_06fc` finds the object's text (`DEFI07`, objects of
        class 3) and copies its characters. `066a` writes them into DED's input line in quotes, doubling any `'`
        and the configured escape character (config 0x42/0x18, `\` by default). It also sets editor state +0xAD.
        DEKBDR's next call hands the line to `0766`, which empties the line but leaves the characters in the
        buffer. It then calls the keyboard read (`08fb`) with w5 = the length of the text and w6 = the cursor
        position. Maestro's console line editor starts with that text, and the read returns the edited line.
      - **Text typed: replace.** `DEFR03_033b` builds a new text body from the typed characters (quoted or not).
        `DEACC2_0002` removes the old frame and `00ef` inserts the new one. State 2 becomes 5, and EXECUTE commits.
      - **Renaming a block also renames its directory.** A block's drawings live in a directory named after it.
        When the change is committed, `FUN_0001_02d0` calls `DEBLKU_03d5`. That builds the directory path of the
        old name (`003b`) and looks it up (`00d1`, `FILE_NAME_STATUS`; status +2 bit 0x8000 = directory).
        - **Missing:** it creates a directory with the old name (`FILE_DIRCR`) and logs it as kind 1. That is what
          the code does, though why it uses the old name is not settled.
        - **Existing:** it renames it to the new name (`FILE_RENAME`). A failure here is 0xFE85, "Directory name is
          already used". The rename is logged as kind 2.
        - **The log** (context +0xB0, 0x15 bytes per entry, `DEBLKU_0217`) is an undo log. Leaving the page
          (`DESAVE_0505`) asks whether to save. Saving runs `DESTOR_0198`, which clears the log (`060e`). Not
          saving runs `DEBLKU_0672`, which undoes the entries backwards: it erases created directories and renames
          renamed ones back.
      - **In the emulator**, on the AMY top sheet, the block name ENVGEN at (82,30):

        | Keys | Result after SAVE |
        |---|---|
        | SELECT, DEFINE | the line editor starts with `'ENVGEN'` |
        | SELECT, DEFINE, BACKSPACE × 2, `X'`, DEFINE, EXECUTE | the block is ENVGEX |
        | SELECT, `NEWNAME` DEFINE, EXECUTE, and the same with `'NEWNAME'` | the block is NEWNAME |
        | the same, with a directory `ENVGEN` holding a drawing | the directory is renamed to `NEWNAME`, its drawing inside |

    - **EXTRACT copies the selection to the cursor** (`DEACC1_0ff7`, traced November 2026). It needs a selection
      (states 1 and 6 give 0xFDD1).
      - **It finishes what is in progress.** In state 2 it takes the selected frame (`FUN_0001_008f`: entry +0 of
        DEACC2's selection list at context +0x9C, 16 bytes per entry). In states 3–5 it takes the working copy
        (`00cc`: entry +8) and completes the pending operation first (`02d0`). In both cases it drops the
        highlight (`DEACC2_01d5`).
      - **The copy** (`FUN_0001_0ea2`): the offset is the cursor (+0x14) minus the "from" point (+0x18), which is
        the SELECT point or the last MARK.
        - A zero offset is -0x23E, 0xFDC2: "You must use move cursor to where you want to copy."
        - Otherwise it checks the moved extent against the sheet (`DEHK06_00d0`), copies the frame
          (`DEFR03_02b0`, 0x80FB), shifts the copy (`DEFR02`) and inserts it (`DEACC2_00ef`).
        - The "from" point becomes the cursor, and the state becomes 4, as after RESTORE: PLACE moves the copy,
          EXECUTE commits it, CANCEL drops it.
      - **On failure** `FUN_0001_111b` puts the selected frame back as it was, and the state is 2. A following PLACE
        then moves the original.
      - **In the emulator**, on the wire (0,0)–(0,40)–(60,40) selected at (40,40), saved and decoded:

        | Keys after SELECT | Wires saved |
        |---|---|
        | EXTRACT at (40,60), EXECUTE | the original, and a copy at +(0,20) |
        | EXTRACT at (40,60), PLACE (40,80), EXECUTE | the original, and a copy at +(0,40) |
        | EXTRACT at (40,60), EXTRACT at (40,80), EXECUTE | the original, and copies at +(0,20) and +(0,40) |
        | MARK (0,0), EXTRACT at (10,10), EXECUTE | the original, and a copy at +(10,10) |
        | EXTRACT at (40,40) | 0xFDC2; only the original |
        | EXTRACT at (40,40), PLACE (40,70), EXECUTE | 0xFDC2; then the original moves to +(0,30) |
        | EXTRACT at (40,60), CANCEL | only the original |

    - **ERASE removes the selection and keeps it for RESTORE** (`DEACC1_0db2`, traced November 2026). It needs a
      selection (states 1 and 6 give 0xFDD1).
      - **It finishes what is in progress,** as EXTRACT does: in state 2 it takes the selected frame (`008f`); in
        states 3–5 it completes the pending operation (`00cc`, `02d0`). In both cases it drops the highlight
        (`DEACC2_01d5`).
      - **The erase** (`FUN_0001_0cf8`):
        1. it frees the previous saved copy (`DERASE_003d`); only the last erase is kept;
        2. it saves the frame relative to the "from" point, +0x18, the SELECT point or the last MARK
           (`DERASE_0085`), and takes it out of the drawing (`DEFI04`, `DEFR05`);
        3. it records the new copy (`DERASE_0025`) and sets state 6.
      - **In state 6 only EXECUTE, CANCEL, SELECT and RESTORE do anything.** MARK, PLACE, EXTRACT, DEFINE and ERASE
        give 0xFDD1. EXECUTE commits the erase (`02d0`, state 6: `DEFI04`, `DEDLTE_16a1`, the connection
        updates). CANCEL (`141d`) puts the object back (`DEACC2_04f5`). RESTORE first commits the erase, then
        places the saved copy at the cursor: cut and paste.
      - **In the emulator**, on the wire (0,0)–(0,40)–(60,40) selected at (40,40), saved and decoded:

        | Keys after SELECT | Wires saved |
        |---|---|
        | ERASE, EXECUTE | none |
        | ERASE, CANCEL | the wire, unchanged |
        | ERASE, MARK | 0xFDD1; after EXECUTE, none |
        | ERASE, RESTORE at (60,60), EXECUTE | (20,20)–(20,60)–(80,60): cut and paste |
        | MARK (0,0), ERASE, EXECUTE, RESTORE at (10,10), EXECUTE | (10,10)–(10,50)–(70,50): placed from the MARK |
        | EXTRACT a copy at +(0,20); ERASE the copy; ERASE the original; RESTORE at (50,90) | (10,50)–(10,90)–(70,90): only the last erase is kept, and it is placed from its own SELECT point |

    - **CANCEL undoes the current operation, or the last one if nothing has happened since** (traced November
      2026).
      - **The selection list holds the undo.** Every change since the last commit is an entry in DEACC2's list
      (context +0x9C, 16 bytes per entry, count at +0xA4): the original frame at +0 and the new or working frame at
      +8. This covers moves, copies, restores, renames and the objects a command such as WIRE creates. The
      originals stay in the drawing's memory while the list lasts.
      - **Commit.** The next prompt action's `FUN_0001_0002` finds state 8, left by EXECUTE or CANCEL. It redraws
        (`DEDR08`, `DEDR07`) and calls `DESING_030e`, which deletes each entry's original frame (`DEFR05_00cb`),
        frees it, and empties the list. Then the state is 1. A button the prompt refuses before its handler runs
        (`119d`, for example MARK with nothing selected) does not commit.
      - **CANCEL at the prompt** (`119d` case 7, then `DEACC1_141d`):
        - in states 2–6 it refreshes the prompt and the display (`DEACC2_04f5`: `DEPRMP`, `DEDR09`);
        - then always `DESING_0899`, the undo. `DEBLKU_0795` deals with block-directory changes. DED takes the
          working frames off the screen (`DEIDSH_05c3`, 0x7FFE) and redraws the originals (`DEIDSH_04af`),
          leaving out frames that appear on both sides. It deletes and frees each working frame (`DEFR05_00cb`,
          `DESING_021e`) and empties the list;
        - state 8; `119d` then clears the "selected" flag (+0x119) and redraws (`DEDR07`).
      - **So CANCEL right after EXECUTE is an undo of that operation.** Once the next action has committed, there
        is nothing left to undo, and a second CANCEL does nothing.
      - **Inside a command CANCEL leaves the command.** The command's own loop handles it: WIRE's case 7,
        `FUN_00ab_0313`, drops the wire being drawn; BLOCK abandons the new block.
      - **In the emulator**, on the wire (0,0)–(0,40)–(60,40), saved and decoded:

        | Keys | Wires saved |
        |---|---|
        | SELECT (40,40), PLACE (40,60), CANCEL | the wire, unmoved |
        | SELECT, PLACE (40,60), EXTRACT at (40,80), CANCEL | the moved wire at +(0,20): EXTRACT committed the move, CANCEL dropped the copy |
        | ERASE, EXECUTE, RESTORE at (60,60), CANCEL | none: the erase was committed, the paste dropped |
        | SELECT, PLACE (40,60), EXECUTE, CANCEL | the wire, unmoved: undo |
        | SELECT, PLACE (40,60), EXECUTE, CANCEL, CANCEL | the same: the second CANCEL does nothing |
        | SELECT, PLACE (40,60), EXECUTE, SELECT on empty space, CANCEL | the wire at +(0,20): the SELECT committed |
        | WIRE … EXECUTE, then CANCEL | none: the new wire is undone |
        | WIRE, MARK, MARK, CANCEL (inside the command) | none, and SAVE reports nothing changed |

    - **"Wire endpoint incorrect" (0xFEDE, message 34): a new wire's end on another wire's start or end**
      (traced November 2026).
      - **Where.** When a wire is finished, each of its ends goes through `DELECT_134d`. That builds the end's
        connection record (offset from the wire's start, a kind, a size) and branches on the CLASS of the frame
        found there. A result of 0xFF in the record (+0x0C) is this error; a CLASS above 7 is 0xFE6E.

        | CLASS at the end | Routine |
        |---|---|
        | 0 empty | `DEWR06` |
        | 1 block | `FUN_0051_0b93`, or `0898` |
        | 2 component | `0e0a` |
        | 3 wirenet | `FUN_0051_103a` |
        | 4 bundlenet | `115a` |
        | 5 external | `0e0a` |
        | 6 area | always 0xFF: a wire may not end on an area |

      - **On a wirenet** (`103a`; for a bus drawn onto a wirenet the first two checks are skipped):
        1. `DELECT_04cc` finds the point on the net. It walks the net's wires (`DEFI07`, TYPE 1) and their steps
           (direction 0–3, length) and fills a hit descriptor: the wire, the step and its start, the direction at
           +0x0C, and at +0x0D where the point is: 1 the wire's start, 2 the end of a step, 3 inside a step, 5 on
           more than one step. Not on the net: 0xFF.
        2. `FUN_0051_0465`: 0xFF if the point is that wire's start point (+0x0A/+0x0C) or its end point
           (`DEWR08`).
        3. Then the direction of the new wire there (0 right, 1 left, 2 up, 3 down) against the step's
           (`DEWR04`). A new wire that would lie along the existing one is refused here. Otherwise
           `DELECT_0ee6` picks the junction.
      - **So a new wire may meet an existing wire inside a segment or at a corner, but not at that wire's start or
        end.** DED then splits the existing wire at the junction. Running back along an existing wire is reported
        separately: 0xFDD7, "You are attempting to create a wire loop - that's not allowed".
      - **In the emulator**, with wire 1 = (20,20)–(20,60)–(80,60) and a second wire drawn:

        | Second wire | Result |
        |---|---|
        | (20,20) → (0,20) or (20,0): from wire 1's free end | 0xFEDE |
        | (0,20) → (20,20): onto wire 1's free end | 0xFEDE |
        | (20,20) → (20,40), (20,40) → (20,50): back along wire 1 | 0xFDD7 |
        | (20,40) → (0,40), (0,40) → (20,40): into the middle | accepted; wire 1 split at (20,40) |
        | (20,60) → (0,60) or (20,80): from the corner | accepted; wire 1 split at (20,60) |

        After a command, DED puts the cursor back at the window's origin (request 0x24 to cell (0,19), grid
        (0,0)). So a second WIRE typed without moving the cursor starts at (0,0). In the earlier test that was wire
        1's start point, and the wire was refused.
      - **Inside WIRE the buttons act on existing wires as well** (`DEWIRE_0b99`'s loop; corrected: an earlier note
        here said a wire could not be continued from its end):
        - **MARK** works only on the wire being drawn: `DEWRU1_0757` extends it or cuts it back.
        - **ERASE picks up an existing wire to keep drawing it** (`FUN_00ab_07bf`):
          - it finds the wirenet at the cursor (`DEFI22_0267`) and copies the net's wire into the wire under
            construction, marking it as having points (+0x11 and +0x15 = 0xFF);
          - it takes the old wire's start as the start, and works out its end (`DEWRU1_0587`);
          - it gives the old object an "in edit" class (9 or 0x11) and redraws it.

          MARK then extends from the old end (`DEWRUT_1169`), or cuts the wire back when the MARK is on it
          (`09ee`). **This is how a wire is continued from its free end.**
        - **MACRO (button 9) takes a letter typed before it** (`FUN_00ab_0aaa`):
          - `G` grabs a segment (`DEWSEG_10d5`, below);
          - `I`, `O`, `T`, `B` set the attribute of the wire's end (+0x16, and +0x17 = 0 input, 1 output,
            2 tristate, 3 bidirectional; default 4).
            - It is sticky for the rest of the WIRE command: `DEWRU1_021e` keeps +0x16/+0x17 when it resets the
              state after each wire.
            - `DECNCT` (0017:1200–12e8) uses it when one end of the wire lands on a block or cell (CLASS 1 or 7)
              and the other end does not: that end's pin attribute is +0x17 instead of 4. This is the "unless the
              wire has an attribute" case in the connection table.
          - `D` means delete. It sets +0x14 bit 0. On EXECUTE, `DEWRTN`'s `FUN_00ad_02f3` finds a wire picked up
            with ERASE: it frees the working copy (`DEFR05_00cb`), redraws, and removes the original
            (`DEDLTE_16a1`) without writing anything back. With nothing picked up, EXECUTE gives 0xFEC5, "Cannot
            exit without valid selection". In the emulator, with two wires, ERASE on one, `D` MACRO, EXECUTE
            leaves only the other;
          - anything else is 0xFEBE.
        - **SELECT** (`FUN_00ab_0537`) picks up a whole net instead:
          - it finds the wirenet at the cursor (`DEFI22_0267`; a bundlenet when drawing a bus);
          - if it is the net being drawn, it returns 0xFEDB;
          - otherwise it makes a working copy of the frame (`DEFR04_06cf`) and sets wire state +0x10 = 0xFF.
          It needs editor state byte 0 to be non-zero, otherwise it returns 0xFEF9.
        - **After SELECT, MARK** is refused (`DEWRU1_07f1`: 0xFDAA, "Incorrect placement of a MARK"), and **PLACE**
          (`FUN_00ab_0002`) moves the whole net. The first wire's start goes to the PLACE point; DED checks the
          extent (`DEHK06_004e`), shifts the frame and its positioned objects, and redraws (`DEDR10`).
        - **PLACE with no net picked up** (`FUN_00ab_016f`):
          - before the first point, it moves the new wire's start to the PLACE point;
          - after that, it moves the wire being drawn by (PLACE point − its start) (`DEWRU1_0423` checks it);
          - in segment mode (+0x29) it goes to `DEWSEG_0d52`.

        In the emulator, wire 1 = (20,20)–(20,60)–(80,60):
        - WIRE, SELECT at (50,60), MARK anywhere gives 0xFDAA, and nothing changes;
        - WIRE, SELECT at (50,60), PLACE at (50,80), EXECUTE gives (50,80)–(50,120)–(110,120).

        So a new wire can join an existing one only inside a segment or at a corner. To continue a wire from its
        end, pick it up with ERASE inside WIRE.
      - **DEWSEG drags one segment of a wire** (`G` MACRO inside WIRE, then PLACE; traced November 2026):
        - **Grab** (`DEWSEG_10d5`):
          1. it finds the wirenet at the cursor (state +0x14) and the wire and step under it (`FUN_00b3_0ffc`);
          2. it cuts that wire into three pieces (`FUN_00b3_0579`): the steps before, the grabbed step, and the
             steps after;
          3. the grabbed step becomes the working wire, and the other pieces are kept at +0x38/+0x3C;
          4. it sets segment mode (+0x29 = 0xFF) and marks the old object "in edit" (class 9 or 0x11).
        - **PLACE** (`DEWSEG_0d52`, reached from `FUN_00ab_016f` when +0x29 is set) moves the segment **only across
          its own direction**. It takes the offset from the segment's start to the PLACE point and zeroes X for a
          horizontal segment (direction 0 or 1) or Y for a vertical one (2 or 3). Then:
          1. it detaches the pieces (`097d`) and moves the segment, checking the extent (`DEWRU1_0423`);
          2. it moves the joining ends of the neighbours with it (`03fe`), so they stretch or shrink;
          3. it puts the pieces back into one wire (`0c34`) and frees the temporary frame.

          Segment mode stays on, so a further PLACE moves the segment again. A free end of the grabbed segment
          (the wire's start or end) moves with it. WIRE's EXECUTE (`DEWRTN`) uses the same three routines.
        - **In the emulator**, wire 1 = (20,20)–(20,60)–(80,60), keys after `WIRE` RETURN, then EXECUTE, SAVE,
          decoded:

          | Keys | Wire saved |
          |---|---|
          | (50,60) `G` MACRO, PLACE (50,80) | (20,20)–(20,80)–(80,80) |
          | (50,60) `G` MACRO, PLACE (70,90) | (20,20)–(20,90)–(80,90): only Y is used |
          | (20,40) `G` MACRO, PLACE (40,40) | (40,20)–(40,60)–(80,60): the free start moves with the segment |
          | (50,60) `G` MACRO, PLACE (50,80), PLACE (50,70) | (20,20)–(20,70)–(80,70) |
          | (50,60) ERASE, MARK (100,60) | (20,20)–(20,60)–(100,60): extended |
          | (50,60) ERASE, MARK (100,90) | (20,20)–(20,60)–(80,60)–(80,90)–(100,90) |
          | (50,60) ERASE, MARK (50,60) | (20,20)–(20,60)–(50,60): cut back |

      - **Checked against Daisy's own help** (November 2026). The 4.05.10 release (DESENG10, `REL_4510.10`) carries
        DED's on-line help, `SYSTEM/GEN_HELP/D/DED_*.HELP` with `.XREF` indexes. Its WIRE topic (29) and key topic
        (`DED_KEYS.HELP`) were tested in the emulator, keys after `WIRE` RETURN as above, then EXECUTE, SAVE, decoded.
        - **{IDENT} is the ERASE key.** "The {IDENT} key doubles as the {ERASE} key" (yellow legend, for quick screen
          erasing), and {CONF} doubles as {RESTORE}, {EXTRACT} as {COPY}. So the help's `{IDENTIFY}` inside WIRE is
          the button called ERASE above (0xD3), and its `{CONFIRM}` is RESTORE (0x9C).
        - **Every rule in the help holds.** Wire 1 = (20,20)–(20,60)–(80,60) unless stated:

          | Help says | Keys | Wire saved |
          |---|---|---|
          | (d) MARK on PLACE swaps PLACE and MARK | MARKs (20,60), (80,60), (20,20), (0,20) | (80,60)–(20,60)–(20,20)–(0,20): reversed, then extended; the default name moves to the new start |
          | | the same, picked up: (50,60) ERASE, MARK (20,20), MARK (0,20) | the same wire; the name stays at (20,20) |
          | (c) MARK back along the wire deletes that part | MARKs (20,60), (80,60), (20,40) | (20,20)–(20,40): cut back past the corner |
          | EDIT WIRE: IDENTIFY, PLACE repositions | (50,60) ERASE, PLACE (50,80) | (50,80)–(50,120)–(110,120): the start goes to the PLACE point |
          | DELETE WIRE: IDENTIFY, D MACRO | net of wire 1 and a branch (20,40)–(0,40); (10,40) ERASE, `D` MACRO | (20,20)–(20,60)–(80,60): the branch goes, and the two halves of wire 1 become one wire again |
          | | the same net; (50,60) ERASE, `D` MACRO | (20,20)–(20,40)–(0,40) |
          | DELETE WIRENET: SELECT, D MACRO | the same net; (50,60) SELECT, `D` MACRO | nothing |
          | | two nets; SELECT on net 1, `D` MACRO | net 2 only |

        - **Joining and splitting nets follows the help's naming rules.** Net 1 is wire 1 (default name XSIG1), net 2
          is (120,20)–(120,80) (XSIG2), and the joining wire runs between (20,40) and (120,40):

          | Names before | Joining wire drawn from | Name of the joined net |
          |---|---|---|
          | XSIG1, XSIG2 | net 1 | XSIG1 |
          | XSIG1, XSIG2 | net 2 | XSIG2: "the name of the net where the connecting wire begins" |
          | XSIG1, B (NAME, SELECT, `B` DEFINE) | net 1 | B: a user-defined name beats a default one |
          | A, B | net 2 | B |
          | A, B | net 1 | A |

          Deleting a wire that splits a net: net (20,20)–(20,40)–(0,40) and (50,60)–(80,60)–(50,90), joined by
          (20,40)–(20,60)–(50,60), named A; ERASE on that middle wire, `D` MACRO. The part at the deleted wire's start,
          (20,40), keeps A, and the other gets a new default name (XSIG2), as the help says ("associated with the wire
          where the {PLACE} was entered"). The name stays with its net wherever its text was placed: with A PLACEd at
          (70,62), over the other part, a later SELECT `D` MACRO on the (0,40) part deletes A with it. Without a split
          the two remaining wires at a junction are merged back into one wire.
        - **`G` MACRO then MARK** ("alter its geometry by using the {MARK} key") **works only on a segment whose end
          is the wire's free end.** The MARK extends or cuts back the grabbed segment from its end (`DEWRU1_07f1` →
          `0757`, which does not check segment mode). At EXECUTE, `DEWSEG_097d` calls `FUN_00b3_0828`. When the
          segment's old end (+0x32) joined the rest of the wire (+0x2d = 0xFF) and the wire no longer ends there, it
          MARKs back to that point (`0757` from 00b3:096c). That point always lies on what the MARK just added, so
          the reconnection cuts all of it away. Traced with `emu/tools/rettrace.py`:

          | Keys | Wire saved |
          |---|---|
          | (50,60) `G` MACRO, MARK (50,80): last segment | (20,20)–(20,60)–(80,60)–(80,80)–(50,80) |
          | (50,60) `G` MACRO, MARK (60,60) | (20,20)–(20,60)–(60,60) |
          | (50,60) `G` MACRO, PLACE (50,80), MARK (100,80) | (20,20)–(20,80)–(100,80) |
          | (20,40) `G` MACRO, MARK (0,40), (0,60), (20,0), (20,30) or (20,80): first segment | unchanged, no message |
          | wire (20,20)–(20,60)–(80,60)–(80,90): (50,60) `G` MACRO, MARK (50,90): middle segment | unchanged |
          | the same wire: (80,80) `G` MACRO, MARK (100,100): last segment | (20,20)–(20,60)–(80,60)–(80,90)–(100,90)–(100,100) |

          The help hedges this: the segment "will be automatically reconnected when the command is {EXECUTE}ed. In
          some cases, you may need to manually extend the wire...". PLACE, which moves the segment across its own
          direction and stretches the neighbours (above), works on any segment.

    - **Interpage GROUP copy and READ** (tried in the emulator, November 2026). The syntax is from the help
      (GROUP topic 11.4, READ topic 21) and the GS_DMS letter (4.10.00, "Interpage Copy", "Read").
      - **Setup.** Page 1 holds wire (20,20)–(20,60)–(80,60) and SDINV at (99,36), saved. GROUP is identified by
        window: GROUP RETURN, PLACE (10,10), MARK (130,70), IDENTIFY, CONFIRM (the ERASE and RESTORE keys, see
        above), EXECUTE. `CHANGE 2` RETURN then makes and opens page 2.
      - **The group is a drawing file.** EXECUTE writes the group as `/TEMP GROUP.DRAW`, in the ordinary drawing
        layout (`DEHK12_0eb8`, see "The module descriptor"). Its origin is the members' lower-left corner, not the
        window's: the wire's start (20,20) becomes (0,0). A named group, `A` DEFINE before EXECUTE, becomes
        `/TEMP A.DRAW`.

        | Keys on page 2 | Result on page 2 |
        |---|---|
        | GROUP RETURN, EXTRACT at (30,30), EXECUTE | the wire at (30,30)–(30,70)–(90,70), SDINV at (109,46): the origin on the cursor |
        | the same, then PLACE (60,10) | the copy moved so the origin is at (60,10) |
        | GROUP RETURN, EXTRACT, EXECUTE, done twice at (10,10) and (10,100) | two copies, default names XSIG1/XSIG2 and XCMP1/XCMP2 |
        | groups `A` (the wire) and `B` (SDINV) named on page 1; `B` EXTRACT at (10,10), `A` EXTRACT at (50,50) | SDINV at (10,10), the wire at (50,50): each named group has its own origin |

      - **READ merges a whole page.** On page 2, `READ 1` DEFINE, EXECUTE (or `READ /USER/DAISY 1`):

        | Keys | Result on page 2 |
        |---|---|
        | cursor at (30,30) | page 1 shifted by (30,30): the wire at (50,50), SDINV at (129,66) |
        | then PLACE (40,50) | shifted by (40,50): page 1's origin goes to the PLACE point |
        | then MARK (20,20), PLACE (60,60) | shifted by (70,70): MARK sets the "from" point and PLACE moves by the difference, as in quick screen moves (`DEACC1`, above) |
        | into a page that already has a wire (XSIG1) | the read wire gets XSIG2: "All DED assigned default names … will be changed to new default names" |

      - **User-defined names follow `COPY_SIGNAL_NAMES` in `DED_CONFIG`.** The help and the letter disagree here. The
        help says READ keeps "user-defined wire and bundle names". The letter says "Within the READ command,
        user-defined names are not retained" and "interpage copy will generate unique default signal names". DEREAD
        copies the frames (`FUN_007b_057a`, `DEFR03_02b0`) with flags 0x80FB, or 0xC0FB when configuration item 0x42,
        entry 0x0F, is set (`DECNFG_0239`). That item is the keyword `COPY_SIGNAL_NAMES`, which is not in the
        recovered `DED_CONFIG`. With the wire named CLK and SDINV named U1 on page 1:

        | | READ | interpage GROUP |
        |---|---|---|
        | `COPY_SIGNAL_NAMES` absent (off) | XSIG1, XCMP1 | XSIG1, XCMP1 |
        | `COPY_SIGNAL_NAMES FF` | CLK, XCMP1 | CLK, XCMP1 |

        So both documents are right for one setting: the letter describes the default, the help the option. A
        component's user-defined name is never copied, as the help says. The group file itself keeps CLK either
        way. GROUP's `R` MACRO ("copy user-defined signal names", topic 11.1) made no difference to the interpage
        copy, typed either before EXECUTE on page 1 or before EXTRACT on page 2.
      - **What the emulator needed** (`emu/maestro.py`, `emu/image.py`):
        - **The command parser's tables.** The group file's path is parsed by Maestro's command parser (DBXMAI →
          CMDPRS). Its character table (CMD_TABLE_ACCESS_DATA +0x3e, 3 bytes per character) and descriptors are
          built at start-up by CMD_TABLE_ACCESS 0127, which the command shell calls and the emulator never did. With
          the table zero, CMDPRS 0202 looped for ever. The emulator now runs 0127 at the first OS call. It does the
          builder's copy of the default table (CI_MAIN 0515: CI_MAIN_DATA's 0x300 bytes) in Python, because CI_MAIN
          is a replaced module.
        - **SYM_SET_IDENT_CHAR runs as Maestro's code** (SYMLOD 0032). The builder uses it to give letters, digits
          and `_$&~#?*.:` the name class 0x0d. The emulator's stub did nothing, so the parser returned an empty path
          and every page change failed with 0xFDEB, "Cant change to undefined directory" (`CHANGE 2` included).
        - **FILE_OPEN opens a directory.** DBX_POP_CONTEXT reopens the previous directory context (`/USER DAISY`)
          as a file.
        - **`emu/root/TEMP`**, the directory for group files, which every Logician has.
        - **Relative paths are resolved against an open directory.** In a Maestro path structure (count, 4 bytes,
          20-byte names) the 4 bytes are a far pointer to an open directory, and the names are relative to it.
          Maestro keeps the current directory open: the directory context's path at +0x40 carries the handle at
          +0x41. CMD_FUNC 089e opens the directory (FILE_OPEN, mode 3) and stores the handle there. DBXUTL 00f9 then
          builds every drawing's path as one name with that handle (DBXMAI 1106 → FILE_OPEN). The emulator had built
          the job's directory context (`/USER DAISY`) without opening it, and read paths without the handle, so
          drawings and group files all landed in `emu/root` itself. It now opens the directory and resolves the
          handle: pages go to `emu/root/USER/DAISY` and group files to `emu/root/TEMP`, as DED reports them.

    - **The 4.05.10 letter's bundle and endpoint problems, reproduced** (November 2026). The letter for release
      4.05.10 (DESENG01, 21 May 1985) lists four DED problems with buses or endpoint attributes. All four occur in this
      build. Ends are read from the saved drawings: the end glyph (`dwgfile.wire`) and the connection record's
      CONNECT_TYPE, ID and PIN_ATTRIB (`dwgfile.connection`).
      - **Endpoint attributes work as the help says.** A block from (40,40) to (80,100) has a bus or wire ending on it,
        and the attribute comes from the letter MACRO typed while drawing it, or later after IDENTIFY:

        | Attribute | PIN_ATTRIB | End glyph |
        |---|---|---|
        | none, from the left (or top) | pin_input | 5E |
        | none, to the right (or bottom) | pin_output | 61 |
        | `I` | pin_input | 7A |
        | `O` | pin_output | 86 |
        | `T` | pin_tristate | 9E |
        | `B` | pin_bidir | 92 |

      - **"Editing of wires or bundles connected to a block causes the endpoint attribute graphics to be changed."**
        A segment edit (`G` MACRO, PLACE) of a bus with `O` or a wire with `T` destroys the glyph at the block end.
        The glyph's 2-byte cell (character, then 00) becomes 03 06 (a plain line end) or 00 0B, for a wire's middle
        or first segment, and 03 15 for a bus. The connection record keeps pin_output and pin_tristate, so the
        attribute survives and only its graphic is lost. IDENTIFY with no change, IDENTIFY with a swap, and moving
        the whole net by quick screen editing keep the glyph.
        - **Ends without an attribute are hit too.** A wire starting on a block, or running between two blocks, loses
          its block-end glyphs in a segment edit (08 00, 02 0B), with no attribute ever typed.
        - **The cause** (traced in the emulator: the glyph cell's last writer, then the routines that should have
          written it):
          - `DECNCT`'s `FUN_0017_13ad` builds a wire's two end glyphs when the wire is connected. `DELECT_134d`
            writes the glyph character itself only when the end's attribute word (`[0x100]` start, `[0x102]` far
            end, from `FUN_0017_1154`) is 4, "no attribute". For any other value it takes the `0b93` branch, which
            sets the connection's PIN_ATTRIB and writes no glyph.
          - That glyph is left to `13ad` (`DELECT_0898`, stored at 0017:155c / 1621). `13ad` writes it only when the
            WIRE state's attribute flag (+0x16) is set, that is, in the command where I, O, T or B was typed. For the
            start it also requires that the far end not be on a block too.
          - In any later edit the attribute word comes back from the connection record. It holds the attribute, or
            0 (input) for a default input end; a default end reads 4 only when the wire is created. The flag is
            clear, so neither routine writes the character.
          - An unchanged composite keeps its old character, which is why IDENTIFY edits look right. A segment edit
            rebuilds the composite (`DEWSEG`, `DELECT_06df`), and its glyph cells keep whatever bytes were there.
            The final bytes are copied into the rebuilt net frame by `DECNCT` at 0017:176e.
        - **A fix, `emu/patches.py`, applied with `run.py --fix endglyph`.** DED's file is not changed; the patch is
          written into the loaded image.
          - It makes `13ad` write the glyphs in segment mode too (WIRE state +0x29, 0xFF from `G` MACRO until
            EXECUTE). For the start, segment mode also skips the "far end not on a block" condition.
          - The three tests at 0017:14fb, 151f and 15d7 become far calls to two short routines (14 and 20 bytes),
            placed in a spare paragraph at the front of the emulator's heap: the tests no longer fit in place.
          - **Result:** the arrows survive segment edits (86, 9E), and edits other than segment edits are unchanged.
            Every earlier test (wires, segment edits, attributes, pins, buses, GROUP, READ, rotation) gives the same
            result with and without the fix.
          - **One visible difference:** after a segment edit, a default end gets the glyph of its attribute word,
            for example 7A (explicit input) where it had 5E, or 89 for an output on a block's right side. The
            connection record cannot say whether the input was a default. Keeping the old character through
            DEWSEG's rebuild would avoid this, but needs a larger change.
      - **"Placing a pin on a block causes all wires or bundles connected to the block to lose their user-defined
        attributes."** PIN, PLACE at (80,90) or (60,100), away from every net, `P1` DEFINE, EXECUTE: the left bus `O`
        and the left wire `T` become pin_input (glyph 5E), and the right bus `I` becomes pin_output (61), glyph and
        record both. The cause:
        - `DEBPIN` (`FUN_000f_1a44`) rebuilds the block's frame with the new pinblk object, then reconnects every
          net to it. It calls `DEDLTE_0e00` for CLASS 3 (wirenets) and CLASS 4 (bundlenets) with the new frame.
        - That routine takes each net touching the block (`FUN_0027_1182`) through `FUN_0027_0c7d` and
          `DEDLTE_03c7` to `DELECT_0002`, the end builder WIRE uses.
        - `DELECT_0002` takes a user attribute only from the WIRE/BUNDLE command's working state (+0x17; see
          "Connectivity"), which is the default outside those commands. Nothing reads the end's old PIN_ATTRIB, so
          every end gets its side's default.
      - **"When using quick screen editing to move a connector connected to a bundle, the bundle is not re-routed
        correctly and the wires connected to it produce VALIDATE errors. … Do not do INFORM on these wires before
        fixing or the system will go to the monitor."**
        - **The setup.** RBHICON (the stand-in library's right-facing bus input connector) with its pin at (40,40),
          a bus (40,40)–(80,40), and a wire (60,20)–(60,40) tapping it (wire_bundle, ID 2). VALIDATE: "Validation
          successful".
        - **The move.** SELECT the connector at (37,40), PLACE (37,60).
          - DED reroutes the bus as (40,60)–(79,60)–(79,40)–(80,40) in a new net frame, #4. It no longer passes
            the tap point (60,40).
          - The wire's end still says wire_bundle ID 2, a frame that is gone.
          - VALIDATE: "Validation encountered 1 ERRORS". The report (VALIDATE `REP` DEFINE CONFIRM EXECUTE) says
            "SERIOUS error -> NET FRAME …, ID = 3, wire 1, ENDPOINT_ID 2 is NONEXISTANT".
        - **INFORM on the wire** lists the bus (BUNDLE XBUS1) in the control. After the move that row is blank.
          On the way, `DEINFO` (1f32:086f, 08a7) and `DEFI07` (70e3:001b, 003d) read bytes 1, 5 and 6 of a frame
          at a null far pointer: the lookup of the missing frame returned nothing. The control run makes no such
          read.
        - **Why the workstation crashes and the emulator doesn't:** the emulator runs in real mode, where those
          reads land in low memory and return zeros. The Logician's 80286 runs Maestro in protected mode, where
          using a null selector raises a general-protection fault: probably the "monitor" of the letter. Inferred,
          not seen.
      - **"Deletion of a bundle segment, followed by attaching signals to the bundle using quick screen editing will
        not allow the wires to be connected to the bundle. Do a BUNDLE <SELECT><EXECUTE> on the bundle."**
        - **Setup:** bus (10,120)–(100,120) with a branch (50,120)–(50,150), and a wire (70,90)–(70,110).
        - **Control:** quick screen SELECT on the wire, PLACE moving it up by 10, puts its end on the bus. The end
          is wire_bundle, glyph 6F.
        - **After the branch is deleted first** (BUNDLE, IDENTIFY on it, `D` MACRO, EXECUTE), the same move
          leaves the end dangling (glyph 2D), although it lies on the bus.
        - **The letter's workaround,** BUNDLE, SELECT on the bus, EXECUTE, then connects it (wire_bundle, glyph
          6F).
      - **What the emulator needed for these tests** (`emu/maestro.py`):
        - **CMD_GET_JOB_CONTEXT_PTR** (4, 0), which VALIDATE calls (DEVALI 00a3:0e7f). As Maestro's CMD_ACCESS
          0002, it returns the job's directory context: the far pointer at the task's parameter object +0x3c.
        - **The command library's loaded services run as Maestro's code:** CMDPRS, CMD_TABLE_ACCESS, and
          CMD_UTILITY (4/31–44). VALIDATE's report port needs CMD_CREATE_PATH_NAME and CMD_COPY_NAMES.
        - **A path built from a whole directory context** carries the context's handle but repeats its names
          (CMD_CREATE_PATH_NAME). `path_text` no longer prefixes the directory to such a path. Only a path whose
          leading names were skipped (DBXUTL 00f9's file name alone) is read as relative to the handle.
        - **A pick key with the cursor off the menu items now reaches DED.** CI_UTLS 0aa9 then returns 0, which
          0b94 turns into "not handled", and the console delivers the key itself. The emulator had swallowed it, so
          no SELECT worked on the drawing while a menu was shown, for example during INFORM.
        - **GIO_READ_DIRECT** (0, 1): reads a file port at a 32-bit position, as GIO_DIRECT 01e9 does through
          FILE_READ. The menu's scroller (MUH_SCROLL_WINDOW 0dcb) uses it to show INFORM's `1.INFO`.
        - **Ports on files are saved to disk.** A file port reads its file as it is on disk; its first write
          truncates the file, and each write is saved at once. So VALIDATE's report (`REP` above) and INFORM's
          listing (`1.INFO`, written on one port and read back by the menu on another) are left in
          `emu/root/USER/DAISY`. CMD_BUILD_PORT_DSC now gives a bare file name such as INFORM's `1.INFO` the
          current directory's open handle, so it resolves there instead of at the root.
        - **SYS_CHECK_EXCEPTION ignores codes that are not errors.** INFORM's menu code had shown "DED error 0x0002
          (subsystem 4, message 0)", with and without the move. MUH_SCROLL_WINDOW (0255) passes every status it
          gets through SYS_CHECK_EXCEPTION, here 2 (OK). Maestro's handler (SYS_EXCEPTION_HDLR 003d) returns 0 at
          once for a code that is not negative; the emulator now does the same.

    - **Placing components, and the component libraries** (tried in the emulator, November 2026).
      - **Viewing needs no library.** Each drawing carries a copy of every symbol it uses, in its library
        segments. XROM sheet 3's MOS transistors and page connectors draw in full at normal scale. Its red boxes at
        scale 2 are DED's reduced drawing, not missing symbols.
      - **Placing a part needs the library** named by `$DESIGN_COMPONENT_LIB_REF$`. The recovered profile names
        `/PROJECT BASIC_LIB.REV3`, which is on none of the recovered disks.
      - **The one component library that survives is `FSM_LIB.REV2`** (10,046 bytes, on DESENG08 and on a BASIC
        5.01 disk; an older `FSM_LIB.REV1` is on the 1983 hwcomp disk). It holds state-machine symbols, not logic:
        boxes `SBOX` `CBOX` `DBOX…`, `BLDBOX…`, and connectors `LCON` `RCON` `UCON` `DCON` `ACON`.
      - **In the emulator** it is added to the profile as a second line under `$DESIGN_COMPONENT_LIB_REF$`. DED then
        warns that 1 of the 2 files does not exist and opens `FSM_LIB.REV2`; it opens the library for update but
        leaves it unchanged.
      - **The commands**, from DED's own help ("FETCH COMPONENT"): `COMPONENT` RETURN, then `/` and the part's
        library name, then EXTRACT. MARK sets a new origin and PLACE moves the part; EXECUTE commits. `COMPONENT`
        alone, or with the name on the same line, gives 0xFED6, "Command is not fully specified". The help also
        lists MOVE-, COPY-, DELETE- and ROTATE-COMPONENT.
      - **Results**, saved and decoded:

        | Keys | Parts saved |
        |---|---|
        | `COMPONENT` RETURN, `/SBOX` EXTRACT, PLACE (50,50), EXECUTE | SBOX at (50,50) |
        | `COMPONENT` RETURN, `/CBOX` EXTRACT, EXECUTE | CBOX at (0,0) |
        | SBOX at (30,30) and LCON at (90,30), one command each | SBOX (30,30), LCON (85,29): the part's origin, not its pin |

        Each saved drawing holds the symbol's copy, with its pins (I1, O1), as the 1985 drawings do. On screen
        SBOX's top and bottom edges are white and its sides red. That colour comes from the symbol's glyphs and
        was not checked against a real screen.
      - **Atari's own setup survives** in Bob Hemming's archive
        (`../../Atari_IC_Design/07_Schematic_Drawings/Daisy_Design_Archives/BOB_DAI_unpacked/BOB/PROJECT`). Its `PROFILE` lists the
        libraries `SMALL_CLIB`, `SMALL_FLIB`, `SMALLULA.CLIB`, `DIS_LIB`, `MOS_LIB`, `BIP_LIB`, `CON_LIB` and
        `IMP_LIB`, its own symbol font and `USER.FONT`. Of these, two libraries are in the folder:
        - `DIS_LIB`: 142 discrete-logic symbols, such as gates in four orientations (`R2NAND`, `L2NAND`, `U2NAND`,
          `D2NAND` …), flip-flops (`RDFLOP`, `RJKFLOP`), latches, buffers, resistors, capacitors and crystals;
        - `IMP_LIB`: 31 symbols, such as MOS and PLA cells (`SRMOS`, `SRPLA` …), pads, latches and the border `BD`.
      - **The symbol font:** the AMY drawings were made with `ATARI.FONT`; see `../../Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings/README.md`,
        "The symbol font". With Daisy's stock `SYMBOL.FONT` the emulator drew the small gates as noise.
      - **The emulator's project folder** (`emu/root/PROJECT`) is now set up like Atari's:
        - symbol font `ATARI.FONT`, plus `USER.FONT`;
        - component libraries `BASIC_LIB.REV3`, `FSM_LIB.REV2`, `DIS_LIB` and `IMP_LIB`.

        The profile's library and font lines were edited to match. DED loads everything without a warning.
      - **`BASIC_LIB.REV3` here is a stand-in built from the AMY drawings** (`emu/tools/makelib.py`). Every
        drawing carries a copy of each symbol it uses, and a library entry holds the same bytes: SBOX read from
        `FSM_LIB.REV2` appears verbatim in a drawing DED saved after placing it.
        - The five AMY sheets give 26 symbols: the border `BD`, the transistors `LEMOS` and `REMOS`, the gates
          `SDAND2`, `SDAND3`, `SDINV`, `SDNAND2`, `SDNOR2`, `SRINV` and `D4NOR`, and the connectors and terminals.
        - Every symbol used on several sheets has the same bytes on each.
        - Which lost library each came from is not known.
      - **The library file**, as DED reads it: `LBUUT0` 01e9 reads the header, `LBUFND` walks the directory,
        `LBUUT0` 087a reads a symbol.
        - **Header**, 32 bytes: +2 the directory entry size (0x20), +3 the number of directory slots, +5 u32 the end
          of the directory, +9 u32 the lowest symbol offset, +13 u32 the end of the symbols.
          - +17 u32 is not used when reading: 0x54E in `FSM_LIB.REV2`, 0 in `DIS_LIB`.
          - The library is written back only if it was modified (`LBUUT0_0002`, flag bit 2), so reading leaves the
            file unchanged.
        - **Directory**, 32-byte entries from 0x20: the name (length byte and up to 15 characters), +0x10 u32
          offset, +0x14 u16 size, +0x1A flags (bit 0: deleted).
        - **Symbols**: each starts at its offset + 1.
      - **Where a part goes:** the cursor's position when the COMPONENT command starts (editor state +0x14), or a
        PLACE before EXTRACT. Moving the cursor after `COMPONENT` RETURN does not change it.
        - DED puts the symbol's **origin** on that point. The origin is stored in the symbol after the pin count
          (see `../../Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings/README.md`); it is SDINV's input pin, (1, 4).
        - A part fetched with its origin at (0,0) therefore lies partly off the page, and DED refuses it with
          0xFDA8, "Object is out of page bounds" (`DEHK06_0261` checks the four corners against the page,
          256 × 192 here).
      - **Placed, saved and decoded:**
        - from the stand-in library: SDNAND2, SDINV, LEMOS, D4NOR and RWPICON;
        - from `DIS_LIB`: R2NAND and RDFLOP;
        - from `IMP_LIB`: SRPLA.

        With `ATARI.FONT` the gates draw properly: the NAND and inverter with their bubbles, and the D flip-flop with
        D, CK, PR, CL, Q and Q̄.

    - **Button codes** (DEKBDR DS:0, a 10-byte table searched by `0b6e`; button n has the nth code):

      | MARK | PLACE | SELECT | EXTRACT | DEFINE | RESTORE | EXECUTE | CANCEL | ERASE | MACRO |
      |---|---|---|---|---|---|---|---|---|---|
      | 96 | 97 | 95 | 94 | 1B | 9C | 0D | B2 | D3 | B3 |

    - **In the emulator**, on the wire (0,0)–(0,40)–(60,40), saved and decoded:

      | Keys | Result |
      |---|---|
      | SELECT (40,40), ERASE, EXECUTE | no wire |
      | … then RESTORE at (60,60), EXECUTE | (20,20)–(20,60)–(80,60): the SELECT point (40,40) lands on the cursor |
      | … and RESTORE at (40,80), EXECUTE | a second copy, (0,40)–(0,80)–(60,80) |
      | … RESTORE at (60,60), PLACE (70,60), EXECUTE | (30,20)–(30,60)–(90,60): moved a further (10,0) |
      | RESTORE with nothing erased | 0xFDD0 |
      | after a restore, SELECT the copy, RESTORE | 0xFDCF |
- **Bits 3–12.** Only bit 3 is used, and only for a moment:
  - **Bit 3, `0x0008`, marks a parameter still equal to its library value during UPDATE.** UPDATE (`DEUPDT`)
    brings components up to date with changed library symbols:
    - `DEPRMU_13d1` (006f:13d1) first goes through every component frame. Each parameter object whose text (font,
      width, height, characters) equals the same parameter stored in the component's library symbol gets bit 3;
      every other parameter has it cleared.
    - `FUN_006f_05c1`, through `FUN_006f_05a9` (the bit test), then decides with UPDATE's options whether each
      parameter takes the new library value. Unmodified parameters do; edited ones keep the designer's value.
    - At the end `DEPRMU_1358` (006f:1358) clears the mark on every component parameter. It does so with
      `AND word ptr ES:[BX+7],0x00F7` (bytes `26 81 67 07 F7 00`, a 16-bit immediate), so it clears ATTRIB's
      whole high byte too: colour and highlight. `DEPRMU_13d1` clears with the same instruction.
  - **Bits 4–12 are used nowhere.** No routine of this build reads or sets them. `DEVFLT` (`& 0x1FF8`) only carries
    them through, and `DEOB04` drops them.
- **In the files ATTRIB is 0 on every live object, apart from two cases.** (Connection objects and dead TYPE 0
  objects hold leftover bytes there and are not counted.)
  - 389 default names hold `0x4000` (below).
  - 65 wires and buses in two of Daisy's sample drawings (`DESENG07/USER/TCAL/EXAMPLE/MUX`, `DESENG08/USER/DTA_DEMO`) hold `0x8000`,
    colour 2.

  No live object has any of bits 0–12 set.
- **Correction (November 2026).** `../../Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings/README.md` said the 1985 sheet "sets ATTRIB to 0x20, probably
  for orientation". That `0x20` was the high byte of VISIB (`0x2008`, `0x2020`…), which the old decoder misread
  as ATTRIB. The 1985 sheet's objects all have ATTRIB 0, except one highlighted default name. Orientation is not
  in ATTRIB. Atari's parts are turned by using another library symbol (`SRINV`, `SUINV`…), and `DEOB12` rewrites a
  wire's route rather than setting a flag. DED 4.10 can also turn a part itself, which gives the part its own
  catalog entry (see "The file structure"); no Atari drawing does this.
- **The highlighted objects are 389 automatic net names** (corrected November 2026; the count of 394 included
  dead objects). They are all TYPE 3, ID 1 (NDEFAULT: `XSIGnn`, one `XBUSn`), VISIB 0, ATTRIB exactly `0x4000`,
  in wirenet frames (388) and one bundlenet frame. They are spread over 62 drawings, 15 of them on four XROM sheets and
  the AMY top sheet, mixed with 7,830 default net names whose ATTRIB is 0. Read from the code:
  - **A new default name is created highlighted.** When `DECNCT` (`FUN_0017_13ad`, 0017:17ee) makes a new net, it
    builds the default name with `DEFR10` (TYPE 3, ID 1, VISIB 0, ATTRIB 0). It then sets the name's ATTRIB from
    the configuration item `NAME_PROMPT_ATT` (`DECNFG_0239` at 0017:1824). `DEDISC` (0025:1d04–1d1f) does the same
    when it splits off a net. `DECOMP` and `DEBLOK` do it for component and block names, and `DETEXT` for typed
    names. In `DECNFG`'s table the item is a word, `'W'`, with the default `0x4000`: the highlight. A new name is
    thus drawn highlighted while it is being placed.
  - **The highlight is removed only by redrawing the frame un-highlighted.** `DEFR14` (0174:0002) applies
    `DEOB04(0)` to every displayed (OP 1) object of a frame. It is called by `DEDR12` (always), by `DEDR01`,
    `DEDR02` and `DEDR03` when they un-highlight (attribute 0), and by FIND's restore. `DEDR01`, when it highlights
    a net, sets the highlight on the wires and the **first** name only.
  - **So the 389 names belong to nets created or split by an operation that never redrew them un-highlighted
    afterwards.** Default names have VISIB 0, so DED never draws them. The highlight never shows, and the names
    stayed as they were made. `DECNCT` and `DEDISC` redraw nothing themselves. Their callers, reached from the
    command dispatcher `DEDCMD` (case numbers as in its DO CASE), are:
    - **WIRE** (`DEWIRE` → `DEWRTN` 00ad:0aa2 → `DECNCT_300a`, which splits with `DEDISC_2203` and connects with
      `DECNCT_2e09`). Straight afterwards `DEWRTN` redraws the resulting frame with `DEDR12(0, …)`; its new-wire routine
      (`FUN_00ad_0002`) does the same for the frames it makes. `DEDR12` always runs `DEFR14`, so **names made by WIRE are cleared.**
    - **MOVE with rubber-banded wires** (command 0x1e, `DEACC1`; DED's own message "Use SELECT and PLACE - not
      COMPONENT - to stretch wires"). `DEACC1` (0001:0109) takes two points and the offset between them, then calls
      `DEWSTR_0cca` for the moved item. For a component or block (it returns at once for a wirenet), that
      disconnects the item's wires (`DEDISC_2203`) and reroutes and reconnects them (`DEROUT_0e41` →
      `DECNCT_2e09`). Both make new frames with highlighted default names. The only redraws `DEACC1` makes are
      `DEDR07`/`DEDR08`, plain screen redraws (`DEIDSH`) that do not touch ATTRIB. `DEWSTR_02eb`, which would run
      `DEDR12` over the command's change list, has no caller anywhere in DED. **Names made by this MOVE stay
      highlighted.**
    - **ROUTE** (command 0x26, `DEROUC`). CONFIRM and EXECUTE call `DEROUT_0e41` → `DECNCT_2e09`. Its redraws are
      `DEDR05`/`DEDR06` and `DEDR03(0xFFFE, 0, …)`. With that first argument `DEDR03` skips its `DEFR14` branch and
      applies `DEOB04(0)` to TYPE 1 objects (the wires) only, not to names. **Names made by ROUTE stay
      highlighted.**

    A later WIRE edit to such a net copies the old name with its ATTRIB into the rebuilt frame
    (`FUN_0017_19e6`/`25e5`), then clears it in `DEWRTN`'s `DEDR12`. So the names still highlighted belong to nets
    last rebuilt by MOVE or ROUTE. This also explains why they are mixed with plain default names in the same
    drawings.
- **For rendering** the bit can be ignored: it only marks names that are not drawn.

### The file structure (November 2026)

DED does not write the drawing file itself. `DESTOR` hands the save to `DBXL`, a 189-byte stub whose entries are
all `MOV AH,7 ; MOV AL,n ; INT 0xD0 ; RETF`: calls into the operating system's database service. So the file is
DED's in-memory database, stored as it is. Its structure, and the names of all its fields, come from DED's debug
dumps: the FILE HEADER, CATALOG and LIB_MAP listings in `DEPRT1`, MODULE and FRAME DESCRIPTORS in `DEPRT2`, and
OBJECT DESCRIPTORS in `DEPRT4`. `../../Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings/dwgfile.py` reads it.

```
FILE HEADER  0x200 bytes. DSC_SIZE (0x200), LIBSEG_OFFSET, PROGMDL_OFFSET, PROGRAM_LENGTH, PROGRAM_ENTRY_COUNT,
             CATALOG_LENGTH, CATALOG_ENTRY_COUNT (byte 0x0c), LIB_MAP_LENGTH, LIB_MAP_ENTRY_COUNT, DATABASE_VERSION,
             DISPLAY_UNIT_HEIGHT, DISPLAY_UNIT_WIDTH, BORDER_TYPE[1], SUB_VERSION[1], CATALOG_ENTRY_SIZE (26),
             PROGMDL_ENTRY_SIZE (6), LIBSEG_ENTRY_SIZE (8), CATALOG_OFFSET[4] (0x200), FRAME_ID, BLOCK_, COMPONENT_,
             WIRE_ and BUNDLE_FRAME_ID (the highest IDs given out), TIME_STAMP[6]
             LIBSEG entries at LIBSEG_OFFSET, one per library segment: SIZE[2] OFFSET[4] USED_SIZE[2]
             PROGMDL entries at PROGMDL_OFFSET, one per module: SIZE[2] OFFSET[4]
CATALOG      26-byte entries, one per library symbol used: LIB_MAP_INDEX[2] LIB_SEG_OFFSET[2] NAME (Pascal string,
             16 bytes) REVISION[2] USER_COUNT[2] COMP_SIZE[2]
LIBRARY      the symbols (compiled .COBJ), each at LIBSEG[LIB_MAP_INDEX].OFFSET + LIB_SEG_OFFSET, COMP_SIZE long
MODULE       OP 4, DSC_SIZE[2] (13), BUFFER_SIZE[2], MODULE_SIZE[2], MARK[2], FREE_BYTES[2], BUSY_FRAMES[2];
             then frames up to an OP 3 (end_seq)
FRAME        OP 4, DSC_SIZE[2] (18), ID[2], CLASS[1], SIZE[2], recognition area X_ORG[2] Y_ORG[2] HEIGHT[2]
             WIDTH[2], PIN_COUNT[2]; then objects up to SIZE
OBJECT       OP[1] SIZE[2] TYPE[1] ID[1] VISIB[2] ATTRIB[2] ADR_MODE[1] X[2] Y[2], body
```

- **The container records are frames.** A frame groups one schematic item with its parts: a component with its
  names and parameters, or a wire net with its wires, connectivity and name. Frame CLASS is one of the dump's
  frame classes: 0 empty, 1 block, 2 component, 3 wirenet, 4 bundlenet, 5 external (page connectors), 6 area,
  7 cell. The recognition area is the frame's bounding box, used to pick it. `DEVFLT`'s default VISIB is chosen
  by this CLASS (see "The display test"), not by the library symbol.
- **How DED walks them.** The frame iterator `DEFI10` (0136:0002) starts at the module descriptor's end. It moves
  from frame to frame by SIZE (offset 6) until an OP 3. It skips CLASS 0 frames, and it doesn't use BUSY_FRAMES.
  The object iterator `DEFI07` (0130:0002) runs from a frame's DSC_SIZE to its SIZE. It treats OP 0 as a one-byte
  filler, steps over everything else by SIZE (offset 1), and returns only objects with TYPE ≠ 0.
- **Free space.** A deleted or rewritten frame becomes CLASS 0, with DSC_SIZE set to its SIZE, and keeps its old
  contents. A deleted object inside a frame becomes TYPE 0 (OP 4). The drawings hold much of this: 599 empty frames
  in the 141 drawings, with 6,159 wires and 1,427 components. Of the 716 that still have automatic names, 400 have
  only names that are live elsewhere (old copies of frames DED rewrote); 253 have names found nowhere live
  (deleted). Unused library space also holds leftovers, beyond each segment's USED_SIZE.
- **Connectivity** is in OP 4 (skip, not drawn) objects of TYPE 6, connection: one per wire net (see
  "Connectivity").
- **REVISION in the catalog is a part's orientation** (November 2026). DED 4.10.00 (July 1984) added rotating and
  flipping components inside the COMPONENT command: `RR`, `RL`, `FH` and `FV` MACRO (Daisy's GS_DMS release letter,
  6 July 1984, "Component Rotation"). Before that, each orientation was a separate library entry, such as
  `L3NAND` and `R3NAND`. Tried in the emulator: `COMPONENT` RETURN, `/SDINV` EXTRACT, the macro, EXECUTE, SAVE:
  - The turned part gets a **second catalog entry with the same NAME**. Its symbol is a new 100-byte copy in the
    library segment, **recompiled with the geometry already turned**: SDINV's 3 × 5 cells become 5 × 3, with other
    glyphs. CATALOG_ENTRY_COUNT goes from 1 to 2, and the unturned entry stays with USER_COUNT 0.
  - Its REVISION holds the orientation: 1 `RL`, 2 `RR` twice, 3 `RR`, 4 `FH`, 6 `FV`; 0 is as in the library.
  - The part record points to its entry by index (byte 13 of the record), not by name.
  - **Only one recovered drawing uses this:** Daisy's `DESENG08/USER/DTA_DEMO`, where LS1391 and one LS04 have
    REVISION 3 and both LS244s have 7. The other LS04 is unturned (entry 9, beside entry 13). All other catalog
    entries in the 155 distinct drawing files have REVISION 0. The renderer had looked symbols up by name, so it
    drew the unturned LS04 with the turned symbol. It now uses each part's own entry (`dwgfile.entry_symbols`,
    `symbols.stored_entries`); no other part in any drawing changes.

#### The module descriptor

`OP 4, DSC_SIZE (13), BUFFER_SIZE, MODULE_SIZE, MARK, FREE_BYTES, BUSY_FRAMES`, maintained by the frame manager
(`DEFR04`, `DEFR05`) and the UPDATE command (`DEUPDT`):

- **A new module** (`DEFR04` 015e:0190) gets its buffer size from the configuration, rounded up to a multiple of
  0x200 (0x1800, 0x1a00… in the files). MODULE_SIZE = BUFFER_SIZE − 14 (the descriptor and the end_seq byte),
  FREE_BYTES = MODULE_SIZE, BUSY_FRAMES = 0, MARK = 0. The body starts as one empty frame covering it all,
  followed by the end_seq.
- **Allocating a frame** (`DEFR04` 015e:0295 picks a module whose FREE_BYTES is large enough, 015e:005c carves the
  frame from an empty one): BUSY_FRAMES += 1. If the rest of the empty frame is larger than the configured minimum
  frame size, it stays an empty frame and FREE_BYTES −= the new frame's size. Otherwise the new frame takes the
  whole empty frame, its slack filled with a dead OP 4 TYPE 0 record, and FREE_BYTES −= all of it. If no module
  has room, a new module is added (015e:0563).
- **Freeing a frame** (`DEFR05` 0160:00cb): it becomes CLASS 0 and merges with empty neighbours. FREE_BYTES += its
  size, BUSY_FRAMES −= 1, MARK = 0.
- **UPDATE** (`DEUPDT` 0099:0221) compacts a module. MARK starts at DSC_SIZE (13) and serves as the write pointer:
  each live frame is moved down to module + MARK (0099:01c1), then MARK += its size and BUSY_FRAMES += 1. At the
  end FREE_BYTES = BUFFER_SIZE − (MARK + 1), MARK = 0, and the free space becomes one empty frame at the end (or
  padding if below 0x12 bytes).
- **Group files** (`DEHK12_0eb8`, 018c:0eb8, from the group commands in `DEGRPA`) are written in the drawing file's
  own layout. Their frames are packed into new modules (018c:0912), each with MODULE_SIZE = MARK = the bytes packed,
  BUFFER_SIZE = that + 14 and FREE_BYTES 0.
- **A drawing save** (`DESTOR` → `DEHK12_1007`, 018c:1007) refreshes the header (018c:0002), writes the catalog and
  library segments (018c:02bb), then writes each module verbatim, its whole buffer, recording BUFFER_SIZE and the
  file offset in its PROGMDL entry (018c:01c4). The loader (`DELOAD`) reads them back as they are. So a module
  keeps its buffer size and its MARK from session to session. **No code in this DED enlarges or resizes a
  module:** only the new-module routine (015e:0190) ever writes BUFFER_SIZE.
- **Nothing else reads MARK.** It is a work field.

Checked on all 1,031 modules of the 141 drawings:
- **BUFFER_SIZE = MODULE_SIZE + 14** in all of them.
- **The frames fill MODULE_SIZE exactly** in all of them.
- **BUSY_FRAMES = the number of live frames** in all of them.
- **FREE_BYTES = the total size of the empty frames** in 1,017. The 14 exceptions, with a larger FREE_BYTES, are
  all on Daisy's 1983 release disks.
- **MARK is 0 in 884.** In the other 147 it is always the body offset (from the end of the descriptor) of a live
  frame, never the first, often one with an out-of-sequence ID (a rewritten frame). This DED cannot produce such
  a value: it only clears MARK, uses it briefly during UPDATE, or sets it to MODULE_SIZE in group files. The
  header's TIME_STAMP (DAY, MONTH, YEAR as a word, then two time bytes) dates them. **Nonzero MARKs occur only in
  drawings last saved on or before 8 May 1984** (31 of 131 such drawings). All 9 saved from August 1984 on,
  including the 1985 AMY sheets, have MARK 0 in every module. The frame manager of this build is dated 27 March
  (`DEFR05`) and 16 April 1984 (`DEFR04`), and it keeps its next-fit pointer in the editor context
  (`context + 0x140`). So the values come from earlier DED releases, which evidently used MARK as a per-module
  pointer, probably to the last frame placed (inferred: that code is not in this build). They survive until a
  frame is allocated or freed in the module.
- **Checks.** Read this way, 140 of the 141 drawings parse completely. Every module, frame and object fits its
  parent exactly. The exception is a release-disk file cut off at 24 KB. All 1,786 catalog entries hold a symbol at
  the place the catalog gives. In 124 drawings the catalog's USER_COUNT equals the number of live component
  objects of each symbol. In the other 16 the count is off in either direction (DED's checker says frame counts
  can go stale until an UPDATE). The scanning decoder had found every object of the live frames, and also the dead
  copies.

## Operating-system calls and DED's error codes

DED's calls to the operating system (Maestro, `INT 0xD0`, 12 stub libraries) are listed and identified in
`OS_CALLS.md`. A by-product: **DED's internal status codes are its error messages.** Code −(0x100 + N) is
message N of `ERR_016`, DED's error file on the 4.10 update floppy. So `0xFE87` is "Cannot allocate memory" and
`0xFE6E` "INTERNAL error, case range detected, please SPR to DAISY". Codes quoted in this README read this way:

- `FDBD` is "Component name is not implemented on this request key";
- `FE61` is "INTERNAL error #1 detected in group operations, please SPR to DAISY", which suggests `^` was meant for
  groups;
- `FEF9` is "Unknown request";
- `FE8C` is "Missing parameter name (check parameter file)".

## Not yet established
- **What exactly pre-April-1984 DED stored in MARK** (see "The module descriptor"). Those releases are not
  available.
- **FREE_BYTES on the 1983 release-disk drawings** larger than their empty frames (14 modules), probably the
  same older accounting.
