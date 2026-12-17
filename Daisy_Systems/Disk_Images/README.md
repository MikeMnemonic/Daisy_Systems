# Daisy release disks

Images of Daisy Systems' own software floppies, 1983–85, from bitsavers
(http://bitsavers.org/bits/Daisy_Systems/, downloaded 19 November 2026). They are not Atari's files. They are the
software Atari's Daisy workstations ran. They are kept here because they hold the system directory `/PROJECT`, which
Atari's backups left out, and because they showed how Daisy's fonts are laid out. That made it possible to draw the
AMY schematics with Daisy's own symbol artwork (see `../../Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings/README.md`,
"The symbol font").

## Folders

| Folder | Contents |
|---|---|
| `images/` | 60 of the 67 files on bitsavers, exactly as there and in its folder layout (the other 7 were exact copies and were removed, see below): ImageDisk (`.IMD`) floppy images, and for the 1983 set a photo of each label (`.jpg`) |
| `extracted/` | The files read from each image by `daisydisk.py`, one folder per image, under their own paths on the disk (1,173 files, 54 empty directories). 22 of them have gaps, see the next line |
| `extracted_lost_bytes.tsv` | The 22 extracted files with bytes on unreadable or missing sectors: how many, where, and whether another read of the same disk has them |
| `extracted_joined/` | Eight of those files made whole from two reads of the same disk, and one, `SIFT`, with a lost sector **worked out, not read** |
| `extracted_old_paths.tsv` | Each of the 931 files' path in the first extraction (with `@` folders) and its path now |

Each image was converted and read with `../../Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings/daisydisk.py`
(`list`, `extract`, `flat`). The disks are 8-inch, 77 tracks, with a file system of 512-byte blocks; the format is
described in that script.

In `extracted/`, each image's folder holds the disk's own tree from its root directory, for example
`…DESENG09/SYSTEM/COMMANDS.EMO/DED`.

**Folder names (21 November 2026).** The first extraction named each top folder after the block number of its
directory (`@017e`), because the disks' root directories were not decoded. Four things were missing, and are now in
`daisydisk.py`:
- **The root.** Every disk's root directory has its name block at block 0x10.
- **Directory records.** Byte 1 of a record is its type: 0x0F (or 0x0E) a file, 0x8F (or 0x8E) a directory
  (bit 0x80). A directory's record has no `FF FF` marker at +8; its pointers lead to the directory's own name blocks.
  The old reader accepted only file records, so it rejected every directory that contains a subdirectory, the roots
  first. **The files in those directories were not extracted at all**, not just left unnamed.
- **Multi-chunk directories.** A directory is a run of 7-block chunks: a name block and six record blocks, 24
  entries each. Its size is 0xE00 per chunk, and its pointers list the chunks' name blocks. For example, DTV disk 2's
  `INCLUDE` is 0x2A00, three chunks.
- **Gaps.**
  - A deleted entry is an all-zero name slot. It is kept as a gap, because records are matched to names by slot.
  - One name, `PROJECT/CSD` on UNK19, has an all-zero record and is listed as having no record.
  - The DNIX disks' file `ROOT` has `FF 7F` instead of `FF FF` at +8.

**Results:**
- **All reached from the root:** every file found on the 59 images is now reached from its root. (24 files were still
  missed, and some have unreadable sectors: see "The disk reader corrected".)
- **Nothing lost or changed:** all 931 old files are present, byte for byte, under their real paths
  (`extracted_old_paths.tsv`).
- **293 files were never extracted before**, including:
  - **the OS boot disk:** `MON286.RAM`, the boot monitor (an object module, `MON286_V103`), and `SYSTEM/USERINFO`.
    `MAESTRO2.SYS` now reads automatically and is identical to the copy reassembled by hand (below);
  - **the DNIX 5.01 disks:** their own `MAESTRO2.SYS` (552,475 bytes, a later Maestro), `ROOT`, `BIN/LOGIN`,
    `ETC/PASSWD` and the `SYSLIB` libraries;
  - **six Daisy example drawings**, now rendered in
    `../../Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings/rendered_DaisyDisks`;
  - **the image `UNK09`**, which had no folder before.
- **Real folder names**, for example: DED in `SYSTEM/COMMANDS.EMO` (DESENG09) and `SYSTEM/COMMANDS.SMO`
  (DESENG01); the fonts in `PROJECT/FONT`; `FSM_LIB.REV2` in `PROJECT/LIB/DED_LIB`; the examples under `USER/…`.
