# DNIX 5.01's system calls

Worked out in December 2026 from the DNIX 5.01 kernel (`MAESTRO2.SYS`, identical on all five of its floppy images), the 5.01
programs and Daisy's Processor Interface disk (`UNK12`). Offsets are hexadecimal.

## How a program calls DNIX

It calls a stub in one of its linked stub libraries:

```
B8 fn lib   MOV AX, library * 256 + function        (some shared libraries: B4 lib, B0 fn)
CD 1F       INT 1F
CA n 00     RETF n                                  n = the bytes of arguments
```

Maestro 4.05's stubs are the same but for the interrupt, `INT D0`. **The numbers are not the same:** the libraries were
re-sorted, so 4.05's 0/4 is `GIO_READ` and 5.01's is `GIO_CREATE_PIPE`. Many calls keep their names; `calls.tsv` gives
the 4.05 number beside the 5.01 one. The same name can still take other arguments: `GIO_READ` has 14 bytes of them in 4.05
and 12 in 5.01.

| Library | Name | Calls | Area |
|---|---|---|---|
| 0 | GIOL | 28 | input and output |
| 1 | SYSL | 53 | memory, messages, semaphores, time, catalogues |
| 2 | FILEL | 51 | files and directories |
| 3 | PRML | 40 | processes, signals, loading programs |
| 4 | (no name) | 7 | handled by the kernel module `IOS` |
| 5 | (no name) | 10 | named objects and memory (`MKD_NAMED_OBJECT_SERVICES`, `SY2DT`) |
| 6 | MISCL | 2 | file descriptions |
| 7 | (no name) | 1 | always refused |
| 8 | (no name) | 19 | mostly `PRMDUR` and `REM` |

**Names.** `UNK12/USER/TCAL/OBJ/TCAL.LNK` was linked with the same stub libraries and keeps their public symbols (OMF record
0x90). It names 172 of the 211. The rest are libraries 4, 5, 7 and 8, and 2/45 and 3/31, which go to the kernel's
`FIXED_ERROR_HDLR`.

**Check.** The argument size in the kernel's table equals the `RETF` of every stub in the 16 programs: 2,468 stubs,
no differences.

## The kernel's side

`FIX_STR` (segment 297 of the kernel) holds the table and the `INT 1F` handler (06b3). Each entry is 8 bytes:

| Offset | Meaning |
|---|---|
| 0 | the service's address (offset, segment) |
| 4 | bytes of arguments; the handler copies them to the kernel's own stack |
| 5 | object call: 0 = no, 1 = creates an object, 2 = uses or deletes one |
| 6 | the object's type (3 a memory segment, 5 an open file, 8 a mailbox, 9 a message, 10 a loaded program, 11 a semaphore ...) |
| 7 | where among the arguments the pointer to the object is |

- The table starts at 0. Each library's start is at 0698 and its highest function number at 06aa.
- For an unknown library or function the handler switches to library 9, function 0. The table stops at library 8, so this looks
  like a slip of Daisy's: the start it would read is really the function counts. The emulator should stop with an error.
- The result is in AX: 2 for done, as in Maestro. `FFF7` is the handler's own refusal.
- For object calls the kernel runs its `REM` module before or after the service: 27d8 before and 268b after a creation,
  2910 before a use. `REM` has not been read. My reading is that it keeps the list of what each process owns.

## Shared libraries

A 5.01 program does not contain Maestro's command, menu, database or symbol-table code, and there are no system calls
for them either. They are in shared libraries in `/SYSLIB`. The program has a small stand-in module for each (`SYMLOD_PROC`,
`MENU_PROC` ...), and every routine in it calls `PRM_COMMON_LIBRARY_ENTRY` (module `PRMCLE`) with a routine number and
a control block. `PRMCLE` then:

