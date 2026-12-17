# DNIX emulator (started December 2026)

The aim is to run Daisy's 5.01 design tools, and DNIX's own shell and commands, as `../Maestro_Emulator` runs the
4.05.10 tools. DNIX's shell works in a window with the keyboard, and most of the commands that are on the disks work in it. Nine design tools run to
the end so far, and DED, the schematic editor, works with the keyboard and the mouse:

| Program | What it does | Checked against |
|---|---|---|
| FSMC | compiles a state machine into a logic array | 4.05's output for the same input: the same, byte for byte |
| MINI | minimises the logic array | 4.05's: the same |
| PALVLA | assembles a PAL description | `VLAIF.OUT`, which Daisy shipped with its demo: the same |
| DANCE, DRINK, FIG | check a drawing, link its pages, and turn it into a state machine | `1.FSM`, which Daisy shipped with the same drawing: the same, byte for byte. 4.05 lists the inputs in another order |
| SPARC | compiles simulator models into a library | no exact check: it reports no errors, and the library holds the same three models as 4.05's, in the same layout but larger (11,695 bytes against 9,961) |
| SIFT | turns the linked drawing and SPARC's library into gates | the simulator of 4.05: it draws the same waves from 5.01's files as from 4.05's, pixel for pixel, on the FSMC and the PAL demo, see below. The files themselves order and number some entries differently. SIFT's file is repaired, see below |
| SOM | adds input waves and starting values, for the simulator | no check: it reports no errors on the FSMC and the PAL demo. 4.05's simulator does not read its files |
| DED | the schematic editor: opens a drawing, shows it and takes commands. Only `WIRE`, `SAVE`, `EXIT` and the menu have been tried | 4.05 with the same sheet, and with the same keys for a wire: the same lines and letters, pixel for pixel; colours, frame and cursor differ |
| TEC | the text editor: typing, inserting, deleting, moving a line, `SUB`, `EXIT` | a small file that it changed holds what it should |
| CED | the component editor: opens an empty page. Its commands have not been tried | looked at only |

It needs Windows, Python 3 and three packages, installed once with `pip install unicorn capstone pillow`. Then:

```
cd emu
python dnix_live.py sh                                                   the DNIX shell in a window; it starts all the others
python dnix_live.py                                                      DED live in a window, on Daisy's FSMC demo
python check.py                                                          the comparisons above, the shell, and the waves of two demos
python run.py --root DIR --dir /USER/FSMC_DEMO/PLA_DEF MINI PLA_OUT TO PLA_MIN
python run.py --root DIR --dir /USER/FSMC_DEMO/PLA_DEF --env PROFILE=/USER/ME --screen ded.png --keys "WIRE\r" DED 1
```

`DIR` is a folder of yours that stands for DNIX's `/`. Programs can write only there. They can also read everything on the release
disks, and find `/BIN` and `/SYSLIB` that way. `--trace` lists every system call. A call that is not done yet stops the run with
its name.

It needs Python with Unicorn (and Pillow for pictures), and `../Maestro_Emulator` (the processor and the object-file reader are shared).

| File | What it is |
|---|---|
| `DNIX_CALLS.md` | How a 5.01 program calls DNIX, how shared libraries work, and the order of work |
| `calls.tsv` | Every call in the DNIX kernel (211): name, argument bytes, handler, the Maestro 4.05 call of the same name, and who makes it |
| `usage.tsv` | For each 5.01 program and shared library: the calls it makes and the libraries it names |
| `emu/run.py` | Runs a program |
| `emu/dnix_live.py` | Runs the shell, DED or CED live in a window |
| `emu/dnix.py` | The system calls, each a method with Daisy's name |
| `emu/processes.py` | The calls for processes: starting a program from another, waiting for it, pipes, ports |
| `emu/screen.py` | The screen: DNIX's own screen manager, taken from the kernel file and run as it is |
| `emu/card.py` | The display card, which `../Maestro_Emulator/emu/render.py` draws |
| `emu/pcpu.py` | The 80286's protected mode, so that a program has more than 1 MB |
| `emu/program.py` | Puts programs and shared libraries in memory |
| `emu/check.py` | The comparisons |
| `unix_commands/` | Replacements for 24 Unix commands that are missing from the disks, compiled from Unix Version 7. Its README has the details |
| `fastload.py` | Reads the `FASTLOAD_1X` format of the DNIX commands and shared libraries |
| `tools/calls.py` | Writes the two tables from the release disks |
| `tools/rebuild_sift.py` | Puts back the lost sector of SIFT |
| `tools/sif_for_405.py` | Makes a file of SIFT 5.01 fit for the 4.05 simulator |