- **The old tree** is kept outside the archive only, as the backup made for this change.

## The disks

| Image | Label (from the image's comment) | Notes |
|---|---|---|
| `Daisy_bitpile/DAISY1/DESENG01`–`10` | Design Engineering v4.05.10, May 1984–85, disks 1–10: DED (the schematic editor), CED, SPARC, SED, DLS, DRINK, SOM, DMLC/DMLI, SIFT, TIN, TCAL, DANCE, PAL/VLA, FSMC, help, DTV | The release closest to the Atari drawings. **DESENG05** holds a `/project` directory with `LINE.FONT`, `GRAPHIC.FONT`, `ROTATE.FONT`, `SYMBOL.FONT` and `VLA.FONT` (`extracted/…DESENG05/PROJECT/FONT`) |
| `Daisy_bitpile/DAISY/DE405_02` | The same release, disk 2 | Another read of `DESENG02`. `DE405_01`, a copy of `DESENG01`, was removed (see below) |
| `Daisy_bitpile/DAISY1/UNK04__FL6` | Unlabelled; a 4.10.00 update floppy | **Carries `/PROJECT`** (`extracted/…UNK04__FL6/PROJECT`): the fonts, `PROFILE`, `PARAM`, `DED_CONFIG`, `DED_MENU` and others, 20 files, plus `/SYSERR`. Its release letter is in the image as text and lists these files with their sizes |
| `Daisy_bitpile/DAISY1/DED__FL2` | Daisy Modeling System, DED, June 1984, 2 of 6 | |
| `Daisy_bitpile/DAISY1/UNK00`–`UNK20` | Unlabelled; bitsavers' names give BASIC 5.01, VSS 4.4.1, DNIX OS v5.01 and a processor interface | A later 5.01 release: fonts there are under `/PROJECT/FONT/` |
| `Daisy_bitpile/DAISY1_try1/` | Earlier reads of three of the `DAISY1` disks. Six more were exact copies and were removed (see below) | They agree with their `DAISY1` counterparts wherever both could be read; their unreadable sectors differ |
| `Daisy_bitpile/DAISY_SY/` | Maestro v4.04–4.05, the 80286 operating system: boot disk, disk 3, and diagnostics for the CPU and the tape and SMD disks, November 1984 | |
| `Daisy_8in_1983/` | The 1983 set: diagnostics, DMS, hardware compiler, verification and DTV disks 1–4 (two reads of each DTV disk, which hold identical files) | Label photos alongside |

## The /PROJECT fonts

These are from floppy 6 of the 4.10.00 update (`extracted/Daisy_bitpile__DAISY1__UNK04__FL6/PROJECT`):

| File | Size | What it is |
|---|---|---|
| `LINE.FONT` | 1,312 | "GRAPHIC LINE": 108 bitmaps of wire and bus pieces in three weights, and 214 table entries. The line font for wires, not symbols |
| `GRAPHIC.FONT` | 276 | "GRAPHIC TEXT": 16 bit-pattern entries, not character pictures |
| `ROTATE.FONT` | 276 | "GRAPHIC ROT TEXT": the same for rotated text |
| `SYMBOL.FONT` | 8,948 | Daisy's stock symbol font. It matches Atari's archived copy (`../../Atari_IC_Design/07_Schematic_Drawings/Daisy_Design_Archives/BOB_DAI_unpacked/BOB/PROJECT/SYMBOL.FONT`) except for ten 256-byte stretches, where Atari redrew gate pieces |

## What the disks say about the hardware

This was gathered in November 2026, to judge whether the software could run in an emulator. The DNIX 5.01 disks
(`DAISY1/UNK*`) say:

- **Models:** a system-information utility (`SHOCONF`, on `UNK08`) recognises the Logician I (8086), Logician II
  (80286), Logician PC (XT) and Logician PC (AT). The release letter also mentions a "Personal LOGICIAN" and a
  "Megalogician" simulation accelerator. Atari's 1983–85 machines were Logicians: Multibus 80286 systems with an SMD
  disk controller, running Maestro in protected mode (boot disk `DAISY_SY/OS_1`).
- **Display hardware:** DED, the schematic editor, draws by sending graphics primitives and display objects to a
  "display processor" (its error messages, `DESENG09`). The DNIX boot floppies come in two kinds: one for
  "font graphics systems", the 80286 Logician without the optional Bitmap Graphics Accelerator, and one for systems
  with that accelerator (`UNK14`). The font-graphics display is presumably why symbols are built from font tiles.
- **Disk space:** DNIX 5.01 is 12 floppies. It needs 7 MB free, plus a 2 MB swap file for virtual memory (`UNK14`).
  The supported hard disks include 40 and 80 MB drives, an Eagle 475 MB and a CDC drive.
- **The Personal Logician** installs on a PC hard disk split into a DOS partition and a DNIX partition. It boots
  from a monitor floppy, then an operating-system floppy (Ctrl-Scroll Lock reaches the monitor), and then loads
  floppies 4–11. Floppy 1 is in DOS format and the rest in Daisy-DNIX format. Only an index of the letter's headings
  survives (`UNK11`, apparently saved search output, with line numbers into `REL.LET`); the text of the Personal
  Logician sections, including any hardware list, is not on these disks.
- **Copy protection:** the Basic Application package, which includes DED and CED, "is unprotected and may be copied
  to any Daisy workstation". Most options are protected and need a key diskette, or a 36-character authorisation
  code tied to the machine's serial number, entered with `ENABL` (`UNK05`, `UNK08`, `UNK09`).
- **Media:** all of these images are 8-inch floppies. A PC-based Logician would have used 5.25-inch disks, so these
  sets are probably the Multibus Logician distribution, even where the letter also covers the PC models.

**How extraction works.** `daisydisk.py` follows each file's block pointers like a Unix inode: 12 direct runs, then a
single-indirect and a double-indirect block. All 1,248 files on the 59 images read to their full size, 22 of them with gaps, including the
programs, for example DED, the schematic editor (`…DESENG01/SYSTEM/COMMANDS.SMO/DED`, 735,163 bytes, and `…DESENG09/SYSTEM/COMMANDS.EMO/DED`,
578,766 bytes).

**Correction (19 November 2026).** The first extraction read every file as one contiguous run. That silently
copied the pointer block into 176 larger files, `DED_MENU` among them, and skipped the programs. All of
`extracted/` was regenerated with the corrected reader. Each of the 176 files was checked: it now equals the old
version with exactly the pointer blocks removed.

**Exact copies removed (December 2026).** There were 59 images. Seven of them held the same sectors as another image,
byte for byte, and only the comment at the start of the file differed. They and their folders in `extracted/` were
removed, so 52 images are left. Counts of 59 images and 1,248 files elsewhere in these notes are from before that. The
removed files are still in the SVN history.

| Removed | Same as | The removed image's comment |
|---|---|---|
| `DAISY1_try1/DED2__FL2` | `DAISY1/DED__FL2` | IMD 1.17: 20/11/2010 16:55:56 / modeling system / ded jun 1984 / 2 of 6 |
| `DAISY/DE405_01__REL_4510.1` | `DAISY1/DESENG01` | IMD 1.17: 20/11/2010 16:47:19 / design engineering v4.05.10 / ded(sm0) / 4_05_10.let / may 1984 / disk 1 of 10 |
| `DAISY1_try1/UNK01__BASIC_5_01_00.4` | `DAISY1/UNK00__BASIC_5_01_00.4` | IMD 1.17: 20/11/2010 16:59:32 / unlabeled 01 |
| `DAISY1_try1/UNK02__VSS_4.4.1` | `DAISY1/UNK01__VSS_4.4.1` | IMD 1.17: 20/11/2010 17:01:56 / unlabeled 02 |
| `DAISY1_try1/UNK03__DNIX_OS_V5.01_1` | `DAISY1/UNK02__DNIX_OS_V5.01` | IMD 1.17: 20/11/2010 17:03:47 / unlabeled 03 |
| `DAISY1_try1/UNK04__VSS_4.4.1` | `DAISY1/UNK03__VSS_4.4.1` | IMD 1.17: 20/11/2010 17:06:34 / unlabeled 04 |
| `DAISY1_try1/UNK05__FL6` | `DAISY1/UNK04__FL6` | IMD 1.17: 20/11/2010 17:09:01 / unlabeled 05 |

Copies that differ in any sector were kept: the damaged pairs complete each other's lost sectors.

**The disk reader corrected (12 December 2026).** An audit of every block on the 59 images found four faults in
`daisydisk.py`, and `extracted/` was made again with them put right. Nothing that was there before has gone; 24 files
are new, 4 have changed, and the other 1,220 are byte for byte as they were.
- **Lower-case names ended a directory.** On the DNIX disks `sh`, `dd`, `mt` and `tar` are in lower case. The reader
  stopped at the first such name, so the rest of that directory was missing too: `BIN/sh`, `BIN/SPACE` and `BIN/MOUNT`
  (UNK02, UNK06 and UNK07, as far as each has them) and `USR/BIN` on UNK11.
- **Two directories were left out completely** because one of their names has no usable record: `ETC` on UNK13, with the
  start-up script `RC`, and `SYSTEM/CONFIG` on UNK14, with the spooler, terminal and system configuration files.
- **Missing sectors were closed up.** Four images lack some sectors (UNK09, UNK14, `DAISY1_try1/UNK07`, `DE405_02`). All
  that followed a missing sector moved forward, which scrambled three files: `BIN/LIB_CREATE` on UNK09, and `BIN/LOGIN` and
  `BIN/MOUNT` on `DAISY1_try1/UNK07`. Every sector now keeps its place.
- **The run length was guessed** from the spacing of a file's runs, but the directory record gives it. The guess was
  wrong for one file: the last 858 bytes of `PROJECT/LIB/SIFT_SRC/BASIC_FMS.REV7` on UNK18 came from the wrong place.

**Files with lost bytes.** 22 files have bytes on sectors that the image marks as unreadable or lacks. Each such sector
is filled with E5 in `extracted/`, and **these programs should not be trusted to run**. An earlier version of this file
said that nothing was unreadable, which was wrong. `extracted_lost_bytes.tsv` lists every one, with the offsets. Where
another read of the same disk is in the archive, the table names it and says how many bytes neither read has. The two
reads agree wherever both could be read.
- **Eight files are complete between two reads, and are joined in `extracted_joined/`**, under the same paths:
  `BASIC_APP.501` and `DED_MENU` (UNK05), `MOUNT` and `XLAT.LIB` (UNK06), `DRU` (UNK07), `DRU` and `MOUNT`
  (`DAISY1_try1/UNK08`) and `SING` (`DE405_02`). Only the lost bytes were filled in. `MOUNT`, `XLAT.LIB` and `DRU` then
  equal the whole copies on UNK02, byte for byte. `extracted/` still holds what each image holds, gaps included.
- **Eight more have a whole copy on another disk:** `COPY`, `LOGIN` and `sh` (UNK06, `DAISY1_try1/UNK07`) and `sh` (UNK07,
  `DAISY1_try1/UNK08`). UNK02 has all three programs whole, at the same size and equal wherever the damaged ones
  could be read. Use UNK02's.
- **Six are incomplete everywhere:** `KS`, `LIB_ADD`, `LIB_COMP` and `LIB_CREATE` on UNK09, `TABLET` on UNK08 and the 5.01
  `SIFT` on UNK18. (Older versions of `TABLET` and `SIFT` are whole on other disks.)
- **`SIFT` is repaired by reconstruction** (December 2026). `extracted_joined/` has a whole copy, but its 256 bytes from 5FA00h come from
  no disk: `../DNIX_Emulator/tools/rebuild_sift.py` works them out from the pattern around them and the other 5.01 programs, and
  says how. The repaired program runs in the DNIX emulator. The damaged file is in `extracted/` as before.

**What the audit found otherwise:**
- **Boot disk and OS disk 3** (`DAISY_SY/OS_1`, `OS_3`): every file is as long as its record says. Outside the files there
  are only blocks 1–3, the volume's own. 3 and 5 sectors are unreadable, all in unused space.
- **Deleted files:** none can be recovered. Maestro clears a deleted file's name and record. Some disks hold leftover
  text in unused blocks, mostly parts of Daisy's letters, or old copies of files they still have.
- **Second reads:** both reads of each of the four DTV disks hold identical files; only directory and volume blocks
  differ. The nine `DAISY1_try1` disks and `DE405_01`/`_02` agree with their counterparts wherever both could be read.
- **Names without a record** (a name is all there is): `DEV_CONFIG` in UNK14's `SYSTEM/CONFIG`, `PROJECT/LIB/FORMAT_SIZE`
  on UNK18, `PROJECT/CSD` on UNK19, and `SYSTEM/DATA` and `SYSTEM/COMMANDS0/&` on the 1983 hardware compiler disk.
- **`LOGICIAN.SYS`** is on none of the disks; the name occurs only inside `MAESTRO2.SYS` and `INITDISK`. `INITDISK` copies
  `/LOGICIAN.SYS` and `/MONITOR.RAM` from the running system to a new disk, and its help calls the first the operating
  system file. So it is almost certainly Maestro itself under its installed name, not a missing configuration file.

**The Maestro operating system (21 November 2026).** The boot floppy `DAISY_SY/OS_1` keeps its system files in its
root directory, which `daisydisk.py` did not list at the time (it does now, see "Folder names"). Its names are at
block 0x10: `FLOPPY`, `SYSTEM`, `TEMP` and
`USER` (directories), `MAESTRO2.SYS` and `MON286.RAM`. Their records are in blocks 0x11–0x12, in the usual layout:
a 14-byte header, then 120-byte records with the size at +10 and 14 block pointers at +14.

`MAESTRO2.SYS` was reassembled by hand and saved as `extracted/Daisy_bitpile__DAISY_SY__OS_1__BOOT_405/MAESTRO2.SYS`:
- **Size and blocks:** 339,135 bytes, from twelve 8-block runs starting at block 0x17, then the runs listed in the
  single-indirect block 0x77.
- **Content:** Maestro II V4.05 of 26 October 1984, the operating system DED ran on. It is an Intel object module
  like DED (3,629 records, all checksums valid), so `../Maestro_Emulator/omf86.py` reads it.
- **Use so far:** its screen manager was read to settle DED's display calls (see `../Maestro_Emulator/OS_CALLS.md`, "SCRL").

**`MON286.RAM`, the Logician 2 RAM monitor (examined 21 November 2026).** It is 93,462 bytes, from block 0x2B0, and
is now extracted with the rest.
- **Format:** an Intel object module like DED and Maestro (`../Maestro_Emulator/omf86.py` reads it): 46 source modules, 61
  segments, every checksum valid. It identifies itself as "LOGICIAN-2 RAM MONITOR V1.03.00".
- **What it does:** it runs the power-on diagnostics, then a command monitor on the console that boots Maestro (`B`,
  from `:HD:` or `:FD:MAESTRO2.SYS`). It also loads and debugs programs: a loader for load-time-locatable modules, and
  symbols and line numbers read from the modules' debug records. Its full command summary is in its code:

  | Command | Purpose |
  |---|---|
  | `B` | boot the operating system |
  | `L`, `R` | load / run a program file |
  | `D` | display memory as bytes, words, disassembly, 286 descriptors or interrupt gates |
  | `S`, `A`, `M`, `C`, `F` | change, fill, move, compare and search memory |
  | `I`, `O` | port input and output |
  | `G`, `N` | go with up to four breakpoints, single-step |
  | `X` | registers |
  | `H`, `E`, `P`, `T`, `DM` | debug symbols, line numbers and domains |
  | `Q` | power-on diagnostic results |
  | `Z` | alternate console |
  | SWITCH key | show the application screen |

- **The hardware, as its diagnostics list it:**
  - memory and the parity circuit, the interrupt controller, serial channels A and B, the real-time clock;
  - **page buffers 0 and 1, the font buffer and the VC (video controller) registers**, the display hardware the DED
    emulator models: two pages of character cells, the font memory, and the scroll registers;
  - the disk interrupt, the disk controller and a host adaptor.

  If the keyboard fails, it asks for a "dumb terminal".
- **Protected mode:** a general-protection handler reports the cause of each 286 fault. Depending on a flag
  (`DG`), it can skip the instruction or fill in a register and carry on.
- **Its file-system reader (`MNFS_OPEN`) confirms the disk format worked out above:**
  - it searches 24 name slots per directory chunk, 20 bytes each;
  - slot k's 120-byte record is in the block after the name block plus k / 4;
  - opening a record whose first word has bit 15 set (byte 1 bit 0x80, a directory) as a file fails with 0xFF3F;
  - files have 12 direct pointers.

  It also checks a per-directory in-use bitmap, one bit per slot, most significant bit first, before reading a
  record. `daisydisk.py` uses zeroed name slots instead, and recognises a directory by the signature at byte 488 of its
  name block (`DIRECTORY@BLOCK@NO@1`; its record blocks have `@NO@2`). Where the bitmap is stored, and whether it ever disagrees
  with the name slots, was not checked.
