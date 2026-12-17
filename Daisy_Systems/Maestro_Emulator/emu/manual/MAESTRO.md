# Maestro on the emulator: user manual

Maestro is the operating system of Daisy Systems' Logician, the 1980s workstation for designing chips and boards. You
work with it by typing commands at a prompt, `CMD>`, much as in DOS: to look round the disk, copy files, edit text and
start the design programs.

This manual covers Maestro II V4.05, the version on Daisy's boot floppy, running on a PC under the emulator in
`Daisy_Systems/Maestro_Emulator/emu`. The prompt, the commands and the messages are Daisy's original program code. The emulator
stands in for the processor, the disk and the screen. Where something does not work because of the emulator, the text
says so, and [section 12](#12-what-does-not-work) lists it all.

The commands and replies shown here were run on the emulator. Some blank lines have been left out. For drawing
schematics with DED, see [the DED manual](MANUAL.md).

## Contents

1. [Starting and leaving](#1-starting-and-leaving)
2. [A first session](#2-a-first-session)
3. [The disk and the floppies](#3-the-disk-and-the-floppies)
4. [How to write a command](#4-how-to-write-a-command)
5. [Moving around and listing](#5-moving-around-and-listing)
6. [Working with files](#6-working-with-files)
7. [TEC, the text editor](#7-tec-the-text-editor)
8. [Running the design programs](#8-running-the-design-programs)
9. [Command reference](#9-command-reference)
10. [Keys](#10-keys)
11. [Messages, and what to do](#11-messages-and-what-to-do)
12. [What does not work](#12-what-does-not-work)
13. [Maestro for DOS users](#13-maestro-for-dos-users)
14. [Where this information comes from](#14-where-this-information-comes-from)

---

## 1. Starting and leaving

You need Python 3 on Windows, and three packages, which you install once:

```
pip install unicorn capstone pillow
```

Open a command prompt in `Daisy_Systems/Maestro_Emulator/emu` and type:

```
python maestro_live.py
```

The first start takes a few seconds longer, because it builds the disk. Then a window opens, already logged in as the
user `SYSTEM`:

```
MAESTRO II  V4.05
COPYRIGHT 1981,1982,1983 DAISY SYSTEMS CORP., SUNNYVALE, CA.
USER: SYSTEM
PASSWORD:
CMD>
```

![The Maestro window](images/37_maestro_window.png)

*The terminal is on the left. On the right are the floppy drive and a list of common commands.*

To leave, close the window. Everything you saved stays on the disk for next time. `LOGOFF` does not close the window: it
asks for a user name again. Answer `SYSTEM`, and `SYSTEM` again for the password, which is not shown.

| Option | Effect |
|---|---|
| `--no-login` | do not log in; type the user name and password yourself |
| `--floppy DESENG05` | start with this floppy in the drive |
| `--disk FOLDER` | use another folder as the disk |
| `--reset` | build the disk again. **This deletes everything you made on it** |
| `--scale 2` | draw the graphics screens twice as large |
| `--lowercase` | send small letters as typed. Maestro's own commands need capitals, so normally leave this off |
| `--log FILE`, `--trace` | write a log, for finding faults |

## 2. A first session

Type each line and press Enter. The window turns small letters into capitals for you.

**1. See where you are.**

```
CMD> SHOWCONTEXT
DIRECTORY:/USER/SYSTEM
...
USER NAME:SYSTEM
```

**2. Make a directory of your own and go there.** Note the space between `/USER` and the new name.

```
CMD> MKDIR /USER MARVIN
CREATED DIRECTORY /USER/MARVIN
END OF COMMAND PROCESSING
CMD> CHA /USER/MARVIN
```

`CHA` says nothing when it succeeds.

**3. Write a small file** with the text editor:

```
CMD> TEC HELLO.TXT
```

The window changes to the editor's screen. Type two lines of text, with Enter between them.

![TEC](images/38_maestro_tec.png)

Press **Esc**, type `EXIT` and press Enter. The file is saved and `CMD>` comes back.

**4. Look at the file, and at the directory.** The `-` means "the directory I am in".

```
CMD> TYPE HELLO.TXT
/USER/MARVIN HELLO.TXT  MY FIRST FILE ON THE LOGICIAN
IT HAS TWO LINES
47 bytes transferred.
CMD> INV -
  DIRECTORY  /USER/MARVIN/
  ------------------------------
  HELLO.TXT       [TER] SIZE=47
SUM OF SIZES OF TERMINAL FILES LISTED=47
END OF COMMAND PROCESSING
```

**5. Open a drawing.**

```
CMD> CHA /USER/XROM
CMD> DED 1
```

Press Enter once more when DED has started, and the first sheet appears:

![DED started from Maestro](images/39_maestro_ded.png)

To leave DED, type `EXIT` and press Enter **twice**. The second Enter accepts the name of the page. If you leave it out,
DED takes your next command for a page name.

**6. Tidy up.** Delete what is in your directory, then the directory itself. The first command asks before it starts;
answer `Y`.

```
CMD> CHA /USER
CMD> ERASE /USER/MARVIN (DE)
DO YOU WANT TO ERASE FILES NAMED * IN THE WHOLE SUBTREE ROOTED AT /USER/MARVIN/?
Y
TERMINAL FILE /USER/MARVIN/HELLO.TXT ERASED
...
CMD> ERASE MARVIN (D)
DIRECTORY /USER/MARVIN ERASED
```

## 3. The disk and the floppies

There are no drive letters. Everything hangs from one root, `/`.

| Directory | What is in it | Can you change it? |
|---|---|---|
| `/` | the disk | yes |
| `/USER` | a directory for each user or project, and Daisy's demos | yes |
| `/PROJECT` | settings, menus and part libraries that the programs share | yes, with care |
| `/SYSTEM/COMMANDS0` | the programs; a file here can be run by typing its name | yes, with care |
| `/SYSERR` | the programs' error messages | yes, with care |
| `/TEMP` | temporary files | yes |
| `/FLOPPY` | the floppy in the drive | no |
| `/FLOPPIES` | every floppy of the archive, each as a directory | no |

**The disk** is an ordinary Windows folder, `%LOCALAPPDATA%\DaisyMaestro\disk`. It starts as a copy of the files a
Logician would have had after installation. Nothing you do in Maestro changes the archive itself. If you spoil the
disk, `--reset` makes a new one.

**The floppy in the drive** is chosen in the panel on the right. It can be read at once; no `MOUNT` is needed. You can
also reach any floppy directly:

```
CMD> INV /FLOPPIES
CMD> INV /FLOPPIES/DESENG05 (DE)
CMD> COPY /FLOPPIES/DESENG05/PROJECT PROF_FIX TO -
```

**Installing software** from a floppy is one command, the one Daisy gives in its release letter. It copies every
directory of the floppy to the disk and replaces older files:

```
COPY /FLOPPY TO / (DE,B)
```

The 4.05 system and its design programs are already installed. Do not install the floppies marked V5.01 (several of the
`UNK` ones): they belong to Daisy's later system, DNIX, and their programs do not run here.

## 4. How to write a command

```
COPY /USER/XROM 1.DRAW TO /USER/MARVIN *.OLD (B)
```

A command is a name, then files, then options in brackets.

**A file is its directory, a space, and its name:** `/USER/XROM 1.DRAW`. This is the main surprise for a DOS or Unix
user. Writing `/USER/XROM/1.DRAW` is refused by most commands, with "LAST SEGMENT IN PATHNAME MUST NOT BE TERMINAL". A
name alone means a file in the current directory.

| Written | Means |
|---|---|
| `/USER/XROM` | that directory, from the root |
| `/USER/XROM 1.DRAW` | a file in it |
| `1.DRAW` | a file in the current directory |
| `-` | the current directory |
| `-ALU` | the directory `ALU` inside the current one |
| `..` | the directory above |
| `..ROM` or `+ROM` | the directory `ROM` beside the current one |

**Names** have up to 10 characters, then optionally a full stop and up to 4 more. Use letters, digits, `_` and `~`. Do
not use a hyphen: Maestro drops it and everything after it, so `LOWER-CASE` becomes `LOWER`.

**Wildcards.** `*` stands for any characters and `?` for one. On the right of `TO`, `*` stands for what it matched on the
left:

```
CMD> COPY /USER/MARVIN *.DRAW TO /USER/MARVIN *.SAVE
COPIED 1.DRAW TO 1.SAVE
COPIED 2.DRAW TO 2.SAVE
```

**Options** go in brackets at the end, with commas between them: `(DE,B)`. The first letters are enough, as long as they
are clear: `DE` is `DEEP`, `D` alone is `DIRECTORY`. Daisy's own scripts often leave out the closing bracket.

| Option | Meaning |
|---|---|
| `DE` (deep) | the directory and everything below it |
| `T` (terminal) | files only |
| `D` (directory) | directories only |
| `Q` (query) | ask about each file |
| `SORT` | in alphabetical order |

"Terminal file" is Daisy's word for an ordinary file, one at the end of a branch.

**Commands can be shortened** too: `SHOWC` for `SHOWCONTEXT`, `CHA` for `CHANGECONTEXT`.

**Sending output to a file.** Add `TO` and a name:

```
CMD> INV /FLOPPIES/DESENG05 (DE) TO LIST
```

If the file exists it is replaced **without a question**. Use `APPEND` instead of `TO` to add to the end of the file:

```
CMD> INV /FLOPPIES/DESENG06 (DE) APPEND LIST
```

On a floppy nothing is written, and no message says so.

## 5. Moving around and listing

```
CMD> CHA /USER/DLS_DEMO/MICRO      go to a directory
CMD> CHA -ALU                      down
CMD> CHA ..ROM                     across
CMD> CHA ..                        up
CMD> SHOWC                         where am I?
```

`INV` ("inventory") lists files. It needs a directory or a name, so use `INV -` for the directory you are in.

| Command | Lists |
|---|---|
| `INV -` | the current directory |
| `INV /USER` | another directory |
| `INV - (L)` | with size, date and protection |
| `INV /USER/DLS_DEMO (DE)` | with everything below |
| `INV /USER/XROM *.DRAW` | the matching names |
| `INV /USER SIF* (DE)` | finds matching names anywhere under `/USER` |

**Do not start a `(DE)` command at `/`.** It goes into all 52 floppies, and Maestro gives up with "STACK OVERFLOW". Start
at `/USER`, `/PROJECT` or `/SYSTEM`.

In the long list, `TYP` is `TER` for a file and `DIR` for a directory. `OWN`, `GRP` and `WRLD` show what the owner, the
owner's group and everyone else may do: `E` erase, `W` write, `R` read. `CAF` is the size of the blocks the file was
stored in on Daisy's disk.

## 6. Working with files

**Show a file:** `TYPE NAME`. Useful options: `(N)` numbers the lines, `(B 10,E 20)` shows lines 10 to 20, and `(H)` puts
the date and the name on top. `LAST NAME (200)` shows the last 200 characters. `DUMP NAME` shows the bytes in
hexadecimal. Use it for anything that is not text.

**Copy:**

| Command | Effect |
|---|---|
| `COPY A TO B` | a file, in the current directory |
| `COPY A TO /USER/MARVIN` | to another directory, under the same name |
| `COPY /USER/XROM 1.DRAW TO -` | a file from elsewhere to here |
| `COPY /USER/XROM TO /USER/MARVIN` | all files of a directory |
| `COPY /USER/DLS_DEMO TO /USER/MARVIN (DE)` | a whole tree: what is inside `DLS_DEMO`, not the directory `DLS_DEMO` itself |

The target directory must exist. If a file of that name is already there, `COPY` asks first:

```
OK TO  ERASE TERMINAL FILE /USER/DAISY/NOTES2 ?
```

Type `Y` or `N`; no Enter is needed. With `(B)`, for backup, it replaces files without asking. With `(TA)`, for target, it
keeps the files that are there, also without asking. After `N` or `(TA)` the report can say "NOT FOUND" when it means
"not copied".

**Type a short text straight into a file:** `TYPE TO NOTES`. Type the lines, then press **Ctrl+E** on a line of its own to
finish. `TYPE APPEND NOTES` adds to the file. To change a line that you have already entered, use TEC.

**Join:** `CONCAT A TO B` adds A to the end of B. If A does not exist, B is still created, empty.

**Rename:** `RENAME OLD TO NEW`. Wildcards work: `RENAME *.OLD TO *.BAK`. For a directory, go to the one above it and use
`RENAME OLD TO NEW (D)`.

**Compare:** `COMPARE A B` says `FILES IDENTICAL`, or shows the lines that differ. `#1` is a line of the first file and
`#2` of the second; `=1` and `=2` are the first lines that agree again.

**Delete:**

> `ERASE NAME` deletes a single file at once, without asking. There is no undo.

With a wildcard or a whole directory it asks one question first, for all the files together. `ERASE * (Q)` asks about each.
A directory must be empty before it can go:

```
ERASE /USER/MARVIN (DE)      empty it and everything below
CHA /USER
ERASE MARVIN (D)             remove the directory itself
```

Take care with a name and `(DE)` together: `ERASE /USER NOTES (DE)` deletes every file called `NOTES` below `/USER`.

**Pack a tree into one file:** `PACK /USER/PAL_DEMO TO PAL.PACK (DE)`. `UNPACK PAL.PACK TO /TEMP` restores it, with its full
path: the files arrive in `/TEMP/USER/PAL_DEMO`. Unpack to `/` to put them back where they came from.

**Exchange files with Windows.** Copy files into or out of the disk folder (section 3) with Windows Explorer. Use capitals
and names that follow the rules in section 4. Text files must have lines that end with CR alone, as Maestro's do; a
Windows text file has CR and LF.

## 7. TEC, the text editor

`TEC NAME` opens a text file, or starts a new one. Type to change the text. TEC begins in *replace* mode, where each letter
overwrites the one under the cursor; the **Insert** key switches to inserting and back. The line near the bottom shows
the mode, the line and the column.

Press **Esc** (or F1) to reach the command line, type a command and press Enter:

| Command | Effect |
|---|---|
| `SAVE` | save and go on |
| `EXIT` | save and leave; the previous version is kept as `.BAK` |
| `QUIT` | leave without saving; TEC asks first if there are changes |
| `JUMP 20` | go to line 20 |
| `SUB /OLD/NEW/` | replace text |
| `READ FILE` | insert another file |

| Key | Effect |
|---|---|
| arrows; with Shift | one place; to the edge |
| Page Up, Page Down | previous, next word |
| Home, then an arrow | jump a page that way |
| Tab, Shift+Tab | next, previous tab stop |
| Backspace, Delete | delete to the left; delete under the cursor |
| Enter | a new line when inserting, otherwise go to the next line |
| Ctrl+O | open a blank line |
| Ctrl+X, Ctrl+V | cut the line; paste what was cut |
| Ctrl+M, move, Ctrl+X | cut several lines |
| Ctrl+U | cancel |
| Ctrl+F, Ctrl+B | find again, forwards or backwards |
| Ctrl+W, Ctrl+L | word wrap on or off; redraw |

Unlike at `CMD>`, small letters stay small in TEC. The mouse does nothing here.

## 8. Running the design programs

Type a program's name, then what it should work on. Programs look for their files in the current directory, so go there
first.

| Command | Program | Details in the DED manual |
|---|---|---|
| `DED 1` | schematic editor, page 1 | sections 2 to 12 |
| `CED` | component editor | 13.1 |
| `DANCE 1` | checks the drawing and makes its netlist | 13.2 |
| `DRINK` | links the pages | 13.3 |
| `SPARC (SIF.MCF -ON O)` | compiles the simulator's part library | 13.4 |
| `SIFT - - SIF_CONFIG` | makes the simulator's netlist | 13.5 |
| `SOM - - SOM_MCF` | makes the simulator's start files | 13.6 |
| `DLS` | logic simulator | 13.7 |
| `FIG`, `FSMC`, `MINI` | state machines | 13.8 |
| `PALVLA (DEMO.ASM)` | PAL assembler | 13.9 |
| `DTA` | testability analyser | 13.10 |
| `DTV` | timing verifier, used like DLS | 13.13 |
| `DMLC X.DML TO X.OBJ`, `DMLI X.OBJ TO Y` | compile and run a DML program | 13.14 |
| `SED TEXT COMMANDS` | stream editor | 13.15 |
| `SING 1 CONTROL_FILE` | text from a drawing, such as a state machine | 13.16 |

DED, CED, DLS, DTV, DTA and TEC use the graphics screen. The window switches to it when they start and back to the terminal when
they end. **Ctrl+G** looks at the other one meanwhile, and **F11** is full screen.

### Example: simulate Daisy's demonstration processor

`/USER/DLS_DEMO/MICRO` holds a small 8-bit processor. These are the commands of Daisy's own script, `DLS.DEMO`. They take
the design from drawing to waveforms:

```
CHA /USER/DLS_DEMO/MICRO
COPY NESTED TO /PROJECT (B)
DANCE 1 (T,N)
DRINK
SPARC(SIF.MCF -ON O)
COPY SIF.LIB TO /PROJECT/LIB/SIFT_LIB (B)
SIFT - - SIF_CONFIG
SOM - - SOM_MCF
DLS
```

Do not leave out the two `COPY` lines. They give the programs the list of blocks and the part library; without them DLS
refuses to start. SIFT prints "Can't read file" many times and SOM gives one warning about the RAM. Both are normal here.

When the prompt is `DLS >`, type:

```
GET FMT.DLS
VI 0 100
RUN 10000
ST 0
W
```

![DLS](images/40_maestro_dls.png)

*The processor running the program in its ROM.*

The prompt is now `WAVE>`. Press **Ctrl+P** to go back to `DLS >`. (Enter does not leave it: it starts a time
measurement, and Ctrl+P leaves that too.) Then type `QUIT`, and `N` and Enter when asked whether to save.

### Running a file of commands: `%SUBMIT`

`%SUBMIT` is Maestro's batch file. Daisy's script does everything above, up to the waveforms:

```
CHA /USER/DLS_DEMO/MICRO
%SUBMIT DLS.DEMO
```

The script stops at `DLS >`, and the line at the bottom of the window says so. Now you can use the simulator yourself: type
`W` to see the waveforms, and Ctrl+P to go back. At `DLS >`, press **Ctrl+Z**. The script then goes on, and leaves DLS
for you. Do not type `QUIT`: the script does that, and its last lines would go to `CMD>` instead. Most of Daisy's
other demos work the same way. `TCAL.DEMO` stops twice, `TIN.DEMO` does not stop, and `PALVLA.DEMO` leaves the question
about saving to you: answer `N`.

Daisy's release letter lists the demos, with their directories: `TYPE /4_05_10.LET`.

To write your own, put the commands in a text file with TEC, one to a line, exactly as you would type them.

- **Values.** `%0` to `%9` in the file are replaced by what you give in brackets. If `SHOW` contains `TYPE %0 (%1)`, then
  `%SUBMIT SHOW (NOTES,N)` runs `TYPE NOTES (N)`. A value that you do not give becomes nothing.
- **A file elsewhere:** `%SUBMIT /USER/MARVIN SHOW`. Its commands still work in the directory you are in.
- **Stopping it.** Ctrl+Break drops the rest of the file. An error in one command does not stop the ones after it.
- **Nesting.** A file can contain `%SUBMIT` lines itself, up to 16 files deep.

> **Leave Daisy's `PROF_FIX` alone.** It puts Daisy's standard settings in place of the ones on your disk. The disk is
> set up already, and drawings can then show the wrong symbols. `--reset` puts the settings back, but deletes your files.

You can also copy several lines from this manual or a text file and press Ctrl+V at `CMD>`. They are carried out one after
another.

## 9. Command reference

`DIR` is a directory, `F` a file (with its directory if it is elsewhere). Options in square brackets may be left out; type
them in round brackets.

| Command | What it does | Options |
|---|---|---|
| `CHANGECONTEXT DIR` (`CHA`) | go to a directory | |
| `COMPARE F1 F2` | show the differences between two text files | `SYNC n`: lines that must agree again, 1 to 255, normally 3 |
| `CONCAT F TO F2` | add files to the end of another | `DE`, `Q`, `SORT` |
| `COPY F TO F2` | copy files or directories | `B` replace, `TA` keep, `DE`, `D`, `T`, `Q`, `SORT` |
| `DUMP F` | show a file in hexadecimal | `(start,length)`, both hexadecimal |
| `ERASE F` | delete files or empty directories | `DE`, `D`, `T`, `Q` |
| `HELP` | Daisy's help | see below |
| `INV DIR` or `INV F` | list files | `L` long, `DE`, `D`, `T`, `SORT` |
| `LAST F` | show the end of a file | `(n)`: how many characters |
| `LOGOFF` | end the session and ask for a user | |
| `MKDIR DIR NAME` | make a directory | |
| `MKFILE F` | make an empty file | |
| `PACK F TO F2` | pack files or a tree into one file | `DE`, `D`, `T`, `Q` |
| `RENAME F TO NAME` | rename | `D` for a directory, `T`, `DE`, `Q` |
| `SETIME` | set Maestro's clock | asks for `DD-MM-YY HH:MM` |
| `SETMASK F` | set the protection | see below |
| `SHOWCONTEXT` (`SHOWC`) | show the current directory and user | |
| `TEC F` | edit a text file | [section 7](#7-tec-the-text-editor) |
| `%SUBMIT F` | run a file of commands | `(value,value,…)` for `%0` to `%9`; [section 8](#running-a-file-of-commands-submit) |
| `TYPE F` | show a text file | below; `TYPE (HELP)` prints Daisy's full list |
| `UNPACK F TO DIR` | restore a packed file | `D`, `T`, `Q` |

**`TYPE` options**

| Option | Effect |
|---|---|
| `N` | number the lines |
| `B n`, `E n`, `L n` | begin at line n; end at line n; show n lines |
| `H` | date and file name on top |
| `Q` | ask about each file |
| `C` | with a wildcard and `TO`: put all the files into one |

`TYPE TO F` takes the text from the keyboard; end it with Ctrl+E ([section 6](#6-working-with-files)).

Without `C`, `TYPE *.TXT TO ALL` leaves only the last file in `ALL`.

**`HELP`** explains DED; Daisy's disks have no other topics. Press Enter when it asks "Want to see more?", then type `DED`
at `HELP >`. Leave with `EXIT`. At `CMD>` it shows the text but not its menu, so you can't open the smaller topics here.
Inside DED, `HELP` has the menu as well ([DED manual, section 17.1](MANUAL.md#171-help)).

**`SETIME`** sets only Maestro's clock, not the PC's, and only until you close the window. The programs print the new
time, but files still get the PC's date. After a wrong date it asks again until it gets a valid one. It shows `CMD>` while
it waits, so it is easy to think it has finished.

**`SETMASK`** replaces a file's protection with what the options allow:

| Option | Who may do what |
|---|---|
| `OP` | the owner everything, others nothing |
| `GP` | the owner and the group everything, others nothing |
| `RF` | everyone may read, nobody may write or erase |
| `GR`, `WR` | the owner and the group may read; everyone may read |

The emulator stores and shows the protection but does not enforce it.

## 10. Keys

At `CMD>`:

| Key | Effect |
|---|---|
| Enter | carry out the command |
| Backspace | delete the last character. The arrows do not move within the line |
| Up | bring back an earlier command; press again for older ones |
| Ctrl+V | paste; several lines are carried out one after another |
| Ctrl+C | copy the selected text. With nothing selected, stop the running program |
| Ctrl+Break | stop the running program, and drop the rest of a `%SUBMIT` file |
| Ctrl+E | end the text typed into a file with `TYPE TO F`. At `CMD>` it logs you off |
| Page Up, Page Down, wheel | scroll back through the output |
| Ctrl+Z | go on with a `%SUBMIT` file that has stopped for you. Otherwise end of input: **at `CMD>` it logs you off** |
| Ctrl+G | switch between a program's screen and the terminal |
| F11 | full screen on and off |

Inside a program, the panel on the right shows its keys. On the Logician, Enter was labelled `EXECUTE`; Daisy's texts
write it as `{EXECUTE}`.

## 11. Messages, and what to do

"END OF COMMAND PROCESSING" only means that the command has finished. Read the lines above it to see whether it worked.

| Message | Meaning and remedy |
|---|---|
| `72 … COMMAND NOT RECOGNIZED` | no such command or program. Check the spelling. A letter missing at the start was taken as the answer to an earlier question |
| `2 … DIRECTORY COULD NOT BE OPENED` | `CHA` to a directory that does not exist |
| `78 … SYNTAX OF COMMAND STATEMENT IS INVALID` | `CHA` needs a directory: `CHA -ALU`, not `CHA ALU` |
| `LAST SEGMENT IN PATHNAME MUST NOT BE TERMINAL` (or `A WILDCARD`) | put a space, not `/`, before the file name |
| `LAST SEGMENT IN PATHNAME MUST NOT BE A NEW NAME` | the directory does not exist (make it with `MKDIR`), or a file was written with `/` before its name |
| `PROBLEMS IN PATHNAME OF FIRST (SECOND) ARGUMENT` | that directory does not exist |
| `BAD OR MISSING FILE NAME` | something is missing: `INV` alone instead of `INV -`, or `COPY A B` without `TO` |
| `56 … NAME LENGTH IS TOO LONG`, `10 … NAME EXTENSION IS INVALID` | at most 10 characters, a full stop and 4 more |
| `FILE(S) … NOT FOUND` | no such file, or you answered `N` |
| `24 IN SUBSYSTEM: 14` | `TYPE` could not find the file |
| `OPTION NOT FOUND` | the command does not have that option |
| `FILE ALREADY EXISTS` | `RENAME` does not replace files. Erase the old one first |
| `ERROR IN ERASING: UNDEFINED EXCEPTION` | the directory is not empty. Use `ERASE DIR (DE)` first |
| `TARGET FILE PROTECTED`, `SOURCE FILE PROTECTED` | you tried to write to a floppy. `COPY` blames the source file |
| `STACK OVERFLOW` | a `(DE)` command started at `/`. Start lower down |
| `0 SUBMIT ERROR: process failed` | `%SUBMIT` could not read that file |
| `6 … COMMAND NAME IS INVALID` | `%SUBMIT` needs a file name |
| `12 IN SUBSYSTEM: 44` | more than 16 `%SUBMIT` files inside each other; perhaps one that runs itself |
| `44 … COMMAND COMPLETED UNSUCCESSFULLY` | the program stopped. The line above says why |
| `*** NAME stopped: …` | the program asked for something the emulator lacks; see the next section |
| `81 SIFT: Unable to open SIF MCF file`, `16 SOM: Unable to open MCF file` | you are in the wrong directory. Check with `SHOWC` |
| `The Time varying(T0.SOM) Som file is zero length` | an earlier step failed. Go through SIFT's and SOM's messages |

## 12. What does not work

**Because of the emulator:**

- **`%SUBMIT` inside a graphics program** (DED, CED, DLS, DTA) is not recognised. Type it at `CMD>`.
- **`MOUNT`, `DIS`, `DRU`, `INITDISK`**, and the tape and network programs (`TAPEUTL`, `BSC_…`, `NCP`) need the real
  hardware.
- **`TABLET`** is refused, with or without `ON` and `OFF`. The mouse works without it.
- **Protection** is not enforced.
- **One program runs at a time.**

**Because of what is on Daisy's disks:**

- **`SCAN`** does nothing: in this release the command is empty. Use `INV`.
- **`MERGE`** finished without doing anything in every case tried. Use `COPY` or `CONCAT`.
- **`LIB_…` commands** are not recognized, because their program is missing.
- **`SETKEYS`** reports "NO SOFTKEY FILE".
- **TEC's `HELP`** has no text, and `HELP` has only the DED topics.

## 13. Maestro for DOS users

| DOS | Maestro |
|---|---|
| `CD` | `SHOWC` |
| `CD \USER\XROM` | `CHA /USER/XROM` |
| `CD ALU`, `CD ..` | `CHA -ALU`, `CHA ..` |
| `DIR` | `INV -` or `INV - (L)` |
| `DIR \USER\X* /S` | `INV /USER X* (DE)` |
| `TYPE F` | `TYPE F` |
| `COPY A B` | `COPY A TO B` |
| `COPY \USER\XROM\1.DRAW` | `COPY /USER/XROM 1.DRAW TO -` |
| `XCOPY A B /S` | `COPY /USER/A TO /USER/B (DE)` |
| `COPY A+B B` | `CONCAT A TO B` |
| `REN A B` | `RENAME A TO B` |
| `DEL F` | `ERASE F` |
| `MD NEW` | `MKDIR NEW` |
| `RD OLD` | `ERASE OLD (D)` |
| `FC A B` | `COMPARE A B` |
| `EDIT F` | `TEC F` |
| `DIR > LIST`, `DIR >> LIST` | `INV - TO LIST`, `INV - APPEND LIST` |
| `COPY CON F` … Ctrl+Z | `TYPE TO F` … Ctrl+E |
| `A:` | `CHA /FLOPPY` |
| `TIME`, `DATE` | `SETIME` |
| `JOB.BAT X Y`, with `%1` and `%2` | `%SUBMIT JOB (X,Y)`, with `%0` and `%1` |

## 14. Where this information comes from

- **The commands** were tried one by one on Maestro II V4.05 under the emulator. The replies shown are its own.
- **The meaning of some options** (`DEEP`, `TARGET`, `SYNC` and others) is described in the help files of Daisy's later
  system, DNIX 5.01 (floppy `UNK20`, `/HELP.INFO`). Its way of writing commands is different: `-DE` instead of `(DE)`, `/`
  before a file name, `>` for output. Do not copy its examples.
- **The installation command** is from Daisy's release letter, `/4_05_10.LET` on the disk. `TYPE /4_05_10.LET` shows it.
- **The stop in a `%SUBMIT` file** follows Daisy's own scripts and release letter. The part of Maestro's code that does it was
  not found.
- **How the emulator runs Maestro** is described in [OS_CALLS.md](../../OS_CALLS.md), under "The command shell".

The emulator can also run Maestro without a window, for example from a script:

```
python shell.py -c SYSTEM -c SYSTEM -c "CHA /USER/XROM" -c "INV - (L)"
```

Each `-c` is one typed line; the first two are the user name and the password. `-i` goes on from the keyboard afterwards,
`--png FILE` saves the running program's screen at the end, and `--disk` and `--reset` are as in section 1.
`python disk.py` only builds the disk and lists the floppies.