The design tools themselves are Intel object files, which `../Maestro_Emulator/omf86.py` reads.

## The shell

![A session in the DNIX shell](shell_501.png)

`python dnix_live.py sh` opens the shell in a window, in the folder `/USER/ME`. It is Daisy's adaptation of the Bourne shell of Unix (its version
text says November 1978), and runs from the release disks as it is. Commands may be typed in small letters. `INV /BIN` lists them, `HELP` is Daisy's own
help system, and `logout` or Ctrl+D ends the shell. The list beside the screen changes to TEC's or DED's keys when you start one of them.

**What works**, seen on the screen:

- **The shell:** pipes, `>`, `>>`, `<` and `<<`, `*` and `?`, variables, `$?`, back quotes, `for`, `if`, `case`, scripts with arguments, `&`, `cd`, `set`,
  `umask`, `exec`, `nw` (run a command in a window of its own). `exit` ends a script, but not the shell you type in.
- **The commands:** `INV`, `TYPE`, `COPY`, `RENAME`, `ERASE`, `MKDIR`, `MKFIL`, `CONCAT`, `GREP`, `MATCH`, `COMPARE`, `DUMP`, `CPL_TYPE`, `SETMASK`, `SPACE`,
  `BEEP`, `HELP`, `TEC` and `LOGIN`; and FSMC, MINI and DED from the table above. `SETCOLOR`, `KS` and `SETIME` start and take their options; what they set was not checked.
  The commands named nowhere here (`PACK`, `UNPACK`, `NLINE`, `SPOOL`, `VRS`, `MP1`, the other `LIB_` ones) start and print their help or an error about missing
  arguments; they were not tried further.

**What is different from a real DNIX:**

- **One program runs at a time.** A command with `&` runs to its end before the next prompt, and so does each part of a pipeline. Ctrl+C does nothing. The shell
  itself answers `wait` with "not implemented".
- **Owners, permissions and labels are not kept.** Everything belongs to the superuser, and everybody may do everything. `SETMASK` and `INV` work, but show that.
- **The disk is the folder.** `SPACE` always reports one disk with 32 MB free. The release disks cannot be changed: `ERASE` and `RENAME` work only on files
  in your own folder.

**What does not work:**

| Commands | Why |
|---|---|
| `cp`, `mv`, `rm`, `make` and 14 other Unix commands | they are not on the disk images: DNIX floppies 9 and 10 are missing. For 24 others, such as `ls`, `cat`, `sed` and `test`, `unix_commands` has replacements made from old Unix source, **which are not Daisy's**. With them Daisy's start-up file `/ETC/RC` runs up to its last line, `DRU`, which needs a call that is not written |
| `LIB_COMP`, `LIB_CREATE` | their files are damaged on the disks |
| `MOUNT`, `DIS`, `ENABL`, `SHOCONF`, `DRU`, `INITDISK`, `INSTAL`, `BACKUP` | they work on the disk drives themselves, which are not imitated |
| `MAPS2`, `MEMSTAT2`, `CPUTL` | they show the kernel's memory and processes, through calls that are not written |
| `BSH`, `NCP`, `NETINV`, `XNSRCP`, `TAPEUTL`, `UFX` | batch jobs, network and tape: the calls for messages between processes are not written, and there is no network |
| `MEMFIL` | a kernel setting that is not written |
| `VT100`, `TABLET`, `MOUSE`, `DFX` | `VT100` stops at an interrupt of the processor; the other three report an error of their own. Not looked into |
| `MKNOD` | needs a symbol table that is not on the disks |

When the emulator, not DNIX, stops a command, the message starts with `[emulator:`, and the shell goes on.

## DED on the screen