1. calls `PRM_LOAD_PROGRAM` (3/13) with the library's path, unless it is already loaded;
2. calls `PRM_GET_LOADED_PROG_PARAMS` (3/15) for its data segment;
3. checks that this segment begins with a fixed 40-byte mark, `\?\?\?/&$_DATA_SEGMENT__HEADER_$&\?/?/?/`;
4. jumps through the library's entry table, leaving the caller's arguments in place.

In `SYM.LIB` the entry table follows the mark in the data segment: a count at 2a (22) and that many far pointers from 2c.

So the Maestro services that Python has to supply for DED 4.05 (symbol tables, menus, the drawing database) are Daisy's own code
here, if the libraries run. **All the libraries that the 5.01 tools name are on the disks.**

Read since, and used by the emulator:

- A library's flag byte is at 28 of its data segment, the number of routines at 2a, the entry table at 2c.
- `PRM_LOAD_PROGRAM` returns a pointer to a handle of 24h bytes. `PRMCLE` takes two things from it: the library's slot number (word at
  17h) and the address of a cell that points to the entry table (dword at 20h).
- The first 80h bytes of the program's **stack segment** are one flag for each slot: 55 = not loaded, AA = loaded. The loader must
  fill them with 55.
- The kernel does not run a library's own start code.

## Starting a program

CS:IP, SS:SP and DS come from the file: the start-up register record (type 70h) of an object file, or the FASTLOAD header.
`PRM_GET_PARAMETER_OBJECT` gives a pointer to three words, the numbers of arguments (the program's name included), environment
strings and the arguments as they were typed, and then the strings themselves, each ended by a 0. "TO" in `MINI PLA_OUT TO PLA_MIN`
is an ordinary argument, which the program reads itself. The shell replaces `*` and `?` by the names that match before it starts a program, so
it adds the arguments a second time as they were typed. `INV`, `COPY` and others want those ("FAILED TO GET ARGUMENT 1 FROM SHELL").

The shell (`/BIN/sh` and `/SYSLIB/SHELL.LIB`) first tries the command's name as typed, then in `/BIN` and `/USR/BIN`. If `PRM_NEWPROC`
answers FEE4, the file is not a program, and the shell starts the program in its variable `SHELL` to read it as a script. `LOGIN` sets `SHELL` and `HOME`
from `/ETC/PASSWD`.

**DGROUP.** `sh` is an object file whose group `DGROUP` has several segments (CONST, MEMORY, DATA and STACK). The loader must put them one behind the
other in a single segment, or the library and the program do not see the same data. No other program here has such a group.

## Arguments read so far

Word 0 is the last argument pushed. "Out" is a pointer to where the result goes. Every call returns 2 in AX when done.

| Call | Arguments (word numbers) | Errors |
|---|---|---|
| `GIO_OPEN`, `GIO_CREATE` | 0-1 port out; 2 mode (1 read, 2 write, 3 both); 3-4 0 or a device record; 5 name length; 6-7 name | FEE5 mode, FEDD no name, FEEE no such file, FEF4 no such folder, FEDF bad name, FEE0 the name is in use, FEDC other |
| the same, without a name | opens a window. 3-4 is 0 or points to 11 bytes: the parent window at 2, the type at 4 (up to 3 for text and graphics), colour planes at 5, and at 7-A x0, y0, x1 and y1 in percent of the parent | |
| `GIO_CREATE_NEW` | 0-1 port out; 2 mode; 3 a byte; 4-5 type and protection; 6 name length; 7-8 name. An old file of that name is deleted, or, if the byte is FF, becomes the `.BAK` file (19 characters at most) | the same; FEEF the file is open, FEF5 it is a folder that is not empty |
| `GIO_DELETE` | 0 name length; 1-2 name | FEEE, FEF4, FEDF, FEEF, FEF5 |
| `GIO_RENAME` | 0 new length; 1-2 new name, without a path; 3 name length; 4-5 name | FEE0 |
| `GIO_COPY` | 0-1 count out; 2 bytes wanted; 3 port to; 4 port from | FEE4 the same port, FEDB, FEDA, FEF2 |
| `GIO_CREATE_PIPE` | 0-1 port to write to out; 2-3 port to read from out; 4-5 size | |
| `GIO_DUPLICATE` | 0-1 port out; 2 port | FED5 |
| `GIO_SET_CONTROL` | 0 length; 1-2 request; 3 port. A window knows 5010, 5011, 5020 and 5021, two switches | FEFC |
| `GIO_READ`, `GIO_WRITE` | 0-1 count out; 2 bytes wanted; 3-4 buffer; 5 port | FED5 port; FEF2 end of file, only when no byte was read |
| `GIO_READ_THROUGH_BYTE` | 0-1 count out; 2 room; 3-4 buffer; 5 the byte; 6 port. Reads up to and including the byte | FED5; FEDB not open for reading; FEF2 as above |
| `GIO_READ_THROUGH_MULTIPLE_BYTE` | the same, but 5-6 points to a count (word) and that many bytes, any of which ends the read; 7 port | the same |
| `GIO_CLOSE`, `GIO_TRUNCATE` | 0 port | FED5 |
| `GIO_EXPAND` | 0-1 size; 2 port | FED5 |
| `GIO_SET_POSITION` | 0-1 distance; 2 from (0 the start, 1 the end going back, 2 here, 3 here going back); 3 port | FED3 outside the file, FED4 bad word 2 |
| `GIO_GET_PORT_STATUS` | 0 room; 1-2 buffer; 3 port | FED5 |
| `GIO_GET_STATUS` | 0 room; 1-2 buffer; 3 name length; 4-5 name | FEEE, FEF4, FEDF |
| `GIO_ISSUE_SPECIAL_REQUEST` | 0-1 result out; 2 record length; 3-4 record; 5 request; 6 port. Request 130h sets a window's banner: column + 3 at 9, length at D, pointer at F | FED5 |
| `SYS_CREATE_SEGMENT` | 0 0; 1-2 size; 3-4 pointer out. The size is rounded up: (size - 1), bit 0 set, and 2 more if that is below FFFE, is the last address. So 0 gives 64 KB, and SIFT relies on it | |
| `SYS_GET_SEGMENT_SIZE` | 0-1 size out (a dword, the rounded size); 2-3 pointer | |
| `SYS_DELETE_SEGMENT_DWORD` | 0-1 pointer | |
| `SYS_SET_INTERRUPT_VECTOR` | 0-1 handler; 2 vector; 3-4 where the old one is kept | |
| `SYS_RESTORE_INTERRUPT_VECTOR` | 0-1 what was kept | |
| `SYS_READ_TIME` | 0-1 buffer; 2 format. 0: the text `DD-MMM-YYYY HH:MM`; 1: milliseconds since the start, three words, highest first; 2: seconds since 1970, a dword; 3: the same and a word of milliseconds | |
| `SYS_CHECK_EXCEPTION` | 0 subsystem; 1 what to do; 2 port; 3-4 values for the text; 5 not used; 6 code | returns 0 for no error, FF for one |
| `SYS_GET_ATTRIBUTE` | 0 room; 1-2 buffer; 3 attribute (4: the new-line character, 0D) | |
| `PRM_LOAD_PROGRAM` | 0-1 handle out; 2 path length; 3-4 path | |
| `PRM_UNLOAD_PROGRAM` | 0-1 handle | |
| `PRM_GET_LOADED_PROG_PARAMS` | 0-1 stack size out; 2-3 SS:SP out; 4-5 DS:0 out; 6-7 CS:IP out; 8-9 handle | |
| `PRM_GET_PARAMETER_OBJECT` | 0-1 pointer out | |
| `PRM_GET_USER_ID` | none. AX is the user's number, not 2. The emulator gives 0, the superuser, the only user in the `/ETC/PASSWD` that Daisy shipped; DED finds the user's home folder there | |
| `PRM_TERMINATE` | 0-1 0, or a pointer to a segment for the parent; 2 code | |
| `PRM_NEWPROC` | 0-1 process out; 2-3 ports: a count and as many numbers of the parent's, which become the new one's 0, 1, 2 ...; 4-5 parameter object; 6 path length; 7-8 path; 9 kind, 1 from the shell | FEED no such program, FEE4 not a program, FEF1 bad parameters, FEEE no room |
| `PRM_WAIT_CHILD` | 0-1 the pointer it handed over out; 2-3 code out; 4-5 process out; 6 1 to wait | FEFD no children |
| `PRM_SET_USER_ID`, `PRM_SET_GROUP_ID` | 0 number | FEF4 not allowed |
| `PRM_CHANGE_PRIORITY` | 0 priority, 14h to 78h | FEF6 |
| `PRM_SET_SIGNAL_HANDLER` | 0-1 handler; 2 signal, 1 to 16h | FEF9 no such signal; FEF8 a program may not set it (1, 6, 7 and 9) |
| `FILE_INITIATE` | 0-1 object out | FEDC |
| `FILE_TERMINATE` | 0-1 object | FECD while a transfer is going on |
| `FILE_NAME_STATUS` | 0-1 status out; 2-3 description; 4-5 object | FEDB, FED6, FED7 |
| `FILE_OPEN` | 0-1 file number out (a dword); 2 mode, only partly traced; 3-4 description; 5-6 object | FED5 or FED6, FED7 |
| `FILE_STATUS` | 0-1 status out; 2-3 file; 4-5 object | |
| `FILE_READ` | 0-1 end flag out (a byte, FF if the file ended first); 2-3 length in and out; 4-5 buffer; 6-7 position in and out; 8-9 file; 10-11 object | |
| `FILE_WRITE` | 0-1 length in and out; 2-3 buffer; 4-5 position in and out; 6-7 file; 8-9 object | |
| `FILE_CLOSE` | 0-1 file; 2-3 object | |
| `FILE_TRUNCATE`, `FILE_EXPAND` | 0-1 size; 2-3 file; 4-5 object | |
| `FILE_FILCR` | 0 protection; 1 a byte; 2 a word; 3-4 description; 5-6 object | FED4 it exists, FED6 no such folder, FED7 |
| `FILE_ERASE` | 0-1 description; 2-3 object | FEDB, FED6, FED7 |
| `FILE_APPEND` | as `FILE_WRITE`; it writes at the end of the file | |
| `FILE_FIND` | 0 FF; 1-2 how many wanted and found; 3-4 buffer; 5-6 description, whose last name is a pattern; 7-8 object. For each match 22 bytes: a word, the name's length (bit 7 for a folder) and 19 characters | FEDB |
| `FILE_RD_NAMES_FDB` | reads a folder: for each file its 78h-byte record and then the length and name | |
| `FILE_VOLUME` | 0-1 out, 4Ah bytes; 2 disk, 0 to 7; 3-4 object. The disk's name is at 11 (length) and 12; the words in its bit map at 43 | FEE8 not mounted |
| `FILE_BIT_MAP` | 0-1 out; 2 disk; 3-4 object. A bit for each 512 bytes, 1 = free | |
| `SYS_ADD_PROCESS_CATALOG_ITEM` | 0 type; 1-2 the value's address; 3-4 name | FEFD it exists; FFFF bad name or type |
| `SYS_FIND_PROCESS_CATALOG_ITEM` | 0-1 not used; 2 type; 3-4 value out; 5-6 name | FEFC no such item; FFF8 another type; FFFF bad name |
| `SYS_DELETE_PROCESS_CATALOG_ITEM` | 0-1 name | FEFC, FFFF |
| `PRM_GET_CURRENT_DIR` | 0-1 description out; 2-3 the folder's number out | |
| `PRM_PUT_CURRENT_DIR` | 0-1 description, which must start from the top | FEFB it does not; FEED the folder cannot be opened |
| `SYS_PAUSE` | 0 how long; 1 the unit, 0 to 5. The emulator does not wait | |
| `SYS_GET_CONFIG` | 0 size, at most 300h; 1-2 buffer | FFFF size |
| `UTL_BUILD_FULL_FILE_DSC` | 0-1 description out; 2 name length (a byte); 3-4 name | FEC8 a name over 19 characters; FED1 a character not allowed; FEF2 `..` above the top; FEF4 more than 20 names |
| `UTL_BUILD_FILE_DSC` | the same | the same |

The status record is at most 42h bytes. Read so far (`GIO1` 08d8): the type at 0 (0 file, 1 folder, 4 and 8 devices, 5 window), the mode it was
opened with at 2, the file's number at 6 (a dword; 0 if the file was asked for by name), the protection at A, the size at 16h and three times at 1Eh. Ports 0, 1 and 2 are input, output and messages; 8 and 9 are the window that the program was started
in, whose banner shows the program's version. The emulator opens 0, 1 and 2 for both reading and writing: DED reads its keys from port 0
or 1.

**Port numbers.** A new port gets the lowest free number (`REM` 1c0f). The shell hands ten ports, 0 to 9, to every program, and after a command closes
only those above 9 (`SHELL.LIB` 24d4, 2608, 26cd). So all ten must be open when the shell starts; what 3 to 7 are for is not known, and the emulator makes them
the window too.

**The file system's record of a file** (FDB, 78h bytes), as far as `INV` shows it: 8 the owner, A the group, C the state, E the protection, 10 the date of the last
change (bytes day and month, word year, bytes hour and minute), 18 the size, and at 54, 58 and 5C three times in seconds since 1970.

**Error numbers of the FILE calls** are FF00 less the place of the text in `/SYSERR50/FILEERR.TXT`: FED5 is text 43, "undefined file".

A **file description** is a path taken apart, in a new memory segment: a byte, the number of names; a dword, the folder it starts
from (0 = the top); and for each name 20 bytes, its length and 19 characters filled with 0. The path ends at the first carriage
return; `.`, `..` and doubled slashes are worked out. `UTL_BUILD_FULL_FILE_DSC` always starts from the top.
`UTL_BUILD_FILE_DSC` starts from the current folder, with that folder's number, if the file is inside it. A name may have letters,
digits and `# $ & * . : ? _ ~`; a hyphen is not allowed.

A FILE object (`FILE_INITIATE`) is 312h bytes. It holds far pointers to records inside itself: at 0 to 21h, at 4 to 55h (the
transfer's state is 18h into that record), at 8 to 2AAh, at 18h to A4h and at 1Ch to 287h. At 0C, 10 and 14 are pointers to
three kernel mailboxes; the emulator leaves them 0.

The FILE calls take their arguments in the order of the 4.05 calls of the same names. What they
give for a missing name depends on the call (`DMGR_SYSTEM_CODE` 03a5 and its callers). `FILE_NAME_STATUS` and `FILE_ERASE` give FEDB
when the file itself is not there and FED6 when a folder on its path is not. `FILE_OPEN` gives FED5 if its mode is 0 or 1 and FED6 if it
is higher, whichever name is missing. `DBX.LIB`, which DRINK and FIG use, creates a file only after FEDB or FED6. The GIO calls turn
FEDB and FED5 into FEEE, and FED6 into FEF4 (`GIO1` 12ac). A file's status is 10h bytes; its layout (bit 15 at 2 for a folder, the size at 0C) is 4.05's, not yet checked in 5.01's kernel. A
file number whose second byte is not 0 is for a file on the network; without a network every call with one gives FEAD. DED and CED
close their key file with such a number if they could not open it, and take no notice of the error.

**Error messages.** The texts for 5.01 are on the release disks, in `/SYSERR50`. `SYSERR.ELT` gives each subsystem a number and a name
(`SYS_DED_ERR_FILE` is 16), and `DEDERR.TXT` has DED's messages, one between each pair of quotes. The first is a heading. A code
below FF00 is minus the message's place in the file, less 255: FD4B is the 438th. Codes FF01 to FFFF are the system's own,
whoever reports them, and are numbered from 1. `SYS_CHECK_EXCEPTION` prints the text and then `[0,code,SUBSYSTEM]`:

    ded: failed to open output port                                             437[0,-693,DED]

Its word 1 says what to do: 2 and 4 keep the error in a list, 8 prints the newest, 10h the newest of the list before, 4 ends the list,
and 1 prints on the kernel's own console (not done here). Programs use 0E. Values can be put in the text at `%D`, `%I` and `%S`.

A process's **catalogue** keeps values under names of 1 to 31 characters, so that a program and its libraries can find each other's
data. The types are 0D a byte, 0E a word, 10 a dword and 11 a pointer.

A folder's number does not change while a program runs, even after the program has moved to another folder: FIG relies on it. The
top folder's is 0. That `PRM_PUT_CURRENT_DIR` refuses a plain file is assumed, not traced.

The **configuration block** is 300h bytes, or 160h if its word at 32h is 0. The boot program is thought to fill it in; no copy is on
the disks, so the emulator gives the short block with everything 0 but byte 0F. Fields seen in use:

| At | Use |
|---|---|
| 04 | a byte; the kernel treats 0F as a special case, meaning not known |
| 05 | bit 0 is tested by `UTTIME.LIB` before it sets a clock |
| 0F | 1 for a colour display (DED and the kernel) |
| 29 | a byte; with 2 the date and time are read from a clock chip at ports 70h and 71h |
| 32 | a word; 0 for the short block |
| 144, 148, 14C | where the display card's two pages of cells and its font window are in memory |

The signals are kept but never sent: programs run one after the other here, so no other can send one, and Ctrl+C does nothing.

## The screen

A program draws with `GIO_ISSUE_SPECIAL_REQUEST` to a window's port, through `WIO.LIB` and `WIOCGF.LIB`. The kernel's screen manager,
`SCR_MGR` (069f), does the request, and the display driver is the shared library `CVC.LIB`. `emu/screen.py` runs both as they are. What it had
to find out or supply:

- **The card** is the one that Maestro drives: a word for each cell, 256 cells in a row, rows 0-127 in one page and 128-255 in the other.
  Port 21h chooses what the font window shows: font plane 0, 1 or 2, the colour map (3) or nothing (4). The boot program tells the kernel
  where the card is; here the places are free to choose.
- **Colours.** DNIX's 32 colours are entries 20h to 3Fh of the colour map, stored inverted. `/ETC/RC` runs `SETCOLOR` with 0 BLACK,
  1 WHITE, 8 RED and 9 BLACK. Running that program here wrote 00, FF, 07 and 00 to entries 20, 21, 28 and 29, which shows both
  where the map starts and that red is the low three bits. A cell's two colour bits (2000h and 8000h) choose one of four groups of eight;
  the number in DED's `DED_COLOR` file is that group (`DEPCOL` 0220).
- **Drawing routines of the program's own.** A program can register routines with request 1A7h. Requests from 1C2h up are then sent as a
  message to a task of the kernel, `SCR_KLG`, which calls the routine. DED draws its sheet that way.
- **Every stack needs the library flags.** The kernel fills the first 80h bytes of each new stack with 55, its tasks' too (`PRMNEW` 0598 and
  `PRMLDR` 037b). DED's drawing routine calls `UTARIT`'s library while on that task's stack; without the 55s the call fails without
  a word and DED copies 64 KB over other data, because its count is wrong.
- **Keys.** Each window has a queue of 22-byte events. Request 264h takes the next one (`SCR_KBD` 0f41); if there is none, it waits on the
  window's semaphore (0fe6), and there the emulator sends the keyboard's next records. Word 0 of an event is the window, word 1 the kind (1 is a
  key), word 2 the key's code; the cursor's place follows.
- **The keyboard driver** gives what it reads to `SCR_MGR` with request 260h: how many records, and a pointer to them. A record is 6 bytes.
  A key is 0 and its code. A movement of the puck is 1 (a place on the tablet) or 2 (a distance), FF, and x and y, a word each
  (`SCR_KBD` 0a7e). The tablet's 2784 by 1615 units stand for the screen's 1000 by 797 pixels. The puck's buttons are keys:
  C1, C4, CD, D1, CB, DB, C5 and E5 (`KEYBOARD_MESSENGER` 0104).
- **Keys that the kernel keeps for itself** are in a table of `SCR_XLAT`. One of them, 8E, is a switch (`SCR_KBD` 0cd9). On, the eight arrows
  move the cursor one cell each; off, as DNIX starts, they go to the program, and `XLAT.LIB` takes them for dead keys.
- **A call within a call.** The kernel handles a key while a program's request is waiting, so the second call's stack must begin below the first's.

## The FASTLOAD_1X format

`fastload.py` has the layout, read from the kernel's loader (`SY2LD4` 0002). It is simpler than the object format: a header, a
table of segments, the segments, 9-byte relocations, the segments' names and a version text. Of the 163 such files on the
`UNK` images, 158 load with every check passed. The other five have unreadable sectors: `LOGIN`, `MOUNT` and `XLAT.LIB` on
`UNK06` have good copies on other disks, but `LIB_COMP` and `LIB_CREATE` (`UNK09`) have not.

## What each program needs

"With libraries" counts every library that might be loaded, directly or through another, so it is an upper limit.

| Program | Calls it makes | With libraries | Libraries |
|---|---|---|---|
| DED | 48 | 60 | 15 |
| CED | 48 | 60 | 15 |
| CMAKER | 23 | 35 | 4 |
| SMT | 23 | 35 | 4 |
| DANCE | 39 | 53 | 14 |
| DRINK | 37 | 51 | 9 |
| SING | 41 | 53 | 9 |
| SPARC | 36 | 47 | 5 |
| SIFT | 37 | 51 | 7 |
| SOM | 25 | 37 | 5 |
| FIG | 38 | 52 | 9 |
| FSMC | 23 | 35 | 4 |
| MINI | 23 | 35 | 4 |
| PALVLA | 23 | 35 | 4 |
| VTR | 34 | 47 | 13 |
| BACKUP | 25 | 40 | 6 |

## Order of work

1. **Done (December 2026): MINI** (the logic minimiser; FSMC, PALVLA, CMAKER and SMT make the same 23 calls). It reads one text file and writes another, and
   the 4.05 version's input and output are known (manual of the Maestro emulator, 13.8), so its result can be compared.
2. **Done (December 2026): DANCE, DRINK, SPARC, SIFT, SOM**, which add the drawing database (`DBX.LIB`) and more file calls.
3. **DED**, which adds the menu, window and screen libraries. **Done (December 2026)**: it draws, and takes keys and the puck. Most of its commands are untried.
4. **The DNIX shell** and its commands. **Done (December 2026)**, but for the commands listed in `README.md`: those for disk drives, the kernel's own
   tables, the network and batch jobs.

The calls for MINI and its four libraries:

| Call | Name | Argument bytes | Kernel handler | Made by |
|---|---|---|---|---|
| 0/0 | `GIO_CLOSE` | 2 | `GIO2` 0409 | MINI |
| 0/2 | `GIO_CREATE` | 16 | `GIO1` 0002 | MINI |
| 0/5 | `GIO_CREATE_TEMP` | 18 | `GIO1` 02e3 | a library only |
| 0/6 | `GIO_DELETE` | 6 | `GIO1` 0528 | MINI |
| 0/8 | `GIO_EXPAND` | 6 | `GIO4` 039a | MINI |
| 0/9 | `GIO_GET_PORT_STATUS` | 8 | `GIO1` 0a0c | MINI |
| 0/11 | `GIO_GET_STATUS` | 12 | `GIO1` 0792 | MINI |
| 0/12 | `GIO_ISSUE_SPECIAL_REQUEST` | 14 | `GIO4` 057a | a library only |
| 0/13 | `GIO_OPEN` | 16 | `GIO2` 0002 | MINI |
| 0/14 | `GIO_READ` | 12 | `GIO3` 04da | MINI |
| 0/16 | `GIO_READ_THROUGH_BYTE` | 14 | `GIO3` 0aa6 | a library only |
| 0/21 | `GIO_SET_POSITION` | 8 | `GIO3` 0114 | MINI |
| 0/22 | `GIO_TRUNCATE` | 2 | `GIO4` 047a | MINI |
| 0/23 | `GIO_WRITE` | 12 | `GIO3` 1243 | MINI |
| 0/25 | `GIO_READ_THROUGH_MULTIPLE_BYTE` | 16 | `GIO3` 0813 | a library only |
| 1/0 | `SYS_DISABLE_8087` | 0 | `SYS_8087` 0002 | MINI |
| 1/1 | `SYS_ENABLE_8087` | 0 | `SYS_8087` 0049 | MINI |
| 1/4 | `SYS_GET_CONFIG` | 6 | `SY2CNF` 0002 | a library only |
| 1/15 | `SYS_CHECK_EXCEPTION` | 14 | `SYSEXP` 0002 | a library only |
| 1/19 | `SYS_RESTORE_INTERRUPT_VECTOR` | 4 | `SYS_RESOURCE_MANAGER` 043c | MINI |
| 1/20 | `SYS_SET_INTERRUPT_VECTOR` | 10 | `SYS_RESOURCE_MANAGER` 01c3 | MINI |
| 1/22 | `SYS_DELETE_MAILBOX` | 4 | `SYS_RESOURCE_MANAGER` 035c | a library only |
| 1/34 | `SYS_CREATE_SEGMENT` | 10 | `SY2_SEGMENT_MANAGER` 0181 | MINI |
| 1/35 | `SYS_DELETE_SEGMENT_DWORD` | 4 | `SY2_SEGMENT_MANAGER` 093c | MINI |
| 1/41 | `SYS_READ_TIME` | 6 | `SYS_CLOCK_MANIPULATION` 031c | a library only |
| 1/42 | `SYS_SET_TIME` | 6 | `SYS_CLOCK_MANIPULATION` 0368 | a library only |
| 1/45 | `SYS_GET_TIME_PARAMETERS` | 6 | `SYS_CLOCK_MANIPULATION` 0401 | a library only |
| 1/46 | `SYS_GET_ATTRIBUTE` | 8 | `SYS_ATTRIBUTE` 0002 | a library only |
| 3/1 | `PRM_TERMINATE` | 6 | `PRMTRM` 0002 | MINI |
| 3/8 | `PRM_GET_CURRENT_DIR` | 8 | `PRMDIR` 02bf | MINI |
| 3/11 | `PRM_GET_PARAMETER_OBJECT` | 4 | `PRMINF` 01a4 | MINI |
| 3/13 | `PRM_LOAD_PROGRAM` | 10 | `PRMLDR` 0002 | MINI |
| 3/14 | `PRM_UNLOAD_PROGRAM` | 4 | `PRMLDR` 054e | MINI |
| 3/15 | `PRM_GET_LOADED_PROG_PARAMS` | 20 | `PRMLDR` 0e67 | MINI |
| 6/0 | `UTL_BUILD_FULL_FILE_DSC` | 10 | `UTL_FILE_UTILITIES` 0002 | a library only |

## Not known yet

- What the arguments of most calls mean. The sizes are certain; the meanings have to be read from each handler.
- Most of the status record, and what ports 3 to 7 are for.
- How several programs at once would be shared out: nothing here runs at the same time as something else.