![DED 5.01 with the demo's flow chart](ded_501.png)

Daisy's FSMC demo, sheet 1, as DED 5.01 draws it. To make the picture, copy `USER/DEMO/FSMC_DEMO` from the disk `UNK15` to `DIR/USER`, and
`PROJECT/CSD/PROFILE.DED` from `UNK05` to `DIR/USER/ME/PROFILE`, and run the last command above without `--keys`. It takes about three seconds.
The program runs until it ends or waits for a key, and then the picture is saved.

**Live.** `python dnix_live.py` opens the same sheet in a window and takes about three seconds to start. Type a command, such as `WIRE` and RETURN;
the list beside the screen shows which PC key is which Daisy key. The mouse is the puck: left is SELECT, right MARK, middle PLACE. The first time, it
copies the demo and the profile to `emu/root`, and works there (`--root DIR` for another folder). `SAVE` changes that copy, never the release disks.

- **The arrows** belong to the program when DNIX starts, and DED only beeps at them. Key 8E gives them to the cursor. The window sends that
  key when DED starts, and when it ends; Ctrl+W sends it again.
- **A wire starts where the cursor is** when you type `WIRE`, before the first MARK. DED 4.05 does the same.
- The screen is drawn again only when the program waits for a key. Blinking and the bell are not imitated, and neither are the soft keys.

Nearly everything in the picture is Daisy's own code at work: DED, its shared libraries, the kernel's window and screen manager and
its display driver. Python answers only what these ask of the rest of the kernel, and draws the card's memory.

- **Colours.** They are the kernel's own table, with the four changes that DNIX's start-up file `/ETC/RC` makes. Each object in a drawing
  keeps its own colour group. This sheet was drawn with 4.05, whose group 0 was green wires on a red and white symbol. In 5.01 group 0 is
  the terminal's colours, so the wires are blue. Objects drawn new in 5.01 would get group 3 (`DED_COLOR`), which has 4.05's colours.
- **The red bar** is the window's title bar. It is empty: a title is set only with Daisy's "Rainbow" display board, which is not imitated.

## Simulating with 4.05

The simulators of 5.01 (DLS and others) were sold separately and are not on the disks. DLS 4.05, in `../Maestro_Emulator`, can simulate a design
that the 5.01 tools have prepared, if SOM 4.05 takes over after SIFT:

1. **5.01:** SPARC, DANCE, DRINK and SIFT, and FIG, FSMC and MINI for a logic array.
2. **Put the names in 4.05's order:** `python tools/sif_for_405.py 1.SIF 1.SIF`. Both versions sort the names in `1.SIF`. Where several entries have the same name,
   4.05 puts those without a number last, and 5.01 first. Without this step DLS runs, but `GET FMT` fails in the FSMC demo (SIM E 71).
3. **4.05:** SOM and DLS. They need `SOM_MCF` and `FMT` in 4.05's form; 5.01 writes `SOM_MCF` with another syntax. Daisy's demos are on the disks in both
   forms, 4.05's on `DESENG08`. In the PAL demo, 5.01's drawing calls the parts C1 and C3 of 4.05's `CMP1` and `CMP3`, so `SOM_MCF` has to as well.

`check.py` does this with both demos.

**The files of SOM 5.01 cannot be used.** DLS 4.05 stops with "SIM E 111: Null array size". `IMAGE.SOM` and `T0.SOM` begin with 18h instead of 16h, probably the
version of the format, and the rest differs too: with 16h written there, DLS stops the same way.

## How far the others get

| Program | Stops at |
|---|---|
| DED, CED | Without a screen (`--screen`, or `dnix_live.py`) they stop at a request only a window can answer |
| VTR | ends by itself: "cant get input port" |
| SING | ends by itself: "Unable to get argument count" |
| SMT | prints its help and ends; not tried further |
| CMAKER | asks for a file name and waits for a key |

**SIFT is a repaired copy.** The only 5.01 copy (`UNK18`) has lost one 256-byte sector, at 391,680 of 403,519. `tools/rebuild_sift.py`
works the bytes out and writes the whole file to `../Disk_Images/extracted_joined`, where the emulator finds it. They were not read from a
disk. The gap falls in a regular table of calls to `UTMISC.LIB`, and the four lost entries differ from their neighbours only in numbers
that follow from the pattern or stand in the same table of the other 5.01 programs. SIFT itself calls only the last of the four
(`UTL_SM_DISPLAY`, which shows its messages); the other three have not been tried. Daisy's own command for the demo, from its `FSMC.DEMO`,
is `SIFT -C SIF_CONFIG -LIB SIF.LIB -M5`.

DANCE, DRINK, FIG, SIFT, SOM and DED need a profile: the environment variable `PROFILE` names the **folder** that holds a file called
`PROFILE`. The 5.01 TCAL demo has one, which the table was made with: `--env PROFILE=/USER/DEMO/TCAL_DEMO`. Without it they report
an error.

## Daisy's own faults, left as they are

- `MINI FILE` without `TO` minimises the file in place, through `/TEMP/HWC_TMP.TMP`. It adds one byte, FF, at the end: the copy loop
  asks for the end of the file before it has tried to read past it.
- The shell's own `login` cannot start `LOGIN`: it passes a list of ports that is none. `/BIN/LOGIN` works (name `superusr`, no password).
- If MINI cannot create the temporary file, it empties the input file.
