# DED's operating-system calls (INT 0xD0)

Worked out in November 2026 from DED's code (the 4.05.10 release, which ran on Daisy's **Maestro** operating
system; see `../Disk_Images/README.md`). Maestro's own documentation is not in
the archive. The tables were first worked out as described under "Method". They were then checked against Daisy's
own names for the calls and against Maestro's code, both found on the release disks (see "Daisy's own names" and
"SCRL").

## How DED calls the OS

DED never calls the OS directly. It links 12 small stub libraries, whose entries are all the same 9 bytes:

```
B4 ah   MOV AH, library
B0 al   MOV AL, function
CD D0   INT 0xD0
CA n 00 RETF n          n = the bytes of arguments the caller pushed
```

So each call is identified by (AH, AL), and `n` gives its argument size. The stub's name in Ghidra
(`SYSL_0087`…) is the library and the entry's offset (9 × AL).

| AH | Library | Entries | Used by DED | Area |
|---|---|---|---|---|
| 0 | GIOL | 18 | 11 | general I/O ports (screen text, keyboard, plotter) |
| 1 | SYSL | 59 | 11 | memory, messages to the display processor, errors |
| 2 | SYML | 23 | 9 | symbol tables: commands, profile names, configuration, parameter names |
| 3 | EXECL | 11 | 3 | execution control (soft abort) |
| 4 | CMDL | 47 | 14 | command line and pathnames |
| 5 | FILEL | 46 | 20 | files and directories |
| 6 | PROL | 3 | 3 | the PROFILE file |
| 7 | DBXL | 21 | 12 | the drawing database (pages, directories) |
| 8 | TMPFIL | 3 | 1 | temporary files |
| 9 | MENUL | 9 | 8 | menus and command macros |
| 10 | SCRL | 15 | 12 | screen |
| 11 | MTOSL | 4 | 1 | time |

In all, DED uses 105 of the 259 entries. Oddity: CMDL entry 37 (offset 0x14d) reads `CD C0`, `INT 0xC0`, not
`INT 0xD0`, a slip in the stub library. DED does not call it.

## Method

1. **Arguments** from each stub's `RETF n`; **callers** from the decompiled modules (`out/*.c`).
2. **DED's own error messages.** `ERR_016`, the error file of DED/CED (on the 4.10 update floppy,
   `…UNK05__FL6/SYSERR/ERR_016`), holds 374 numbered 80-character messages. **DED's internal status code for message
   N is −(0x100 + N)**: `0xFE87` (−0x179) is message 121, "Cannot allocate memory". So the code DED returns, or
   reports through its error handler `DEHK07`, right after an OS call fails names the call's purpose. For every
   call site, the codes used in the following lines were collected and looked up. Some codes found this way belong
   to nearby unrelated tests; only consistent ones are used below.
3. **How the results are used** (the code around the call).

Confidence: **sure** = argument use and messages agree; **likely** = one strong indication; **?** = role unclear.

## Daisy's own names (November 2026)

These were found after the tables below were first written, and they replace their guesses where the two differ.
Two other Daisy programs on the same release disks were linked with **named** copies of the same stub libraries:
`TIN` (`…DESENG06/USER/TIN/OBJ/TINUTL.SUB`) and `TCAL` (`…DESENG07/USER/TCAL/OBJ/TCAL.SUB`). Both keep their public-symbol
records (OMF `0x90`), with one segment per library. Each public whose code is `B4 ah B0 al CD D0` gives Daisy's name
for that (AH, AL). Both programs give the same 231 names, which cover every entry of AH 0–7. They have no names for
TMPFIL, MENUL, SCRL or MTOSL.

The handler for each call is found in Maestro itself (`MAESTRO2.SYS`; see "SCRL" below). INT 0xD0 dispatches
through one table of far pointers in Maestro's `FIX_STR` segment, starting at 0. A second table at `FIX_STR`
0x418 gives each library's start in it, indexed by AH:

| AH | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Library | GIOL | SYSL | SYML | EXECL | CMDL | FILEL | PROL | DBXL | TMPFIL | MENUL | SCRL | MTOSL |
| Start in the table | 0 | 0x48 | 0x134 | 0x190 | 0x1bc | 0x278 | 0x330 | 0x33c | 0x390 | 0x39c | 0x3c0 | 0x3fc |

The starts agree with the stub libraries' entry counts, so entry AL of library AH is the far pointer at
start + 4 × AL. The calls DED makes:

| Stub | Daisy's name | Maestro handler |
|---|---|---|
| `GIOL_0000` / `0012` / `001b` | `GIO_OPEN_DIRECT` / `GIO_WRITE_DIRECT` / `GIO_CLOSE_DIRECT` | `GIO_DIRECT` 0002 / 026d / 033a |
| `GIOL_0024` / `002d` | `GIO_READ` / `GIO_WRITE` | `GIO_READ_WRITE` 028a / 05b0 |
| `GIOL_0051` | `GIO_READ_TRANSLATE` | `GIO_TRANSLATE` 0b65 |
| `GIOL_0063` / `006c` | `GIO_OPEN` / `GIO_CLOSE` | `GIO_OPEN_CLOSE` 044a / 0831 |
| `GIOL_007e` / `0087` / `0090` | `GIO_TRANSLATE_SET_MACRO` / `GIO_TRANSLATE_SET_XLAT` / `GIO_TRANSLATE_GET_XLAT` | `GIO_TRANSLATE` 0d85 / 0de8 / 0e32 |
| `SYSL_0000` | `SYS_BELL` | `SYSTEM_BELL` 0002 |
| `SYSL_0009` / `0012` | `SYS_CREATE_MESSAGE` / `SYS_SEND_RECEIVE_MESSAGE` | `SYS_MESSAGE_SERVICE` 0002 / 0116 |
| `SYSL_005a` / `007e` | `SYS_CREATE_MAILBOX` / `SYS_DELETE_MAILBOX` | `SYS_RESOURCE_MANAGER` 0370 / 057c |
| `SYSL_0087` / `0090` | `SYS_CREATE_SEGMENT` / `SYS_DELETE_SEGMENT` (allocate / free memory) | `SY2_SEGMENT_MANAGER` 02d7 / 0c67 |
| `SYSL_00ab` / `00b4` | `SYS_RECEIVE_CONTROL` / `SYS_SEND_CONTROL` (take / release a region: a lock) | `SYS_CONTROL_SERVICES` 0002 / 004d |
| `SYSL_0120` | `SYS_GET_PARAMETER_OBJECT_PTR` | `SYS_TASK_HANDLER` 06a8 |
| `SYSL_0132` | `SYS_CHECK_EXCEPTION` | `SYS_EXCEPTION_HDLR` 003d |
| `SYSL_013b` | `SYS_GET_CONFIG` | `SY2CNF` 0002 |
| `SYSL_0156` | `SYS_FIND_GLOBAL_CATALOG_ITEM` | `SYCTLG` 00b3 |
| `SYML_0000` / `0009` / `0012` | `SYM_PATH_TO_PORT_NAME` / `SYM_LOAD_SYMBOL_TABLE` / `SYM_TERMINATE` | `SYMLOD` 0194 / 0b05 / 0285 |
| `SYML_0024` / `0036` | `SYM_SET_IDENT_CHAR` / `SYM_VERIFY_FILE_NAME` | `SYMLOD` 0032 / 010c |
| `SYML_007e` / `0087` / `0090` / `0099` | `SYM_FIND_NEXT_ENTRY` / `SYM_NAME_COMPARE` / `SYM_FIND_SHORTEST_ENTRY` / `SYM_FIND_ENTRY` | `SYMTAB` 01ea / 0002 / 034c / 04b4 |
| `EXECL_001b` / `0024` / `002d` | `EXEC_TERMINATE_JOB` / `EXEC_BREAK_TEST` / `EXEC_BREAK_CLEAR` | `EXINFC` 0329 / 0708 / 0727 |
| `CMDL_0000` / `0012` | `CMD_GET_JOB_CONTEXT_PTR` / `CMD_GET_PORT_PTR` | `CMD_ACCESS` 0002 / 0110 |
| `CMDL_006c` / `007e` / `0087` | `CMD_BUILD_FILE_DSC` / `CMD_BUILD_PORT_DSC` / `CMD_GET_USER_NAME_PTR` | `CMD_ACCESS` 0664 / 0779 / 08b7 |
| `CMDL_00b4` / `00bd` / `00c6` | `CMD_GET_PORT` / `CMD_GET_PATH_NAME` / `CMD_CHECK_PORT_TYPE` | `CMD_MESSAGE_INTERFACE` 0002 / 0092 / 00c8 |
| `CMDL_00e1` / `00f3` / `0105` | `CMD_OPEN_STANDARD_PORT` / `CMD_CLOSE_STANDARD_PORT` / `CMD_GET_CONTEXT_PTR` | `CMD_MESSAGE_INTERFACE` 0171 / 02bc / 0367 |
| `CMDL_0129` / `015f` / `0168` | `CMD_COPY_NAMES` / `CMD_GET_TEMP_NAME` / `CMD_CREATE_PATH_NAME` | `CMD_UTILITY` 0091 / 0ad4 / 0b9e |
| `FILEL_0000` / `0009` / `0012` | `FILE_INITIATE` / `FILE_TERMINATE` / `FILE_SYNC` | `FILE_SYSTEM_INTERFACE1` 00eb / 0431 / 0659 |
| `FILEL_002d` / `003f` / `0048` / `0051` | `FILE_CLOSE` / `FILE_READ` / `FILE_WRITE` / `FILE_APPEND` | `FILE_INTERFACE2` 00f9 / 0221 / 03a3 / 04fa |
| `FILEL_005a` / `0063` / `0075` | `FILE_TRUNCATE` / `FILE_EXPAND` / `FILE_STATUS` | `FILE_INTERFACE2` 063e / 06f4 / 09f8 |
| `FILEL_00ab` / `00b4` / `00bd` | `FILE_FILCR` (create a file) / `FILE_DIRCR` (create a directory) / `FILE_OPEN` | `FILE_INTERFACES3` 00ce / 0184 / 0222 |
| `FILEL_00d8` / `00ea` / `00f3` | `FILE_ERASE` / `FILE_RENAME` / `FILE_NAME_STATUS` | `FILE_INTERFACES3` 03e6 / 0590 / 06c6 |
| `FILEL_015f` / `0168` / `0171` / `017a` | `FILE_START_READ` / `FILE_POLL_READ` / `FILE_START_WRITE` / `FILE_POLL_WRITE` (overlapped I/O) | `FILE_INTERFACE4` 00b9 / 01a4 / 029a / 0386 |
| `PROL_0000` / `0009` / `0012` | `PRO_INITIATE` / `PRO_FETCH_SP` / `PRO_TERMINATE` | `PRO` 015e / 03bc / 0002 |
| `DBXL_0009` | `DBX_GET_PATH_NAME` | `DBXUTL` 00f9 |
| `DBXL_0024` / `002d` | `DBX_INITIATE` / `DBX_TERMINATE` | `DBXMAI` 0002 / 0188 |
| `DBXL_0036` / `00b4` | `DBX_CONTEXT_FILE_NAME` / `DBX_CONTEXT_STRING_NAME` | `DBXMAI` 0e0d / 1769 |
| `DBXL_003f` / `00ab` | `DBX_OPEN_RELATIVE` / `DBX_OPEN_UPDATE` | `DBXMAI` 1106 / 168f |
| `DBXL_006c` / `00a2` | `DBX_CHG_ABSOLUTE` / `DBX_CHG_RELATIVE` | `DBXMAI` 025d / 0d3d |
| `DBXL_0075` / `007e` / `0087` | `DBX_PUSH_CONTEXT` / `DBX_POP_CONTEXT` / `DBX_CLEAR_STACK` | `DBXMAI` 04f6 / 05a8 / 0687 |
| `TMPFIL_0000` | (no name; make a temporary name) | `TMPFIL` 00c9 |
| `MENUL_*` | (no names; see "MENUL" below) | `MENU` → `MUINIT` / `MUACT` |
| `SCRL_*` | (no names; see "SCRL" below) | `DRAW_AREA`, `FILL_AREA`, `SCR_*` |
| `MTOSL_001b` | (no name; date and time) | `TAB` 0228 |

**Where the names change the readings below:**
- **`DBXL_0009` gets a pathname** (`DBX_GET_PATH_NAME`); it does not update a page. Every caller passes the name it
  returns to `FILE_NAME_STATUS` or `FILE_ERASE`.
- **`DBXL_0036`/`00b4` name the current database context** (as a file name or a string), rather than checking a
  name.
- **`DBXL_006c`/`00a2` change the context absolutely or relatively.**
- **`SYSL_0120`** is `SYS_GET_PARAMETER_OBJECT_PTR`, and **`SYSL_0132`** is `SYS_CHECK_EXCEPTION`: Maestro's error
  reporter, which `DEHK07` uses to print `ERR_016` messages.
- **`SYML_007e`** is `SYM_FIND_NEXT_ENTRY`: DED steps through the matches to detect an ambiguous abbreviation.
  **`SYML_0090`** is `SYM_FIND_SHORTEST_ENTRY`.
- **`CMDL_0105`** is `CMD_GET_CONTEXT_PTR`, which DED uses before building a pathname. The directory context it
  returns (job context + 0x3c) is laid out as Maestro's `CMD_UTILITY` reads it (`CMD_CONTEXT_FILE_NAME` 0183,
  `CMD_GET_CONTEXT_PATH_NAME` 00b8): +2 the current file name (length byte, then up to 19 bytes), +0x16 its
  extension (length byte, bytes), +0x3f the number of leading path levels to skip, and +0x40 the current directory
  as a path structure (count, 4 bytes, 20-byte names from +0x45). `DBX_INITIATE` (`DBXMAI` 0002) clears the name
  and extension, stores the context's pointer at DBX context +0x10, and `DBX_CONTEXT_FILE_NAME` returns name[.ext]
  through `CMD_CONTEXT_FILE_NAME` (0x101 with an extension, 0x102 without, `FEFF` → 0x103 when there is no name).
- **Paths do not say whether they are relative.** The 4 bytes after a path structure's count are zero both in
  DED's `/PROJECT …` names and in the scratch names `DBX_OPEN_RELATIVE` builds (`1.DRAW`, `1.SHAD`, one level).
  `FILE_OPEN` (`FILE_INTERFACES3` 0222) only puts the pointer into a message to the file server, so names are
  resolved by the server against the job's directory. `DBX_OPEN_RELATIVE` pre-allocates `1.SHAD` to 0x1c00 bytes
  with `FILE_EXPAND`.
- **`EXECL_001b`** is `EXEC_TERMINATE_JOB`.

Every other name confirms the reading in the tables, and their "likely" and "?" marks are settled by it.

## The calls

### SYSL (AH 1): memory, messages, errors

| AL | Stub | Args | Calls | Meaning | Evidence | |
|---|---|---|---|---|---|---|
| 0 | `SYSL_0000` | 0 | 21 | sound the bell (reject an input) | called with no arguments exactly where DED rejects a key: "Request key has no purpose in this context", "Command not implemented", FIND's unknown inputs. Maestro's service table points SYSL entry 0 at `SYSTEM_BELL` | sure |
| 1 | `SYSL_0009` | 12 | 15 | create a message: (mailbox, class, request code, …, &message). The OS writes the request code at message + 0x10 | "Unable to create a message"; see "Display messages" | sure |
| 2 | `SYSL_0012` | 6 | 41 | send a message (&message, mailbox); mostly to the display processor | "Failure attempting to send message to display processor" (22), "Failure of a graphics primitive call to the display processor" (13) | sure |
| 10 | `SYSL_005a` | 6 | 6 | create a mailbox (DED makes three at start-up, context + 0x4a, 0x4e, 0x50) | `DEINIT`; deleted by `007e`; Daisy's name `SYS_CREATE_MAILBOX` | sure |
| 14 | `SYSL_007e` | 2 | 8 | delete a mailbox | called on the same three at exit (`DECLEN`, `DETERM`); `SYS_DELETE_MAILBOX` | sure |
| 15 | `SYSL_0087` | 10 | 152 | allocate memory: (…, size, …, &far pointer) | "Cannot allocate memory" (29), "Cannot allocate runtime buffer" | sure |
| 16 | `SYSL_0090` | 4 | 264 | free memory (far pointer) | "Resource deallocation failed" (82) | sure |
| 19, 20 | `SYSL_00ab`, `00b4` | | 7 each | taken and released around every display request handler in `DSHMGR`, with a word from the handler's data: a lock on the display | called only from `DSHMGR`'s unexported handlers (not in the counts above); `SYS_RECEIVE_CONTROL` / `SYS_SEND_CONTROL` | sure |
| 32 | `SYSL_0120` | 6 | 1 | get a pointer to the job's parameter object (`DEMAIN`) | `SYS_GET_PARAMETER_OBJECT_PTR`; this said "read an event or key state" | sure (name) |
| 34 | `SYSL_0132` | 16 | 6 | report an error: print a message from an error file (subsystem, …, port, …, record) | `DEHK07` passes subsystem 0x10 (`ERR_016`) and the message number; `SYS_CHECK_EXCEPTION` | sure |
| 35 | `SYSL_013b` | 6 | 3 | read the system configuration block (0x160 bytes; `DECOLR` takes its byte 0x0f as "colour display") | `SYS_GET_CONFIG` | sure |
| 38 | `SYSL_0156` | 14 | 5 | **look up a mailbox by name** and store its handle. It is called as (0, 0, `0xe`, &handle, &name) with a length-prefixed name: `SCR_REQUEST_MBOX` (`DEPUBS`, `HELPRT`, `HELDSP`) and `RASTER_REQUEST_MBOX` (`DEPUBS`). The returned handle is the port that later `SYSL_0012` sends go to (`HELPRT` DS:0032, `HELDSP` DS:000A). `0xe` is probably the object type. Corrected November 2026; this said "display set-up" | the names in `DEPUBS` data 0xd8/0xe9, `HELPRT` 0x6f, `HELDSP` 0x17ce | sure |

### GIOL (AH 0): ports

| AL | Stub | Args | Calls | Meaning | Evidence | |
|---|---|---|---|---|---|---|
| 5 | `GIOL_002d` | 14 | 40 | write to a port (prompts, messages, listings) | "Write to port failed (gio interface)" (13) | sure |
| 11 | `GIOL_0063` | 8 | 10 | open a port | "Open port failed (gio interface)" | sure |
| 12 | `GIOL_006c` | 4 | 16 | close a port | "Close port failed (gio interface)" | sure |
| 9 | `GIOL_0051` | 24 | 1 | read the input stream with translation (keyboard, keystroke file; `DEKBDR`) | "Unexpected input stream eof reached: file will be saved in .SAV file"; `GIO_READ_TRANSLATE` | sure |
| 4 | `GIOL_0024` | 14 | 4 | read from a port (help input, `GIOSTR`) | `GIO_READ` | sure |
| 2 | `GIOL_0012` | 18 | 3 | write plot data to a directly opened port (`DEPLOT`) | "Write to port failed"; `GIO_WRITE_DIRECT` | sure |
| 0, 3 | `GIOL_0000`, `001b` | 8, 4 | 1, 2 | open and close a port for direct (untranslated) I/O, the plotter (`DEPLOT`) | `GIO_OPEN_DIRECT`, `GIO_CLOSE_DIRECT` | sure |
| 14–16 | `GIOL_007e`, `0087`, `0090` | 10, 10, 6 | 2 each | set the keyboard translation's macros, set and get its translation table (`DEDEVI`, `DESOFT`, `HELMAI`: function keys and soft keys) | `GIO_TRANSLATE_SET_MACRO`, `GIO_TRANSLATE_SET_XLAT`, `GIO_TRANSLATE_GET_XLAT` | sure |

**Keys, buttons and the cursor** (worked out November 2026 by running DED in the emulator, `emu/`).
- **The read.** `GIOL_0051`'s arguments, from the first: buffer, &count, space left, two words, mode `0xFFFE`, a
  pointer, and the translate port (editor state + 0x66). A count of 0, or status 0x101, is end of input.
- **The translation table.** `DEDEVI` (`FUN_0023_0002`) builds it with 3 bytes per raw key: the code delivered, a
  flag and a count. Flag `0x81` marks a key that ends a read: RETURN, LF, ESC, the buttons below, `0x91`,
  `0x9a`–`0x9f`, `0xb2`/`0xb3`, `0xd2`/`0xd3` and `0xd9` (zoom). Digits get flag 2. Other small flags (3, 5–9)
  are character classes the command parser uses (`FUN_004d_0b6e`, `FUN_004b_0409`).
- **The buttons.** `DED_SOFT.SRC` names them as `$CURSOR0$`–`$CURSOR3$` = `0x95`, `0x97`, `0x96` and RETURN.
  DED's own echo of each one ending a token gives its meaning:

  | Code | Button | What DED does |
  |---|---|---|
  | `0x93` | **SNAP** | `DEKBDR` calls `DEMENU_0dcd`, which builds and shows the menus. DED's messages say "try hitting SNAP button and using MENUs" |
  | `0x95` | SELECT | picks the design object at the cursor (error 300 when there is none) |
  | `0x96` | MARK | a point. In WIRE, each MARK is a corner. On the first it reports "Mark on beginning of wire" (374), and EXECUTE then draws the wire |
  | `0x97` | PLACE | a point. In WIRE, each PLACE only moves the end marker, so nothing is drawn |
  | `0x94` | EXTRACT | takes the typed token as a name to fetch |
  | `0xb3` | MACRO | runs a macro. The soft keys in `DED_SOFT.SRC` end with it, e.g. `'WC\xb3'` |
  | RETURN | EXECUTE | runs the command |

- **The other action keys** (November 2026). `DEDEVI` maps every key it touches to its own raw code. It only
  sets flags, apart from raw 5 → LF (10), raw 0x85 → SELECT (under configuration item 0x42/0), and the configured
  menu key. So the workstation's action keys send the codes DED acts on. Sent alone at the `DED>` prompt in the
  emulator, the six terminators no other code explains name themselves through DED's echo and status line:

  | Code | Key (`DED_KEYS.HELP`) | What DED does |
  |---|---|---|
  | `0x91` | REDRAW | echoes `REDRAW !!` and redraws |
  | `0x9a` | DITTO | repeats the previous command (`DEMAIN` 0059:0441 tests for it; 0xFEF0 when there is none) |
  | `0x9b` | PARENT | the PARENT command: "You are leaving a modified page. Do you wish to save it?" |
  | `0x9d` | PREVIOUS | the PREVIOUS command, the same question |
  | `0x9f` | NEXT | the NEXT command, the same question |
  | `0xd2` | CHANGE | the CHANGE command ("Please select a design object" with nothing given) |

  With the buttons above, ZOOM (`0xd9`), DEFINE (ESC, `0x1b`), CONFIRM/RESTORE (`0x9c`), CANCEL (`0xb2`),
  IDENTIFY/ERASE (`0xd3`) and EXECUTE (RETURN), this covers DED's action keys. Raw `0xc7` and `0xcf` get flag 0x80
  and do nothing at the prompt. The remaining keys of the help's nineteen act below DED:
  - **Cursor and screen:** the arrows, PAN/CTRL, FAST and video/GRID belong to the console, the keyboard driver and
    the screen manager.
  - **SHIFT OUTPUT CONTROL:** the soft abort that `EXEC_BREAK_TEST` reports.

  Their raw codes are in "The keyboard, from key to program", below. (These notes used to say that the codes and
  Maestro's default table were missing from the archive. Both are there.)
- **The keyboard, from key to program** (December 2026). Daisy's own list of the codes is `HELP.INFO/APA.HELP` on the
  DNIX 5.01 disk UNK20. What Maestro 4.05 does with them is read from `MAESTRO2.SYS`. The two agree on every key, with
  one exception: VIDEO is `0xe4` in the 5.01 list, and the 4.05 driver reverses the video on `0xef`. A code passes three stages.
  1. **The keyboard driver** (`KEYBOARD_DRIVER` 0c44–0cf7, its list in the data at 0x16e) keeps a few for itself,
     whatever the program:

     | Code | Key | What happens |
     |---|---|---|
     | `0x92` | video/GRID | request 0x17 to unit 1: the grid on or off |
     | `0xef` | CTRL + video/GRID | request 0x07 with byte 5 to unit 1: reverse video on or off |
     | `0x90` | OUTPUT CONTROL | holds the output, or lets it go on |
     | `0x80` | SHIFT OUTPUT CONTROL | the soft abort; keys typed ahead are dropped |
     | `0x04` | | the debugger |
     | `0x88` | | dropped |
     | `0x0e`, `0xd0` | | messages to other tasks; not traced further |
  2. **The translation table** gives each code a character, a function and flags for its echo (1: none, 2: bell). Maestro's
     default table is `CI_MAIN_DATA` (segment 167, 0x300 bytes). DED, CED, DLS and TEC fetch it, change some entries and
     install the result. DED turns off `0xc7` and `0xcf`, the two codes that the default table makes pick keys.
  3. **The console** (`CI_UTLS` 1570–1a4b) acts on the function:

     | Function | Codes | Meaning |
     |---|---|---|
     | below `0x80` | the printing characters | an ordinary character |
     | `0x80` | all codes not listed | a dead key: the bell |
     | `0x81` | `05` `0d` `1b` | ends the read |
     | `0x82`, `0x85`–`0x88` | `b2`; `7f` `f3` `f5` `f4` | cancel the line; delete left, cursor left, delete to the end, cursor right |
     | `0x83`, `0x84`, `0x8a`–`0x8d` | `12` (`0x83`), `f9` `fa` `f7` `f8` (`0x8a`–`0x8d`) | other line editing. CHAR is `f7` and STRING `f8` |
     | `0x89` | `1a` | CTRL Z: ends the present input, such as a command file |
     | `0x8e` | `d9` | zoom (request 0x06) |
     | `0x90`–`0x97` | `d7` `d8` `dc` `f0` `df` `de` `da` `d6` | the arrows, clockwise from north: request 0x22, one cell |
     | `0x98` | `db` | the cursor to the first cell of the console's own window |
     | `0x9a`–`0x9c` | `00`; `9a` `f1`; `f6` | earlier command lines |
     | `0xa0`–`0xa7` | `ed` `ec` `fe` `fb` `fc` `fd` `eb` `ee` | PAN/CTRL and an arrow: request 0x23, four cells. In a menu area that cannot pan, the list scrolls |
     | `0xa8`, `0xa9` | `ca` `cc` | the previous, the next menu area |
     | `0xaa`, `0xac` | `c7` `cf`, `8e` | pick |
     | `0xb0`, `0xb1` | `93` `83` | show or hide the menu; step from the present area |
  - **FAST has no code.** The help says it speeds up the cursor and the pan, so it most likely makes the keyboard repeat
    faster.
  - **An arrow at the window's edge does not pan.** `SCR_DISP_UTILITIES` 0e86 keeps the cursor in the visible part of the
    window and looks for a window beyond that edge: from the bottom of DED's window the cursor goes into the menu, and
    from the top of the menu back. If there is none, the bell sounds.
  - **In the emulator** the arrows, PAN and the menu keys run this code of Maestro's. Holding the output, the other line
    editing, the earlier lines, `0x98` and CTRL Z are not emulated in DED and CED. Maestro leaves out unit 0's first *two* windows when it
    looks for a menu to enter, so the workstation's console had two. The stand-in has one, so the first heading cannot be
    entered from below the window's left end; Tab reaches it.
- **The soft keys and the puck** (`DED_SOFT.SFK`, compiled from `DED_SOFT.SRC` and loaded by `DESOFT` through
  `GIO_TRANSLATE_SET_MACRO`).
  - **The header** lists the raw key of each definition in order (29 of them):
    - `$sfk1$` `0xb4`;
    - `$sfk2$`–`$sfk9$` `0xb5`–`0xbc`, shifted `0xa5`–`0xac`;
    - `$sfk10$` `0x99`/`0x89`;
    - `$sfk11$`–`$sfk13$` `0xbd`–`0xbf`, shifted `0xad`–`0xaf`;
    - `$CURSOR0$`–`$CURSOR3$` `0x8e`, `0x1d`, `0x1e`, `0xa1`.
  - **Each is a macro.** The key types its string: `$sfk3$` types `WC` MACRO, and the four cursor keys type SELECT,
    PLACE, MARK and RETURN.
  - **The `$CURSORn$` keys are the puck's buttons.** The help's "yellow key on the puck" is SELECT.
- **The cursor is the screen manager's, not DED's.** The tablet moves it in the window record (+0x0b/+0x0d)
  without DED seeing anything. When a point button ends a token, `DEINPT_01c8` decides where the point comes from:
  - **an empty token** gives the cursor. DED asks request 0x21. With its own graphics up, it reads the view
    record from its handler for 0x2b instead (`DSHGLB_06a5`): (cursor − window origin) × scale + view origin;
  - **any other token** is parsed as typed coordinates (characters from the set at DS:0x227, `+`/`-` relative).
    So `NOTE HELLO` + PLACE fails with "Range of coordinate is outside of schematic size": "HELLO" is not a
    coordinate. The point comes first and the text after.

### FILEL (AH 5): files

| AL | Stub | Args | Calls | Meaning | Evidence | |
|---|---|---|---|---|---|---|
| 0 | `FILEL_0000` | 4 | 6 | file initiate (set up a file control block) | pairs with `0009`; `FILE_INITIATE` | sure |
| 1 | `FILEL_0009` | 4 | 9 | file terminate | "File terminate failed" | sure |
| 2 | `FILEL_0012` | 4 | 3 | sync (flush) a file | "File sync failed on last keystroke file write" | sure |
| 5 | `FILEL_002d` | 8 | 25 | close a file | "File close failed" (6), "Cannot close the drawing page" | sure |
| 7 | `FILEL_003f` | 24 | 19 | read | "File read failed", "Encountered end-of-file while reading file" | sure |
| 8 | `FILEL_0048` | 20 | 31 | write (`DEHK12` writes the drawing's modules with it) | "File write failed", "Write to keystroke file failed" | sure |
| 10 | `FILEL_005a` | 12 | 6 | truncate (after a save) | "File truncate failed" | sure |
| 11 | `FILEL_0063` | 12 | 4 | expand a file (reserve disk space) | "Not enough disk space to perform edits on drawing page."; `FILE_EXPAND` | sure |
| 19 | `FILEL_00ab` | 14 | 7 | create a file | "File system create failed", "Unable to create a temporary file in /temp" | sure |
| 20 | `FILEL_00b4` | 10 | 3 | create a directory (`DEBLKU`, for a block's drawings) | "Directory name is already used", "Database create failed"; `FILE_DIRCR` | sure |
| 21 | `FILEL_00bd` | 14 | 15 | open a file | "File system open failed", "Failed to create or open a keystroke file" | sure |
| 24 | `FILEL_00d8` | 8 | 15 | erase a file | "File erase failed" (5) | sure |
| 26 | `FILEL_00ea` | 12 | 7 | rename a file (two names) | "Directory name is already used"; `FILE_RENAME` | sure |
| 27 | `FILEL_00f3` | 12 | 7 | get the status of a file by name (returns OS codes DED tests for "not found") | `FILE_NAME_STATUS` | sure |
| 9 | `FILEL_0051` | 20 | 2 | append to a file | `FILE_APPEND` | sure |
| 13 | `FILEL_0075` | 12 | 3 | get an open file's status (`DELOAD` takes the size from it before reading a font) | `FILE_STATUS` | sure |
| 39–42 | `FILEL_015f`, `0168`, `0171`, `017a` | 18, 18, 18, 14 | 4, 3, 2, 3 | overlapped I/O: start a read, poll it, start a write, poll it (`GIOSTR`, DED's text-stream layer) | `FILE_START_READ`, `FILE_POLL_READ`, `FILE_START_WRITE`, `FILE_POLL_WRITE` | sure |

### DBXL (AH 7): the drawing database

DED keeps the drawing as an OS database: `DESTOR` saves through it (see `README.md`, "The file structure").

| AL | Stub | Args | Calls | Meaning | Evidence | |
|---|---|---|---|---|---|---|
| 4 | `DBXL_0024` | 10 | 1 | database initiate (`DEINIT`) | "Database initiate failed" | sure |
| 5 | `DBXL_002d` | 4 | 2 | database terminate (at exit) | "Database terminate failed" | sure |
| 7 | `DBXL_003f` | 22 | 6 | open a drawing page | "Database open failed" (3) | sure |
| 19 | `DBXL_00ab` | 18 | 1 | open a page for saving (`DESTOR`) | "Database open failed", "This file or its backup is write protected. save into another file." | sure |
| 1 | `DBXL_0009` | 12 | 4 | get the pathname of a database file, e.g. the page or its backup (`DESAVE`, `DESTOR`, `DEPAG1`). Every caller passes the result to `FILE_NAME_STATUS` or `FILE_ERASE`. Corrected November 2026: this said "update (write back) a page" | `DBX_GET_PATH_NAME` | sure |
| 6, 20 | `DBXL_0036`, `00b4` | 12 | 7, 3 | the current context's name, as a file name or as a string (DED then checks it) | "Database name check failed"; `DBX_CONTEXT_FILE_NAME`, `DBX_CONTEXT_STRING_NAME` | sure |
| 12 | `DBXL_006c` | 10 | 5 | change the current page or directory, by an absolute name | "Database change failed", "Forced exit, because a valid drawing page was not loaded"; `DBX_CHG_ABSOLUTE` | sure |
| 18 | `DBXL_00a2` | 8 | 3 | change directory, relative to the current one | "Cannot change to specified directory", "Database change failed"; `DBX_CHG_RELATIVE` | sure |
| 13, 14, 15 | `DBXL_0075`, `007e`, `0087` | 10, 6, 4 | 4, 4, 1 | push, pop and clear the page/directory context stack (hierarchy: going into a block and back) | "Cant change to undefined directory, will reload original page context", "INTERNAL DBX failure to clear stack"; `DBX_PUSH_CONTEXT`, `DBX_POP_CONTEXT`, `DBX_CLEAR_STACK` | sure |

### PROL (AH 6): the PROFILE file

| AL | Stub | Args | Calls | Meaning | Evidence | |
|---|---|---|---|---|---|---|
| 0 | `PROL_0000` | 12 | 2 | access the PROFILE file | "Could not access the PROFILE file" | sure |
| 1 | `PROL_0009` | 18 | 17 | read an entry (font files, configuration file…) | "Cannot reference graphic text/rotate/line font file as named in the PROFILE file" | sure |
| 2 | `PROL_0012` | 4 | 2 | release the PROFILE file | "Could not release the PROFILE file" | sure |

### SYML (AH 2): symbol tables

| AL | Stub | Args | Calls | Meaning | Evidence | |
|---|---|---|---|---|---|---|
| 14 | `SYML_007e` | 16 | 11 | find the next entry matching a (possibly abbreviated) command or keyword. DED steps through the matches, so a second match means "several were matched"; `DEMAIN` takes the command code and the WIRE/BUNDLE flag from the entry | "Unknown command…", "Please type more characters in the command because several were matched", "Ambiguous macro"; `SYM_FIND_NEXT_ENTRY` | sure |
| 16 | `SYML_0090` | 16 | 9 | find the entry with the shortest name matching an abbreviation, e.g. a parameter name in the PARAM table (`DEFNDT_0653`) | `SYM_FIND_SHORTEST_ENTRY` | sure |
| 17 | `SYML_0099` | 12 | 9 | find an entry by exact name, e.g. a configuration item (`DECNFG`, 7 calls) | `SYM_FIND_ENTRY` | sure |
| 1 | `SYML_0009` | 10 | 6 | load a symbol table from a file named in the PROFILE (configuration, colour table, parameter files; `DEINIT`) | "Cannot load design nested file. Check pathname in PROFILE file.", "Cannot read DED configuration file as named in the PROFILE file."; `SYM_LOAD_SYMBOL_TABLE` | sure |
| 0 | `SYML_0000` | 12 | 4 | build a port name from a path (plot, type) | "Failed to create a port name structure"; `SYM_PATH_TO_PORT_NAME` | sure |
| 2 | `SYML_0012` | 4 | 5 | release a loaded symbol table | `SYM_TERMINATE` | sure |
| 4 | `SYML_0024` | 6 | 1 | set which characters may appear in identifiers | `SYM_SET_IDENT_CHAR` | sure |
| 6 | `SYML_0036` | 12 | 1 | check that a string is a valid file name | `SYM_VERIFY_FILE_NAME` | sure |
| 15 | `SYML_0087` | 12 | 2 | compare two names | `SYM_NAME_COMPARE` | sure |

### EXECL (AH 3), CMDL (AH 4), TMPFIL (AH 8), MTOSL (AH 11)

| Stub | Args | Calls | Meaning | Evidence | |
|---|---|---|---|---|---|
| `EXECL_0024` | 0 | 46 | poll the soft-abort button (inside long loops: dumps, start-up) | "Action terminated by soft abort button" | sure |
| `EXECL_002d` | 0 | 9 | clear the soft-abort (break) state | the same message; `EXEC_BREAK_CLEAR` | sure |
| `EXECL_001b` | 4 | 1 | terminate the job (`DEMAIN`, at exit) | `EXEC_TERMINATE_JOB` | sure |
| `CMDL_0000`, `0012` | 0, 6 | 1, 2 | get the job's context (the program's invocation) and a port pointer from it | "Incorrect command line invocation"; `CMD_GET_JOB_CONTEXT_PTR`, `CMD_GET_PORT_PTR` | sure |
| `CMDL_0105` | 8 | 3 | get a context pointer, used before building a pathname | "Unable to create a pathname"; `CMD_GET_CONTEXT_PTR` | sure (name) |
| `CMDL_0168` | 14 | 6 | build a pathname | "Unable to create a pathname"; `CMD_CREATE_PATH_NAME` | sure |
| `CMDL_00e1`, `00f3` | 32, 16 | 1, 2 | open and close a standard port (at start-up and exit) | "Command close failed"; `CMD_OPEN_STANDARD_PORT`, `CMD_CLOSE_STANDARD_PORT` | sure |
| `CMDL_006c`, `007e` | 10, 12 | 3, 12 | build a file descriptor, a port descriptor (help and info output, start-up) | `CMD_BUILD_FILE_DSC`, `CMD_BUILD_PORT_DSC` | sure |
| `CMDL_0087`, `00b4`, `00bd`, `00c6` | 0, 10, 10, 8 | 1, 2, 3, 4 | get the user name, get a port, get a path name, check a port's type (`DEINIT`, `DEPLOT`, `UTPORT`) | `CMD_GET_USER_NAME_PTR`, `CMD_GET_PORT`, `CMD_GET_PATH_NAME`, `CMD_CHECK_PORT_TYPE` | sure |
| `CMDL_0129`, `015f` | 10, 4 | 1, 3 | copy names, get a temporary name | `CMD_COPY_NAMES`, `CMD_GET_TEMP_NAME` | sure |
| `TMPFIL_0000` | 4 | 1 | make a temporary file name (`DEPLOT`) | "Unable to create a temporary name" | sure |
| `MTOSL_001b` | 10 | 1 | get the date and time as text (`UTTIME` matches its month against `JAN`… names) | | sure |

### MENUL (AH 9), SCRL (AH 10)

- **A port descriptor's header** (`CMD_BUILD_PORT_DSC`, `CMD_ACCESS` 0779; December 2026): +0 the type, 1 a file or 8 a
  device; +1 the access asked for, 1 read, 2 write or 3 append; +2 0; +3 FF for a device; then the path. The call's last
  argument is the access, not the type. HELP refuses to open a file whose access is not 1 to 3.
- **MENUL** is used only by the menu and help modules (`MBA*`, `HELMEN`, `HELMAI`). No Daisy program on the disks
  names these entries. They were worked out from Maestro's code (November 2026).

  **How a call reaches its worker.** Each entry of Maestro's `MENU` module takes, as its first argument, a menu
  port descriptor and checks that its type byte is 7 (the text stream descriptor is type 3). It copies its other
  arguments into a block on the stack and stores a pointer to that block at the menu control block + 0x20. The
  control block is at descriptor + 0x0b. It then calls a worker in `MUINIT` or `MUACT` with the control block.
  The menu itself, once built, hangs off control block + 0x28. Its byte 0 bit 0 means "built", +1 means "shown"
  and +5 is the number of areas; its area records are 0x49 bytes each, at +0x0f.

  Common errors:

  | Code | Meaning |
  |---|---|
  | `FEFC` | no menu built |
  | `FEFB` | area number out of range |
  | `FEFA` | item number out of range |
  | `FEF9` | bad flag action |
  | `FEFD` | bad mode |

  | Stub (AL) | Worker | What it does | Confidence |
  |---|---|---|---|
  | `MENUL_0000` (0) | `MUINIT` 0061 | **menu initiate**: creates the menu's mailbox (`SYS_CREATE_MAILBOX`) and messages, asks the screen manager about the display (`SYS_SEND_RECEIVE_MESSAGE`), then allocates and clears the menu's working block (+0x28) | sure |
  | `MENUL_0009` (1) | `MUINIT` 05f6 | **menu terminate**: closes every scrolling area (`MUH_SCROLL_WINDOW` 0413 for each area of type 1), sends a final message, removes the menu (`0e90`) and frees the working block | sure |
  | `MENUL_0012` (2) | `MUINIT` 0f84 | **build or remove the menu** (definition pointer, mode). Mode 1 builds the menu from an 11-byte definition (`MUINIT` 0866): number of areas, rows, a far pointer and so on; `HELMEN` builds `FF FF 01`, a far pointer, a byte, `03`, rows − 1, `00`. Mode 0 removes it (`0e90`). Anything else gives `FEFD`. `HELMEN` calls it with mode 1 to set up the help menu and with (null, 0) at exit | sure (the definition's fields only in part) |
  | `MENUL_001b` (3) | `MUINIT` 0fd4 | **fill a menu area with a list** (area, mode byte, heading length, heading, item list). It copies a heading of up to 50 characters into the area record (+3 length, +4 text), stores the item list (+0x38) and the mode (+0x48), and draws the area (`MUSCR`). A null item list clears the area. Help sets area 0 to the heading "MAIN MENU" (9 characters at `HELMEN` DS:023E) with its item list, and area 1 to an item list with no heading | sure |
  | `MENUL_002d` (5) | `MUINIT` 11a3 | **make a menu area a scrolling window** (the same arguments). It sets the heading and mode the same way, marks the area as type 1 (+0x36), and opens a scrolling window on it (`MUH_SCROLL_WINDOW` 0002) with the pointer that 3 takes as the item list. Used by `MBAMUH` | sure |
  | `MENUL_0024` (4) | `MUACT` 0cc5 | not used by DED. It takes the same item checks as 8 and draws through `MUSCR` | |
  | `MENUL_0036` (6) | `MUACT` 0b5b | **load a command macro file** ("Insufficient memory for creating new command macro") | sure |
  | `MENUL_003f` (7) | `MUACT` 0362 | **show (flag bit 0 = 1) or hide (0) the menu**. Showing sends the menu's display message and sets the menu's "shown" byte; hiding clears it and redraws through `MUSCR`. With no menu built it rings the bell. `MBASRV` copies the result into its own +0x0e, the "menu is up" byte that `DEMENU_0d6e` reports and that `DESING`/`DESCR2` use to shrink the window | sure |
  | `MENUL_0048` (8) | `MUACT` 0f79 | **change the flags of one menu item** (redraw flag, area, item, three actions). It checks the item number against the area's list (+8). It applies the three actions to the item's flag bits 1, 2 and 4 (`MUACT` 0f38: 0 leave, 1 clear, 2 set, 3 toggle). With redraw bit 0 set, it redraws the item, scrolling it into view if it lies outside the visible part (area +0x40, +0x44). `HELMEN` sets or clears all three bits of an item at once; `MBAMUH` changes two of them. **The bits are display attributes.** When `MUSCR` (0x04da) draws an item, it turns bit 1 into `0x2000`, the highlight colour (ATTRIB bit 13 alone, as in DED's colour table), bit 2 into `0x4000`, blink, and bit 4 into `0x0001`. It sends the result as the attribute of screen-manager request 0x0b (write text; `SCWRIT` 005d). That request ORs the attribute's `0x7800` bits into every cell, and its bit `0x0001` too, but only for font 0, the system text font, where it moves each character to the next (odd) glyph: an alternate form of the character, whose look was not traced | sure |
  **What running Maestro's menu code showed** (November 2026, in the emulator, `emu/`).
  - **The port.** The menu port is the job's standard port (editor state + 0x66, from `CMD_OPEN_STANDARD_PORT`):
    a type-7 translate stream with its control block at +0x0b, the same descriptor `GIO_READ_TRANSLATE` checks.
  - **The mailbox.** `MUINIT` sends to the screen manager through a far pointer at its data + 0xff, which points
    at `SYS_SYSTEM_START_UP` data + 0x1a: the system's handle for `SCR_REQUEST_MBOX`.
  - **The menu goes on display unit 0.** `MUINIT` reads the unit's record (request 0x10 returns a far pointer to
    it). It copies the unit's window list, adds three sub-windows per menu area below the existing ones, and
    redefines the unit (0x0c). It then writes each area's items and heading line with request 0x0b, opening
    each sub-window with 0x01. DED's menu has 6 areas: OBJECT EDIT, GENERAL EDIT, VIEWING, INFORMATION,
    DRAWING EDIT and ADVANCED. With its 9 rows below the console's 9 prompt rows, it fills cell rows 9–17, just
    above DED's window at row 19.
  - **Unit 0 is the console's text display**, set up at boot by Maestro's console tasks (`CI_*`,
    `DISPLAY_INTERFACE`) from configuration not in the archive. The emulator defines a stand-in: text mode
    (status `0x26`), 110 columns, 9 rows.
  - **Showing and hiding.** `MENU_SHOW` ends with request **0x6f** (`SCR_MGR` 0216). It carries two signed
    values, +0x1c for DED's unit and +0x1e for the console's, and a flag for each. `SCR_MGR` passes them to the units as
    request **0x1e** (`SCR_SCREEN` 08f5), which adds the value to the unit's visible rows and keeps the bottom row in
    place (flag 0) or the top one (flag 1). To show the menu the console gains 9 rows and DED's window loses 20 (22 the
    first time, when the emulator's 100 rows are cut to fit Maestro's count of 98); to hide it they come back. So DED's
    window really is smaller while the menu is up, and the cursor cannot get behind it. (Until December 2026 the
    emulator only drew the menu over the window.)
  - **Picking an item** is done by Maestro's console, not by DED. MENUL has no pick call.
    1. For each key, `CI_UTLS` 0b94 asks `MUACT` 098c (&result, key, control block) whether the menu is built and
       shown and the key is in its pick-key list (menu +0x0b, length at +0x0a). DED's list is `95 00 00 00`:
       SELECT.
    2. `CI_UTLS` 0aa9 then calls `MUACT` 0a3f (&length, &text, &area, control block). It finds the window and row
       under the cursor (`MUSCR` 0224 reads the cursor's unit and window; 0492 and 0513 turn them into an area
       and an item) and returns the item's entry from the area's symbol table (+0x38). It rings the bell when the
       cursor is not on an item.
    3. The console pushes that text onto its input stack (`CI_STACKS`:2, type 0x12). It also pushes the key
       (type 0x14), but only when `MUACT` 0a12 says the area is a plain list with mode byte +0x48 = 0.
    - All of DED's areas have mode 1, so a pick types just the item. Command items end with a space (`REDRAW `,
      `WIRE `). Sub-menu items in `DED_MENU` end with DED's menu key 0xb1 (`GENERAL-INFORMATION\xb1`, 333 of
      them). 0xb1 is a terminator in DED's translation table, and `DEKBDR` passes input ending in it to
      `DEMENU_0b33`, which looks the name up through `MBASRV`.
    - **There is no hover highlight.** Maestro's menu code does nothing to an item when the cursor passes over
      it. The item is marked only by the cursor cell, which the screen manager draws with the cursor attribute
      `0x6000` (highlight colour, blink).
      - When the cursor moves, the console calls `MUACT` 06b7 (a key step) or 07e1 (a tablet move). Both only
        scroll an area (`MUSCR` 084b, which adjusts the first visible item, +0x40) when the item under the cursor
        is outside the visible part. DED's main-menu areas show all their items, so this never fires there.
      - The other per-area state is the *current area* (menu +2). The console keys **0xa8/0xa9** step it to the
        previous/next area (`MUACT` 0905 → 03b1 → `MUSCR` 0284). 0284 does not draw: it sends the menu's
        message (screen request 0x24) moving the cursor into that area's item window, or back to unit 1 past
        the last area.
      - Key **0xb0** shows or hides the menu (`MUACT` 0312), and **0xb1** goes to `MUACT` 0446. The console
        takes these keys itself (`CI_UTLS` 18f1–1a0e).
  - **Sub-menus come through DED's menu key, 0xb1.**
    - **The key.** `DEDEVI` makes the configured key a terminator, (k, 0x81, 1). When a read ends with it,
      `DEKBDR` passes the text before it to `DEMENU_0b33`:
      - its own table (DS:0x10, 11-byte entries) turns `(MARK)`, `(PLACE)`, `(SELECT)`, `(EXTRACT)`, `(DEFINE)`,
        `(CONFIRM)`, `(EXECUTE)`, `(CANCEL)`, `(IDENT)` and `(MACRO)` into the codes 0–9;
      - any other text is a menu name, looked up through `MBASRV`, which loads and builds that menu
        (`MENU_LOAD_MACROS`, `MENU_BUILD`).
    - **The menus.** `DED_MENU` holds 325 menus in **menu sets, one per command**. It starts with an index keyed
      by command name (`\x05BLOCK` → offset 0x2d1, `\x07SUMMARY`, …). Each set has a `<COMMAND> COMMAND HELP`
      menu, a `<COMMAND> COMMAND` panel of button legends, and topic pages. **Starting a command loads its
      set**: `BLOCK` and RETURN builds the BLOCK menus, with "BLOCK COMMAND HELP" first.
      - `MBASRV_078c`, the menu-key lookup, searches only the current set's menus, so a name alone
        (`BLOCK{MENU}`, `XYZ{MENU}`) does nothing.
      - Within a set, the items end in 0xb1 (`GENERAL-INFORMATION\xb1`, `RETURN\xb1`, `(SELECT)\xb1`), so
        **picking such an item navigates**. Picking `GENERAL-INFORMATION` shows the topic's text and highlights
        the item (DED sets its flags); picking `RETURN to Block Command.` goes back.
      - Corrected November 2026: typing `BLOCK COMMAND HELP` and the menu key seemed to open that menu by name.
        In fact DED took `BLOCK` (ended by the space) as the command, which loaded the BLOCK set.
    - **Console keys are a separate name space.** The console's own key tests (`CI_UTLS` 18be–1a18) compare the
      function code of the console's key record: 0x90–0x98 cursor movement, 0x9a–0x9c, 0xa8/0xa9 area step,
      0xb0 menu show/hide, 0xb1 step from the current area. They are not DED's translated codes. DED's buttons
      0x93–0x97 and its menu key 0xb1 still reach DED.
  - **The menu text is in font 0, the system font.** Request 0x6a (`SCFONT` 05d0) does more than clear the font
    memory:
    - it starts the next free glyph at 2;
    - it makes font 0 a loaded font with glyph base **0x400**, past the 1024 RAM glyphs, so font-0 cells carry
      bit `0x0400`;
    - font 0's record and character table are Maestro's `TEXT_FONT` module (`FONT_DS` 0x7f0). Character *c*
      maps to glyph 2*n*, with `!` at 0x40;
    - each character is two 8-row glyphs, *g* over *g* + 1, which together fill a 15-line text row. The
      bitmaps are `FONT_DS`'s first 0x7f0 bytes, 7 columns wide like the graphic fonts.

- **SCRL** is the screen manager's cell-level service, used only by the display modules (`DSH*`), `DEPUBS` and
  `DEPLOT`. It is described in its own section below.

### SCRL: the character-cell screen (traced November 2026)

The screen is a grid of character cells, 256 columns × 256 rows. Each cell is a word: a glyph number |
(ATTRIB & `0xE000`). Maestro's plot rasterizer (`RAMAIN` 08c4, 0b31) shows how the hardware reads that word:

| Bits | Meaning |
|---|---|
| 0–9 (`0x03FF`) | glyph number, 8 rows per glyph |
| `0x0800` | **on the screen: mirror the glyph horizontally** (*x* → 6 − *x*) |
| `0x1000` | **on the screen: flip it vertically** (row 6 − *r*) |
| `0x2000`, `0x8000` | the colour column (see `README.md`, "The colour table") |
| `0x4000` | blink (done by the display hardware, see below) |

**Blink is the display hardware's.** No Maestro code turns cells on and off on a timer. The bit is only stored, set
or cleared (`SCR_TEXT_PROCESSOR` 03f0/0405, `SCR_SCREEN` 0d19, `SCR_DISP_UTILITIES` 1321). It is not part of the pixel
value the colour map translates (pixel = group + 8 × the colour column of bits 13 and 15). The cursor
(`SCR_LINE_EDIT` 0114) drops blink from its own attribute when the cell under it already blinks, so a cursor on a
blinking object stays steady. The emulator's renderer writes an animated PNG: the cells, then the blinking cells
blanked to their background. The blink rate is not traced; the emulator uses 0.5 s per phase.

**The screen roles of `0x0800` and `0x1000` come from DED's wire display** (corrected November 2026; this table had
the rasterizer's normal path, where `0x0800` flips vertically and `0x1000` mirrors through a bit-reversal table).
`DISPLAY_WIRE` `FUN_00d3_021d` picks a wire's end piece from the step's ORIENT:
- **horizontal steps** (0 right, 1 left) take a half-line glyph from DS:0x49b (`0x1e`/`0x1f`/`0x20`, three
  weights), and **left adds `0x0800`**;
- **vertical steps** (2 up, 3 down) take one from DS:0x4e7 (`0x21`/`0x22`/`0x23`), and **down adds `0x1000`**.

So `0x0800` tells right from left (a mirror) and `0x1000` tells up from down (a flip). The cells DED writes agree:
- a wire drawn right then up starts with `0x081e`, the left-pointing stub mirrored to reach into the run, and
  ends with `0x1021`;
- corners are `0x09` with both bits.

Drawn with the rasterizer's assignment, the start stub sat on the wrong side of its cell: the "gap at the wire's
start" in the emulator's first pictures. The corner gap in those pictures came from drawing the screen upside
down (see "Cell rows increase up the screen").

On the rotated path, `0x0800` and `0x1000` swap roles. This is why `DELOAD` turns each line-font glyph into the
variants `n`, `n | 0x1800`, `n | 0x0800` and `n | 0x1000` (`FUN_0055_05fd`, `FUN_0055_0793`). Wire and symbol
pieces can be drawn in any orientation from one bitmap. The cell memory is two segments: rows 0–127 and rows 128–255, system global items 7 and 8.
DED writes most cells itself: `DRAW_RECT` and `DISPLAY_WIRE` store words at `(row << 8 | column) × 2` in the
right segment. It calls SCRL for everything else. Several entries take a block laid out like a display message
(see "Display messages"), with the unit at +0x1a, the window at +0x1b and parameters from +0x1c.

| Entry (AL) | Arg bytes | Callers | Arguments | What it does | Evidence | Confidence |
|---|---|---|---|---|---|---|
| `SCRL_0000` (0) | 10 | `DSHPRM_0a6f` | far pointer to an area body, attribute, row, column | **write a block of text cells**. The area body is [kind byte] [width u16] [height u16] [width × height cell words]; the attribute's top bits are OR'd into each cell. DED clips the block to the window first (`FUN_00c7_069a`), copying it if it has to be cut (`FUN_00c7_0805`) | `DSHPRM` 00c7:0a6f | sure |
| `SCRL_0009` (1) | 12 | `DSHUTL_0144`, `DSHPRM_02be`, `DSHGLB_046c`, `DSHPAN_0dcd` | far pointer to {width, height}, 0, mode byte, row, column | **fill a rectangle with one glyph** (`FILL_AREA`). The arguments are really {width, height}, glyph index, font number, row, column. Each cell gets font[n]'s glyph-table entry [index] + the font's base, with no attribute bits. DED always passes index 0, each font's blank, so this is its erase: text and area bodies (`DSHPRM_0cde` → `DSHUTL_0144`) and the whole window (`DSHGLB_046c`, `DSHPAN` 00c9:0935) with font 1, rectangle outlines (`DSHPRM_02be`) with font 4, the line font they were drawn in | Maestro `FILL_AREA` | sure |
| `SCRL_001b` (3) / `SCRL_0024` (4) | 4 each | `DSHGLB_0878`/`088f`, `DSHPAN_0f1a`, `DSHOVR`, `DEPLOT` | far pointer to a window record | **hide and show the window's cursor** (`SCR_LINE_EDIT` 00ce/0114). The cursor is drawn in software and only when the window record's +0x15 bit `0x02` is set. Show saves the cell under the cursor (+0x0b column, +0x0d row) in +0x0f, then rewrites that cell with its attribute replaced by +0x11, the cursor attribute: `0x6000`, blink in the highlight colour, or without blink if the cell already blinks. Hide puts the saved cell back. DED hides the cursor before writing cells directly and shows it afterwards, so the saved cell is never stale. That includes every drawing request (`DSHMGR` → `0878` … `088f`) and `DEPLOT`'s copy of the cell memory into the plot file. `DSHOVR` shows it before `SCRL_006c`/`0075` and hides it again, because those handlers hide and show it themselves. Corrected November 2026: this said "take and release a window" | Maestro `SCR_LINE_EDIT` | sure |
| `SCRL_002d` (5) | 4 | `DSHPAN_122c`, `DSHGLB` 00cd:0638 | far pointer to a pan message (unit, window, byte 1, x, y) | **the screen manager's own pan** (`SCR_DISP_UTILITIES` 08ff, the same handler as request 0x13). It sets the unit's pan position (unit record +0x21/+0x23), and returns error 0x0a unless status bit `0x20` is set. `DSHPAN_122c`, DED's handler for requests 0x13/0x23, passes a request that is not for DED's own view straight to it. `DSHGLB` builds such a message (+0x1c = 1, +0x1d/+0x1f = x, y) after changing the zoom | Maestro | sure |
| `SCRL_0048` (8) | 4 | `DSHPAN_0dcd` (5 calls) | flag, the view's unit/window word | **turn the unit's display off and on** (`SCR_SCREEN` 00ce). Flag 1 clears status bit `0x02`, 0 sets it and 2 toggles it; the hardware control register is then rewritten (see "The status byte"). DED switches the display off while it moves and clears cells during a pan, and back on before the redraw | Maestro | sure (bit); display blanking very likely |
| `SCRL_0051` (9) | 8 | `DSHPAN_0f1a`, `DSHGLB` 00cd:0645 | row, column, far pointer to a window record | **move the window's cursor** (`SCR_LINE_EDIT` 01c8): hide it, store the column in +0x0b and the row in +0x0d, show it again | Maestro | sure |
| `SCRL_005a` (10) | 2 | `DSHPAN_0f1a` (2), `DSHGLB_046c` | the unit/window word | **load the hardware scroll registers** (`SCR_SCREEN` 0038). It writes (pan y << 8 | pan x), unit + 0x23/+0x21, to the unit's scroll port (0x22 for unit 0, 0x24 for unit 1) and rewrites the control register. For unit 1, DED's, it also writes (visible rows − 1) to port 0x26 | Maestro | sure |
| `SCRL_0063` (11) | 6 | `DEPUBS` (5), `DSHGLB` (5) | far pointer to the result, item number | **read a system global item** (`SCR_MISC_MOD` 004d, items 0–8, otherwise −1). It returns a far pointer: 0 = the font table (`SCR_MGR` data 0; 6-byte entries: flags, far pointer to the font); 1 = the display-unit table (`SCR_SCREEN` data 0: 0x2d-byte unit records, then the scroll ports at 0x5a and the control ports at 0x5e); 2 = a word in the start-up module's data (+0x2e, read by `DEPUBS`); 3 and 4 = the bytes holding the unit and window that have the cursor (`SCR_MGR` copies them into replies to 0x21–0x25); 5 = the next byte (untraced); 6, 7, 8 = the buffers in `SYS_ABS_PTR`, of which 7 and 8 are the two page buffers (`DRAW_RECT`, `DISPLAY_WIRE`). DED stores 3–5 but never reads them | Maestro | sure (except 2, 5) |
| `SCRL_006c` (12) / `SCRL_0075` (13) | 4 each | `DSHOVR_0387` / `DSHOVR_056b` | far pointer to a message block (unit, window, far pointer to a buffer) | **save and restore the cells under an overlay** (`SCR_SCREEN` 06f2/062b, also requests 0x14/0x15). Each hides the cursor, then copies the rectangle from the screen into the buffer (`DRAW_AREA` 00c8) or back (`DRAW_AREA` 014f), and shows the cursor. `DSHOVR_0387` records an overlay (id, cell rectangle, size width × height × 2 + 0x15) in the view's overlay buffer, and `DSHOVR_056b` restores the records whose ids it is given, then marks them free (+2 = `FFFF`). Error `FEEC` when the restore fails | Maestro | sure |
| `SCRL_007e` (14) | 4 | `DSHPAN` 00c9:0768 | far pointer to a message block: +0x1c/+0x1e source x, y; +0x20/+0x22 destination x, y; +0x24/+0x26 width, height; +0x28 = 0 | **move a rectangle of cells** (`SCR_SCREEN` 07bc, also request 0x1d). A small pan (`FUN_00c9_0ab2`) moves the window's contents block by block, in an order that never overwrites a block not yet moved, and redraws only the uncovered strip. Error `FEEE` | Maestro | sure |
| `SCRL_0012` (2), `0036` (6), `003f` (7) | 6, 12, 12 | none | | not used by DED. Their handlers are `SCR_MISC_MOD` 0002 and `SCR_DISP_UTILITIES` 0889/0825; the pan handler calls the last two to compute its limits | Maestro | |

**Where this comes from.** The handlers are in Maestro II V4.05 (`MAESTRO2.SYS`, 26 October 1984), the operating
system on the boot floppy `DAISY_SY/OS_1`. `daisydisk.py` did not list it when this was
written (it does now), so it was put together by hand:
- **Directory:** block 0x10 holds the names `FLOPPY`, `SYSTEM`, `TEMP`, `USER`, `MAESTRO2.SYS` and `MON286.RAM`, and blocks 0x11–0x12 their records.
- **Reassembly:** the file is 339,135 bytes, made of twelve 8-block runs from block 0x17, then the runs listed in single-indirect block 0x77. Every one of its 3,629 records has a valid checksum.
- **Where it is kept:** `../Disk_Images/extracted/Daisy_bitpile__DAISY_SY__OS_1__BOOT_405/MAESTRO2.SYS`.

It is the same object format as DED, so `omf86.py` reads it: 272 segments, 165 modules.
- **Service dispatch.** INT 0xD0 services are dispatched through one table of far pointers in `FIX_STR`. A second
  table at `FIX_STR` 0x418 gives each library's starting byte offset in it, by AH: GIOL 0, SYSL 0x48, 0x134,
  0x190, 0x1bc, FILEL 0x278, 0x330, DBXL 0x33c, 0x390, MENUL 0x39c, SCRL 0x3c0, 0x3fc, 0x40c, 0x414.
  SCRL's 15 entries are, in order, `DRAW_AREA`, `FILL_AREA`, `SCR_MISC_MOD` 0002, `SCR_LINE_EDIT` 00ce/0114,
  `SCR_DISP_UTILITIES` 08ff/0889/0825, `SCR_SCREEN` 00ce, `SCR_LINE_EDIT` 01c8, `SCR_SCREEN` 0038,
  `SCR_MISC_MOD` 004d, and `SCR_SCREEN` 06f2/062b/07bc.
- **Display requests.** The screen manager's requests (the "Display messages" above) are a case on +0x10 in
  `SCR_SCREEN` (0e70, jump table at 0e83, codes 0–0x25), and several share handlers with SCRL.
- **The hardware**, per the video-controller diagnostic `VC286` on `DAISY_SY/DIAG286`:
  - two page buffers at D000 and E000;
  - three font buffers;
  - a colour table;
  - registers 0x20, 0x22, 0x24 and 0x26.

**What this means for an emulator.** SCRL is small:
- cell memory of 256 × 256 words, in two 64 KB segments;
- writing, clearing, moving, saving and restoring rectangles of cells;
- a software cursor per window: the saved cell and the cursor attribute;
- the pan offset per unit, written to the scroll port;
- the control register: the low nibble of the status byte, repeated in both nibbles.

The screen manager's layout code (`SCR_DISP_UTILITIES` 00bf) uses rows of 7 scan lines in graphics mode, 14 when
zoomed, and 15 in text mode (status bit `0x04`).

The pixels come from the fonts DED loads (message 0x71) and the colour map (0x73): each cell is drawn as its glyph's
8 × 8 bitmap in the planes `DELOAD` built, with ATTRIB bits 13/15 giving the colour column and bit 14 blink.
**Cell rows increase up the screen** (found November 2026 when the emulator first drew Maestro's menus):
- **The menus.** Each menu area's item list is a sorted symbol table, which reads in order only with row 0 at
  the bottom: `CHANGE`, `EXIT`, `NEXT` … `SAVE` from the top. The help pages read top-down only that way too.
- **The scroll register.** The hardware scroll register is loaded with the window's *top* row, y0 + visible rows
  − 1 (request 0x0c, unit +0x23).
- **DED's coordinates.** DED's schematic y grows with the row number.
- **The layout.** The console's prompt rows (0–8 in the emulator's stand-in for unit 0) are at the bottom of the
  screen, the menu rows above them, and DED's window, which starts at row 9 + *h*, above both. "Below the 9
  prompt rows and the *h* menu rows" in the descriptor notes therefore means lower row numbers, which are lower
  on the screen.

**In graphics mode only 7 × 7 of it is shown** (found November 2026 while rendering the emulator's cell memory,
`emu/render.py`). Across all 1024 glyphs DED loads, bitmap column 7 (bit 0) and row 7 hold 7 ink pixels out of about
12,000. The vertical flip maps row *r* to 6 − *r*. DED's 143 visible columns × 7 = 1001 pixels fit a 1024-pixel
screen, while × 8 would be 1144. Drawn 8 wide, the line font's horizontal lines come out dashed; drawn 7 wide, they
join up. The horizontal mirror is therefore *x* → 6 − *x*.

**In text mode all 8 columns are shown** (found December 2026): a text cell is 8 × 15 pixels. In DLS's waveform font
(`VLA.FONT`) the horizontal lines fill columns 0 to 7, so they join up only at 8 apart. The system font's letters use
columns 0 to 6, so the eighth is the blank between them. Drawn 7 apart, as the emulator first did, the letters touch.
This is worked out from the fonts; the display hardware's own setting has not been found.

## Display messages

Read from the code (November 2026). DED drives the screen by messages sent with `SYSL_0012` to the display port,
whose handle is at editor state + 0x52. The layout is the same for all of them:

```
+0x00 .. +0x0f   OS message header (written by SYSL_0009)
+0x10  word      request code
+0x18  word      reply status, written by the handler: 2 = done, 0x8000 and above = error
+0x1a  byte      display unit (editor state + 0x58; DEINIT sets 1)
+0x1b  byte      window number within the unit, from 0 (state + 0x59; DEINIT sets 0)
+0x1c ..         parameters, per request
```

A send returns once the request is done, with its status at +0x18. DED checks the status and reports
"Failure attempting to send message to display processor" (`FE69`/`-0x197`) or "Failure of a graphics primitive
call to the display processor" (`-0x198`).

**The graphics requests are served by DED's own code.** At start-up `DEIDSH_0002` sends request 0x1f with
(13, `DS:0000`, `DS:001A`): a table of 13 request codes in `DEIDSH`'s data and, beside it, 13 far pointers to
handlers in `DSHMGR`. No other DED code calls those handlers. So request 0x1f registers DED's display modules
(`DSH*`, which only call each other) as the server for these codes. Every handler takes the message, brackets
its work with `SYSL` 19/20, calls into `DSHGLB`/`DSHMOD` and writes the status at +0x18. The display manager,
the "display processor" of DED's messages, thus runs DED-supplied code for its drawing.

| Code | Sent by | Parameters (from +0x1c) | Handler (`DSHMGR`) | Meaning |
|---|---|---|---|---|
| 0x1f | `DEIDSH_0002` (start-up) | 13, table of codes, table of handlers | (OS) | register the handlers below |
| 0x26 | `DEIDSH_0114` | a 0x23-byte view definition (window from context + 0x11a–0x124), the output port, and mode words that depend on state bit 0 (8/−1/0x7f86/8/0x60 or 0x10/8/0x7fe6/0x10/8, apparently two display types) | 0002 → `DSHGLB_00f6` | define the view |
| 0x27 | `DEIDSH_021e` (page load, save, `DESING`) | DED's module table (context + 0x74), catalog/library pointers (+0x88), frame-table data (`DEFRTB`), or zeros | 0061 → `DSHGLB_050e` | attach the drawing's database: the display code reads DED's frames in memory |
| 0x28 | `DEIDSH_037f` (`DECLIB`, library change) | the same pointers | 00d3 → `DSHGLB_0636` | update those pointers |
| 0x29 | `DEIDSH_04af` | flag (0x80 = the list is the caller's), class mask (`0x7FFE`), count, far pointer to a list of frames | 0261 → `019a` → `DSHMOD_0bfd`/`0630` | draw these frames |
| 0x2a | `DEIDSH_05c3` | the same | 0398 → `02aa` → `DSHMOD_0b2c`/`04df` | erase these frames. Count −1 with no list and flag 0x80 redraws the whole view (`DSHMOD_094d`): `DEIDSH_06d7`, the plain screen redraw |
| 0x2b | `DEIDSH_0430` | far pointer to a reply buffer | 0116 → `DSHGLB_06a5` | read the view record (cursor, origin, scale; used throughout as `DEIDSH_0430`) |
| 0x2d | `DEIDSH_0711` (`DEPLOT`) | four words, a rectangle | 03e1 → `DSHGLB_08a6` | rasterize a region, for plotting |
| 0x2e | `DEIDSH_079f` (`DEPCOL`, VISIBILITY) | a VISIB class mask, e.g. `0x2000` | 0424 → `DSHGLB_09f3` | redraw the objects of that class |
| 0x2f | `DEIDSH_081b` (`DEZOOM`, `DECHNG`) | far pointer, word | 0467 → `DSHGLB_0a0e` | set zoom and view position |
| 0x30, 0x31 | `DEIDSH_08a0`, `09ba` (FIND) | as 0x29/0x2a, plus a word | 04aa → `019a`; 050b → `02aa` | draw and erase with an option bit (FIND's highlight) |
| 0x13, 0x23 | | | 015a → `DSHPAN` (00c9:122c) | pan |

**Screen-manager requests**, served by the OS itself (no handler in DED, except pan; see below). They use the
message buffer at context + 0x0a and are sent only by `DESCR1`, `DESCR2`, `DESING` and `DEKBDR`. Four of them are
named by DED's own error messages (`ERR_016` 272–276, "Failed to *zoom / grid / reverse-video / pan / position
cursor of* display unit (on keystroke replay)"), which fixes their meaning; the rest follow from how the replies
are used.

| Code | Sent by | Parameters (from +0x1c) | Reply | Meaning |
|---|---|---|---|---|
| 0x06 | `DESCR1_022b`, `DEKBDR_0002` | none | | **zoom** the display unit (a toggle; error 272) |
| 0x17 | `DESCR1_022b` | none | | **grid** on/off (toggle; error 273). `SCWRIT` 06a5 flips one pixel, row 3 bit 0x10 of plane 0, in the glyph that blank cells hold, so a dot appears in the middle of every empty cell. With DED's colour map it is red |
| 0x07 | `DESCR1_022b` | byte 5 | | **reverse video** (error 274). `SCR_SCREEN` 05a4: 0 display on, 1 off, 2 toggle; 3 reverse on, 4 off, 5 toggle. It sets the status bit and the unit's control port, so the colours are the hardware's work. The emulator shows each colour's complement, which is an assumption |
| 0x13 | `DESCR1_022b`, `0739`, `0a22` | byte 1, x, y | | **pan** the display unit to (x, y) (error 275). Also served by DED's own handler `DSHMGR_015a` → `DSHPAN`, which redraws |
| 0x24 | `FUN_0085_063a` (`DESCR1_0ab0`, `050b`, `05b1`) | byte 1, x, y; unit in +0x1a/+0x1b | | **position the cursor** (error 276). x, y are (grid position − view origin) / scale when the target unit is DED's own and its graphics are up, raw otherwise |
| 0x12 | `DESCR1_0002` | far pointer | x, y words | read the cursor position (with graphics up DED reads it from the view record instead, `DEIDSH_0430` +8/+10) |
| 0x1b | `DESCR1_00e2`, `0739` | far pointer | status byte, then words: pan x, pan y, window height, window width | read the display state. Status bits: see "The status byte" below |
| 0x21 | `DESCR1_040b` | far pointer | unit (+0x1a) and window (+0x1b), cursor x, y | which display unit and window hold the cursor, and where. `DEMENU`, `DEHELP` and `DEVALI` use it to tell whether the cursor is on DED's own unit (state +0x58/+0x59): the workstation can have more than one |
| 0x11 | `DESING_0002`, `DESCR1_0739` | far pointer | byte, then words: x extent, y extent, width, height | read the window size. `DESING` stores width/height at state +0x60/+0x5e, which is the sheet size of border `SS` ("screen size", `DEBORD` table type 1; `UU`, type 2, is the view window at +0x5a/+0x5c) |
| 0x0c | `DESING_0002`, `DESCR2_0002` | far pointer to a window descriptor in the sender's data | | **define the window**. See below |
| 0x01 | `FUN_0087_0200` (in `DESCR2_0002`), `HELPRT_0002` | byte 1 | | **open the text window for output**. See below |
| 0x1c | `DESCR2_0319` (`DEVALI`), `HELDSP_0018` (help) | byte `0xFF` | | **clear the text window** for a new page. See below |

**Saving and replaying the display state.** `DESCR1_00e2` saves the state (0x1b's status bits and pan, plus the
cursor from 0x12) into five words; `DESCR1_022b` replays it: zoom if bit `0x08`, grid if `0x10`, reverse video if
`0x01`, then pan, then position the cursor. Keystroke replay (`DEKSTR`, `DEMACR`, `DEGRPO`, `DECHNG`, `DEMENU`) and
returning from HELP use this, which is why the errors say "on keystroke replay". `DEKBDR` sends zoom itself when it
reads the single key byte `0xD9` (after `DEINPT_0002` has saved the cursor).

**Requests 0x1c and 0x01: the text window** (traced November 2026). Both are sent only for text windows, and
always to `SCR_REQUEST_MBOX`, the screen manager's mailbox: `HELDSP` and `HELPRT` look it up by that name with
`SYSL_0156`, and DED uses the port at editor state + 0x52.

- **0x1c with `0xFF` clears the window for a new page.** `HELDSP_0018` sends it every time help starts a new screen:
  - when help opens (`HELMAI` 00ec:0281);
  - before the main-menu heading (`HELDSP_0478`, which then writes "=========== MAIN MENU ...");
  - before an error page ("I have a problem displaying the item you just chose", `HELDSP` 00f4:1435);
  - when a page is full. `HELDSP` counts the lines it writes against a limit of 0x2B minus a configured margin
    (+0x1b1, 15 by default). When the count reaches the limit and the reader asks for more, it sends 0x1c and
    resets the count to 0 (00f4:0266).

  It is sent only when the output is a screen stream: `FUN_00f4_0002` checks for the type-3 stream descriptor.
  The unit is taken from that stream's message (+0x1a/+0x1b). VALIDATE (`FUN_00a3_122e`) sends the same request
  through `DESCR2_0319` each time it starts a report on `:SCREEN`, after `DESCR2_0002` has set up the window.
  `0xFF` is the only value DED ever passes, so it probably means "the whole window".
- **0x01 with 1 opens the new text window for output.** It is always sent right after 0x0c has defined a text
  window, and before the output stream is created:
  - `DESCR2_0002`: 0x0c, then +0x118 = `0xFF`, then 0x01 (`FUN_0087_0200`), then the stream (class 0x0b, 0x2a);
  - `HELPRT_0002`: 0x0c, then the stream, then 0x01.

  The graphics window (`DESING_0002`: 0x0c, then 0x11) never gets it, and nothing ever sends 0x01 with any other
  value or undoes it. A failure is reported as `FE68` (152, "Failure of a graphics primitive call to the display
  processor"). Windows are numbered from 0 (see "The sub-window count"), so the 1 is not a window number. It is
  more likely a count, matching the descriptor's one sub-window, or an on/off flag. Either way it opens the
  newly defined window for text. This is not proven: the request's handler is in the OS.

**The status byte** (traced November 2026). The screen manager keeps it per display unit at unit record + 0x0d,
starts it from window-descriptor byte 0d, and reports it in reply to 0x1b. DED reads it in three places:
- `DESCR1_0002` masks the reply with `0x1d`;
- `DEKSTR` records and replays it in the keystroke file;
- DED's own pan handler, `DSHPAN_122c`, tests bit `0x20`.

| Bit | Meaning | Evidence | Graphics `0x62` | Text `0x26` |
|---|---|---|---|---|
| `0x01` | **reverse video** | replayed with request 0x07 (error 274). The keystroke file writes it as `V` (`DEKSTR` 004f:009e), and `DEKSTR_0394` reads `V` back as `0x01` | 0 | 0 |
| `0x02` | **display on**. `SCRL_0048` clears it (flag 1) and sets it (flag 0); DED clears it while it moves cells during a pan | Maestro `SCR_SCREEN` 00ce | 1 | 1 |
| `0x04` | **text mode**: rows of 15 scan lines instead of 7 (`SCR_DISP_UTILITIES` 00bf/019e), which is the 15 : 7 ratio between the two windows' rows. DED treats it as "don't record the display state": when it is set, `DEKSTR` 004f:002e skips comparing the state with the copy at editor state + 0xa2, so no display record goes into the keystroke file. It is kept by the `0x1d` mask but never replayed | Maestro; `DEKSTR` 004f:0041 | 0 | 1 |
| `0x08` | **zoom** | replayed with request 0x06 (error 272); `Z` in the keystroke file | 0 | 0 |
| `0x10` | **grid** | replayed with request 0x17 (error 273); `G` in the keystroke file | 0 | 0 |
| `0x20` | **the window can be panned**. The screen manager's pan handler (`SCR_DISP_UTILITIES` 0b19) returns error 0x0a when it is clear. `DSHPAN_122c` (00c9:128d), DED's own handler for pan requests 0x13/0x23, refuses with `FEEF` instead. Both of DED's windows set it, and `DESCR1_0739` pans the text window too | Maestro; `DSHPAN` 00c9:1141 | 1 | 1 |
| `0x40` | **zoom allowed**. Request 0x06 (`SCR_DISP_UTILITIES` 0376) returns error 0x0b when it is clear. Otherwise `01c3` recomputes the visible columns and rows (+0x09/+0x0b, from the unzoomed copies at +0x1d/+0x1b) and re-centres the pan on the cursor. It then toggles `0x08` and reloads the scroll registers. Only the graphics window has it, so the text window cannot be zoomed | Maestro | 1 | 0 |
| `0x80` | not used by DED's windows | | 0 | 0 |

**Two consequences:**
- **In graphics mode the saved status is always 0.** With the drawing window up, `DESCR1_0002` takes the status from
  DED's own view record instead of the reply. `DSHGLB_06a5` fills that record with the constant `0x62`, and
  `0x62 & 0x1d` is 0. So saving and replaying (`DESCR1_00e2`/`022b`) restores zoom, grid and reverse video only
  for the text window. In graphics mode DED zooms with its own request 0x2f (`DEZOOM`).
- **`FEEF` is the screen manager's "window cannot scroll" code**, not one of DED's messages. In `ERR_016`, message
  17 is "Cannot allocate module buffer". Maestro returns `FEEF` from its line-edit requests (`SCR_LINE_EDIT`
  0943/09b0) when the window record's +0x08 (the descriptor's sub-window flag `0x20`, "scrolls") is clear. DED's
  pan handler reuses the same code for "this window cannot be panned".

**How the bits reach the hardware.** After every change, `SCR_SCREEN` 0002 writes the status byte's low nibble,
repeated in both halves of a byte, to the unit's control port: 0x20 for unit 0, 0x28 for unit 1. So `0x01` reverse
video, `0x02` display on, `0x04` text rows and `0x08` zoom are hardware controls. `0x10` grid, `0x20` pan allowed
and `0x40` zoom allowed are flags only the screen manager reads.

**Keeping a point in view.** `DESCR1_0739` checks whether a drawing point lies inside the window; if not it pans so
the point is centred, with the pan clamped to 0 … (extent − window), then positions the cursor on it. `0a22` pans to
a given position (`DECHNG`, `DEFINC` after a FIND), `0ab0` only moves the cursor.

**Two window layouts: graphics and text.** Context +0x118 says which is up: 0 = the drawing window (set by
`DESING_0002`); `0xFF` = a text window (set by `DESCR2_0002`). While it is `0xFF`, every `DEIDSH` drawing request
returns at once, and the cursor routines take their positions from the screen manager (0x12, 0x1b, 0x11, scale 1)
instead of the view record.

- `DESING_0002` (start-up, after HELP, after a report to the screen) sends 0x0c with its descriptor, sets +0x118 to 0,
  reads the size with 0x11, copies the view window from context +0x11a/+0x11c to state +0x5a/+0x5c and re-defines the
  view (`DEIDSH_02e7`).
- `DESCR2_0002` (`DEHELP`, and `DEVALI` when its output argument is `:SCREEN`, checked by `DESCR2_028a`) first
  detaches the drawing (`DEIDSH_021e` with `0xFF`), sends 0x0c with its own descriptor, sets +0x118 to `0xFF`, sends
  0x01, then creates a mailbox and a message (`SYSL_005a`, `SYSL_0009` class 0x0b code 0x2a) and hands back a
  15-byte descriptor (type 3) that `HELMAI` and the report writer use as an output stream; `GIOL_006c` closes it.
  - **Writing to it** (December 2026, `GIO_READ_WRITE` 05b0 and 0477). `GIO_WRITE` looks at the type byte. For type 3 it
    splits the text at each CR and sends every piece to the screen manager in the stream's own message: +0x1f 0 (stay on the
    line) or 2 (end it), +0x20 the column, +0x24 the length, +0x26 the text. The stream holds the reply mailbox at +7, the
    column at +9 and the message's pointer at +0x0b. A line is cut at 110 characters. `maestro.write_window` does the same,
    and with it DED's HELP works.

The two window descriptors (28 bytes each, 00–1b, at offset 0 of `DESING`'s and `DESCR2`'s data; `HELPRT` builds
a third at its DS:0053–006E):

```
offset        03    05    07    09    0b    0d    0f:11        17    19    1b
DESING  01 00 0009  0100  00f7  008f  0064  0162  0013:seg   00f7  0100  02
DESCR2  01 00 0009  006e  00f7  006e  002e  0126  0013:seg   0064  006e  20
```

The descriptor is read only by the OS, so DED's code fixes the fields it computes or reads back, not the rest.
Four pieces of evidence:

1. **The menu arithmetic.** Before sending, `DESING` and `DESCR2` add the configured `MAX_MENU_HEIGHT` *h*
   (`DECNFG_0239`) to word 03 and subtract it from word 07; the originals are restored afterwards.
2. **`HELPRT_0002` builds the text descriptor field by field** (at its `DS:0053`) instead of copying it:
   03 = *h* + 9, 07 = 0xF7 − *h*, 17 = (0xF7 − *h*)/2, 0b = 0x2E (− *h* when the menu is up), with 05, 09 and 19 = 0x6E,
   0d = 0x26, 0e = 1, 1b = 0x20, the far pointer at 0f set to its own 0x66 (= descriptor + 0x13), and 13/15 = 0.
   So 03 + 07 is always 256: 03 is the window's offset from one screen edge and 07 its height, on a 256-unit axis,
   and the menu takes *h* more off that edge. A 1983 photograph of a Logician running DED shows the prompt lines
   (`CURRENT CONTEXT: ...`, DED's version and the date) *below* the drawing, under a dashed line. So the edge is
   probably the bottom, with y counting upwards. But the prompt there fills about 15% of the height, not 9/256, so
   either the units are not what this assumes or that 1983 build laid the screen out differently.
3. **The read-back.** `DESING` reads the window back with 0x11 into a buffer laid out like the descriptor (byte, then
   words at +1, +3, +5, +7), and stores +5 and +7 as the `SS` ("screen size") border. `DEBORD`'s table lists width
   before height (`AA` = 79 × 61 grid units, i.e. 7.9 × 6.1 in), and +5 goes to the width slot. So **05 = width and
   07 = height**. This rests on the reply having the descriptor's layout, which is not proven. The photograph shows
   a landscape screen, so the 256 × 256 window units cannot both be the same physical size. Either the vertical units
   are larger, or the reply's +5/+7 are not the descriptor's width and height.
4. **The second rectangle.** The far pointer at 0f points to offset 0x13 inside the descriptor. There, 17 tracks
   07 (`DESING` subtracts *h* from both) and 19 equals 05, so 13–19 is a second rectangle: origin (0, 0),
   height 17, width 19. In the graphics window it is the same size as the window. In the text window its height is
   half the window's (`DESCR2_0002` and `HELPRT` both compute `07/2`), so it is probably the window's buffer or page
   rather than its outline.
5. **The OS's display-unit record has the descriptor's 09, 0b and 0d at the same offsets** (traced November 2026).
   In graphics mode DED's own display code (`DSH*`) acts for the screen manager. It reads the OS's tables through
   system global item 1 (`SCRL_0063`): one 0x2d-byte record per display unit, and through its far pointer at +0x17
   a list of 0x25-byte window records. A window record is (x, y, width, height) in character cells, plus a cursor at
   +0x0b/+0x0d. `SCRL_0009` clears exactly that rectangle in `DSHGLB_046c`. DED reads the unit record like this:
   - **+0x09 is the number of visible columns** and **+0x0b the number of visible rows**. `DSHPAN` 00c9:016d
     converts x with +0x09, +0x29 and +0x2b and y with +0x0b, +0x25 and +0x27. `DSHGLB_06a5` copies +0x0b and +0x09
     into the view record as the window height and width, and `DESCR1_0739` uses them as the window size when it
     clamps the pan (pan ≤ extent − window). In text mode the same values come from the 0x1b reply.
   - **+0x0d is the status byte.** `DSHPAN` 00c9:010a answers with `+0x0d & 0x1d`: the bits of request 0x1b
     (0x01 reverse video, 0x08 zoom, 0x10 grid).
   - **The view record repeats 0d.** `DSHGLB_06a5` writes the constant `0x62` (00cd:07cb) into the view-record
     word that `DESCR1_0002` reads as the status byte. That is the graphics descriptor's byte 0d.
6. **Maestro's own handler settles the rest** (`SCR_SCREEN` 012b, request 0x0c; added November 2026). It checks
   the descriptor against limits in `SCR_SCREEN`'s data and fails with `FEF4` if any is exceeded:
   - byte 00 ≤ 1;
   - 01 and 03 ≤ 255;
   - 05 and 07 ≤ 256;
   - 09 ≤ 143 and 0b ≤ 118;
   - 0e between 1 and 254;
   - the pointer at 0f not null.

   It then copies bytes 00–12 **verbatim into the unit record**, which is why the unit record has 09, 0b and 0d at
   the same offsets. It allocates 0x33 bytes per sub-window: a copy of its 9-byte entry, a 0x25-byte window record
   and 5 bytes. It points unit + 0x0f at the copied entries, + 0x17 at the window records and + 0x13 at the
   5-byte areas, and sets:
   - unit + 0x1f = (03 << 8) + 01;
   - the pan (+0x21 = 01 + entry x; +0x23 = 03 + entry y + 0b − 1);
   - unit + 0x1b = 0b and + 0x1d = 09, the unzoomed sizes that zooming restores.

   For each entry it fills a window record:

   | Window record | Comes from |
   |---|---|
   | +0x00 / +0x02 | origin: descriptor 01/03 + entry x/y |
   | +0x09 | (row << 8) + column |
   | +0x04 | width: entry +6 |
   | +0x06 | height: entry +4 |
   | +0x0b / +0x0d | cursor, top-left (bottom-left with flag `0x80`) |
   | +0x0f | the cell saved under the cursor, 0 |
   | +0x11 | the cursor attribute, `0x6000` |
   | +0x15 | entry flags & `0x1e` |
   | +0x08 | `0xFF` if flag `0x20` |

   **The entry's last byte (descriptor 1b) is its flags byte**:
   - `0x02`: show a software cursor in this window (`SCRL_001b`/`0024`);
   - `0x20`: the window scrolls. Line edits that run off it scroll it instead of ringing the bell or failing with
     `FEEF`;
   - `0x40`: keep the cursor, position and saved cell, of the previous window definition;
   - `0x80`: start the cursor at the bottom.

   The graphics window's `02` gives it a cursor. The text window's `0x20` makes it scroll, with no cursor.
   Corrected November 2026: 1b was read as a fill character because the text window's value is a space. Window
   record +0x0f is the cell saved under the cursor, and `DSHGLB_046c` sets it to the blank after clearing the
   window so that hiding the cursor restores a blank.

| Offset | Graphics (`DESING`) | Text (`DESCR2`, `HELPRT`) | Field |
|---|---|---|---|
| 00 | 01 | 01 | **type or mode byte**, at most 1 (Maestro's check). It is copied to unit + 0x00. The output-stream descriptor that `HELPRT` returns has 3 there, but that is a different structure. What 0 would mean is not traced |
| 01 | 0 | 0 | **x of the window's origin** (column); DED never changes it |
| 03 | 9 + *h* | 9 + *h* | **y of the window's origin**: below the 9 prompt rows and the *h* menu rows, counted from the prompt edge |
| 05 | 256 | 110 | **width** (columns) |
| 07 | 247 − *h* | 247 − *h* | **height** (rows) |
| 09 | 143 | 110 | **visible columns** (unit record +0x09) |
| 0b | 100 − ⌈15*h*/7⌉ if the menu is up | 46 − *h* if the menu is up | **visible rows** (unit record +0x0b). It shrinks only while the menu is shown; 03 and 07 always leave room for it |
| 0d | `0x62` | `0x26` | **status / mode byte** (unit record +0x0d), the byte request 0x1b reports. Both windows can be panned (`0x20`) and start with reverse video, zoom and grid off. Both have the display on (`0x02`). Only the text window has `0x04` (text mode, 15-line rows), and only the graphics window has `0x40` (zoom allowed); see "The status byte" |
| 0e | 1 | 1 | **number of sub-windows** in the list at 0f (see "The sub-window count" below) |
| 0f | far pointer → descriptor + 0x13 | the same | **the sub-window list** |
| 13, 15 | 0, 0 | 0, 0 | sub-window origin, relative to 01/03 |
| 17 | 247 − *h* | (247 − *h*)/2 | sub-window height (window record +0x06) |
| 19 | 256 | 110 | sub-window width (window record +0x04) |
| 1b | 02 | 0x20 | **sub-window flags**: `0x02` software cursor, `0x20` scrolls, `0x40` keep the old cursor, `0x80` cursor starts at the bottom. Corrected November 2026: this said "fill character" |

**The sub-window count** (traced November 2026). Four pieces of evidence make 0e the number of entries in the
list at 0f:
1. **The descriptor holds exactly one entry.** The header is 0x13 bytes, and one 9-byte entry follows (x, y,
   height, width, flags, at 13–1b). That makes the 28 bytes: `HELPRT` builds exactly this, 0x13 + 1 × 9.
   With 0e = 2 the descriptor would need a second entry, and there is none.
2. **The OS keeps a list of windows per unit, and requests pick one by number.** DED's handler for request 0x26
   (`DSHMGR` 00bb:0002, disassembled from the raw segment because Ghidra's export lacks it) passes message byte
   +0x1a as the unit and +0x1b as the window number to `DSHGLB_00f6`. That function takes the unit's 0x2d-byte
   record (unit × 0x2d), follows its far pointer at +0x17, and takes window record number +0x1b (× 0x25): the
   rectangle that `DSHGLB_046c` clears and fills. `DSHPAN_122c` likewise checks both bytes of a pan request against
   the view's unit and window.
3. **DED only ever uses window 0.**
   - `DEINIT` (0049:0364) sets editor state + 0x58 = 1 and + 0x59 = 0, and every request copies them into
     +0x1a/+0x1b.
   - The text-output streams hard-code the same pair: `DESCR2_0002` writes +0x1a = 1, +0x1b = 0, and `HELMAI`
     calls `HELPRT` with unit 1, window 0.
   - Request 0x21's reply returns both bytes, and `DEMENU`, `DEHELP` and `DEVALI` compare both with + 0x58/+ 0x59
     to tell whether the cursor is in DED's own window.

   Window 0 is the descriptor's first and only entry.
4. **0e is 1 in every descriptor:** `DESING`'s, `DESCR2`'s, and the one `HELPRT` builds (it writes the literal
   1 at 0e, DS:0061).

So a descriptor declares a list of 0e sub-windows. The OS turns each entry into a 0x25-byte window record, and
requests address one with byte +0x1b, counting from 0. DED's windows each have one, so DED always addresses
window 0. This also bears on request 0x01's byte: its value 1 is a count or a 1-based number, not the window's
0-based number. Maestro's handler (point 6 above) confirms all of this: it requires 1 ≤ 0e ≤ 254, copies 0e
entries of 9 bytes, and swaps each entry's height and width into the record's width-then-height order.

**The two units.** 03 and 07 lose exactly *h* for an *h*-line menu in both windows. 0b loses *h* in the text window
but ⌈15*h*/7⌉ in the graphics window. So a graphics row is 7/15 of a menu (text) row, and the two windows cover
the same height: 100 graphics rows × 7 ≈ 46 text rows × 15 (700 against 690). On that scale, 143 graphics columns
also make the graphics window landscape, which fits the photograph. The order inside the sub-window entry
(height before width) differs from the OS's window record (width before height). So the OS rewrites the entry
rather than copying it.

The same two descriptors, byte for byte, are in every DED, CED, DLS and DTV on the release disks where they
appear (the 4.4.1 and 4.05.10 builds; the DNIX 5.01 builds create their windows differently: "Creating graphic
window..."), so comparing programs adds nothing. The menu window itself is drawn by `MBASRV` through `MENUL`, whose
code is in the OS, not in DED. Maestro's code, read in November 2026, settles the status bits and the descriptor (see "The status byte" and
point 6 above). Still open: what 00 = 0 would mean, and status bit `0x80`, which neither window uses.

**Other servers.** `DEPLOT` sends request 3 to a second mailbox (+0x50), the rasterizer ("Check the above
rasterizer error for the cause of failure"). `DELOAD` (0x6a, 0x71) and `DECOLR` (0x73) send messages of class
0x0f, apparently to a system server: loading and the colour table. `HELPRT` sends its own (0x0b, 0x0c, 0x01). `DELOAD_03b3`'s 0x71 loads a graphic font (+0x1c font 1–4, +0x1d mode). `DECOLR`'s 0x73 is the colour map: 16 (pixel value, 3-3-2 RGB) pairs; see
`README.md`, "The colour table".

**What this means for running DED.** The drawing itself is done by DED's own `DSH` code; the OS only routes the
requests to it. An emulator can therefore call DED's registered handlers for codes 0x26–0x31 and implement only
the screen-manager requests, the character-cell output (`SCRL`) and the cursor. The screen manager is small: a
window (0x0c, 0x11), the cursor (0x12, 0x21, 0x24), the display state (0x1b) and the unit's own view functions
(zoom 0x06, grid 0x17, reverse video 0x07, pan 0x13, which must also call DED's pan handler), plus, for the text window,
0x01 (open it for output) and 0x1c (clear it for a new page). The display hardware itself appears only at `SCRL`.

## Memory: real mode, and how DED reads a drawing (November 2026)

Found by loading the AMY top sheet into DED in the emulator (`emu/`).
- **Maestro runs DED in 8086 real mode.** A segment value is a paragraph. Maestro's pointer arithmetic proves it:
  `UTARI2` 003a adds a 32-bit amount to a far pointer by forming segment × 16 + offset and splitting it back into
  (linear >> 4, linear & 0xF).
- **DED and Maestro are relocated by paragraph.** Both are OMF-86 modules whose fixups are all segment-base
  fixups: DED 6,376, Maestro 4,774, all loc 2, frame 5, target 0.
- **DED reads a drawing into consecutive allocations and treats them as one area.**
  - It reads the 512-byte header at 0, the catalog after it, and 4,096 bytes at 1024.
  - The modules follow in 6,144-byte blocks from file offset 4290, each into its own `SYS_CREATE_SEGMENT` block,
    allocated one after another.
  - The frame walker (`DEFI10`) then steps from record to record by each record's size from the first block's
    segment, across the block boundaries. So Maestro's allocator must give exactly the paragraphs asked for, with
    no header or gap between neighbours. A 16-byte gap left DED walking into empty memory, looping forever on a
    zero-sized record.
  - The shadow file (`n.SHAD`, made by `DBX_OPEN_RELATIVE`) is sized with `FILE_EXPAND` to the end of the last
    block (35,010 bytes for the AMY top sheet).
- **The AMY copies must be repaired first.** They carry the text-mode transfer damage, CR LF after every 124 bytes
  (`../../Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings/README.md`, "The transfer damage"). Unrepaired, they send DED into the same loop.
  Repaired (`dwgrender.unwrap`), the top sheet loads in under a second of emulated time and DED says `OLD PAGE:`.

## Panning and zooming (November 2026)

Found by viewing the AMY top sheet in the emulator.
- **The display shows the cell memory through the scroll registers.** Each unit's pan position (unit record
  +0x21 = left column, +0x23 = top row) is loaded into its scroll port (`SCRL_005a`, `SCR_SCREEN` 0038). The 256 × 256
  cells wrap both ways. DED pans by moving that position, moving the cells it can keep and drawing only the strip
  that comes into view (`DSHPAN` 0dcd/0f1a). A view is therefore the window's visible columns × rows read from
  the pan position, not from the window's origin.
- **Pan requests.** DED registers `DSHPAN_122c` for 0x13 (its own) and 0x23 (the screen manager's, from the
  PAN/CTRL key). Message +0x1c selects the kind (`DSHPAN` 016d):
  - 0 or 3: step in direction +0x1d by +0x1e × the view's step (context +0x18). The directions run 0 up,
    1 up-right, 2 right, 3 down-right, 4 down, 5 down-left, 6 left, 7 up-left;
  - 1: an absolute pan position (+0x1d, +0x1f);
  - 4: centre on a drawing point.
- **Who sends 0x23.** The console, for PAN/CTRL and an arrow (`DISPLAY_INTERFACE` 0ea6). `SCR_MGR` 03f2–041c receives 0x21, 0x22, 0x23 and 0x25 on
  the screen manager's mailbox and fills in +0x1a/+0x1b with the unit and window that hold the cursor
  (`SCR_MGR_DATA` 0x35e/0x35f) before passing the message to the window's owner. (These notes used to
  say that the cursor driver sends it when the cursor is pushed past the visible edge. It does not: see "The keyboard,
  from key to program".)
  - In the emulator one step is one cell: `+0x1e` = 1 moves the scroll position (unit +0x21/+0x23) by one.
  - DED's pan also moves the cursor cell by the same amount, so the cursor keeps its place on the screen.
  - The edge is the visible part of the window: scroll position and unit +0x09/+0x0b, 143 × 100 on DED's unit. It
    is not the window record's 256 × 237 cells.
  - **DED keeps the whole window drawn, not just the visible part** (found December 2026). After loads, edits, pans and
    zooms the 256 × 237 cells are the same whatever the visible size. A pan inside the window only moves the scroll
    position. The emulator's full screen uses this (`maestro.fit_screen`): it raises the visible size in the unit record
    (+0x09/+0x0b and their unzoomed copies +0x1d/+0x1b), and DED's and Maestro's code follow. Maestro's menu code works
    from its own row counts (98, or 78 beside DED's menu), so request 0x6f gets the extra rows added back.
  - Only the emulator's scripted moves (`{right 10}`, and the film) go on past that edge by panning. That is a
    convenience, not the workstation's behaviour.
- **The ZOOM key (0xd9) does two different things.**
  - *With nothing typed* `DEKBDR` sends request 0x06, Maestro's hardware zoom (`SCR_DISP_UTILITIES` 0376). It
    halves the visible columns and rows (143 × 100 → 71 × 50), toggles status bit `0x08`, and the display shows
    each cell twice as large.
  - *With a number typed before it* `DEINPT` calls `DEZOOM_012a`, which reads the number (`UTNTX1`) as the new
    scale, in grid units per cell, and sends request 0x2f (`DEIDSH_081b`, set zoom and view position). DED then
    redraws the whole view at that scale and calls `SCRL_002d` (`SCR_PAN`, Maestro's own pan) so the scroll
    registers follow.
  - On the AMY top sheet `2` ZOOM fits the whole sheet in the window and `3` ZOOM leaves room around it. At these
    scales DED draws blocks, connectors, wires and junctions but leaves out the text.

## Saving a drawing (November 2026)

Found by saving pages in the emulator.
- **SAVE takes a second RETURN.** The first ends the command word and shows `>>`; the second executes it.
- **With nothing changed** DED prints `NOTHING CHANGED, SO NOTHING WAS SAVED` and does not touch the file.
- **The steps of a save:**
  1. DED erases the shadow file `n.SHAD`, then reopens the page `n.DRAW`.
  2. It gets the date (below).
  3. It writes the page: the drawing is first written as an empty file of 512 bytes (`FILE_EXPAND`). Then come
     the catalog at 512, the 3266 bytes at 1024 (a loaded sheet) and each 6144-byte block from 4290. The
     512-byte header goes last, at 0.
  4. It cuts the file to its length (`FILE_TRUNCATE`), recreates `n.SHAD`, and prints `SAVED  <path>`.
  - A new page with one wire is 6656 bytes: a header plus one 6144-byte block at 512.
  - A loaded sheet's last block is cut to its used length. DED saves the AMY top sheet and XROM sheets 1, 2 and 4
    at exactly their repaired sizes: 35010, 76304, 46056 and 60012 bytes. (The 2 bytes more that the repair gave
    before were the transfer's final CR LF, which `dwgrender.unwrap` now drops.)
  - XROM sheet 3 comes back 2163 bytes shorter (145805 bytes), with its frames laid out again. Every drawable
    record is still there byte for byte; only the layout and the free space changed.
- **`MTOSL_001b`, the date and time** (AH 11, AL 3), is called by Maestro's `UTTIME` (segment 271).
  - Its arguments are a status word, a text buffer and 0. A status with bits `0xC0` set is a failure.
  - The text is `DD-MMM-YYYY HH:MM`, the layout of `UTTIME`'s template `01-JAN-1900 00:00`. The month is matched
    against `JAN`…`DEC`, and the day, year, hour and minute are read at +0, +7, +0x0C and +0x0F.
- **`FILE_READ`'s end-of-file flag means the read came back short.** A read that ends exactly at the end of the file
  does not set it. DED reads a page back in exactly the pieces it wrote. It reports `Encountered end-of-file while
  reading file` (0xFEE4) if the flag is set after the last block, so a page it saved itself could not be reopened
  otherwise.
- **Checked:**
  - a saved new page and an edited AMY top sheet both reopen in DED;
  - the separate decoder (`../../Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings/dwgrender.py`) reads the edited sheet as the original plus the new
    wire: 167 wires, with the same texts, parts, blocks and symbols.
  - XROM sheets 1–4 each load, draw whole at scale 2 (`2` ZOOM), and an unchanged SAVE leaves the file identical.
    An added wire saves, and the page reopens. Every original drawable record survives unchanged on all four, and
    the save adds exactly two records, the wire and a text.

## Calls found while tracing DEFINE (November 2026)

- **`FILE_RENAME` (`FILEL_00ea`) takes (new name, path, context).** The new name is a length-prefixed name, not a
  path, and the file keeps its directory. Three callers show it:
  - `DEINIT` renames the keystroke file with `0b "DED_KEY.BAK"`;
  - Maestro's save renames `n.DRAW` to `n.BAK`;
  - `DEBLKU_03d5` renames a block's directory, passing the name part (+5) of the new block's path structure.
- **`FILE_NAME_STATUS` (`FILEL_00f3`)** fills a 16-byte status:
  - +2 bit 0x8000 marks a directory;
  - +0x0C/+0x0E hold the size, which for a directory is 0 when it is empty.

  `DEBLKU_00d1` reads it as: not found 0xFE86, found but not a directory 0xFE85 ("Directory name is already
  used"), an empty directory 0xFE84, a directory with entries 0xFE83.
- **`GIO_READ_TRANSLATE` can start from preloaded text.** w5 is the number of characters already in the buffer
  and w6 the cursor position in them (DEKBDR 08fb, from `0766`). Maestro's console line editor shows the text, and
  the read returns the whole edited line. DED uses this for DEFINE's fetched text.
- **`SYM_VERIFY_FILE_NAME` (AH 2, AL 6, `SYMLOD` 010c)** checks a name's characters (`SYMLOD` 007c) and length: at
  most 10 characters, or up to 10 before a dot and up to 4 after it. It returns 0xFF if the name is valid. It is pure
  code, so the emulator runs it natively. `DEBLKU` calls it when a block is renamed.

## The command shell (December 2026)

Maestro's command interpreter, `CMD_MAIN` in `MAESTRO2.SYS`, runs in `emu/shell.py`. What was found on the way:

- **Start.** `CMD_MAIN` is a task. It gets its parameter object from `SYS_GET_PARAMETER_OBJECT_PTR` (kind 0), builds the job context
  (0759) and asks for `USER:` and `PASSWORD:`. At start-up it runs `DRU`, the disk checker, which reads the raw disk; the
  emulator skips that run.
- **Launching.** `EXEC_CREATE_LOADABLE_JOB` (EXINFC 01ff) takes the job context, a name and a path;
  `EXEC_WAIT_LOADABLE_JOB` gives back the status passed to `EXEC_TERMINATE_JOB` and a flag (set by
  `CMD_SET_CONTEXT_FLAG`) that tells the shell to adopt the program's directory. The emulator loads each program into a
  memory and CPU of its own and copies the context.
- **One handle, several places.** The current directory's open handle stands both in the directory context and in
  the ports that use it. `CMD_GET_FULL_FILE_DSC` (CMD_ACCESS 06af) recognises a path in the current directory by
  comparing the two, so a copied context must keep them equal.
- **The directory record** is 120 bytes: +0x08 owner, +0x0a group, +0x0b allocation factor, +0x0e type and mask, +0x10
  day, month, year − 1900, +0x14 hour, minute, +0x16 `FFFF` for a file or a directory's number of chunks, +0x18 size
  (u32), +0x1c block pointers, +0x54 a label of 0x24 bytes. `FILE_STATUS` gives the open flag, the allocation factor and
  +0x0e to +0x1b. Mask bits: owner erase 0x800, write 0x400, read 0x200, then the same for group and world in the next two
  digits; 0x8000 marks a directory. `emu/attributes.tsv` holds these values for all files of the floppy images
  (`emu/tools/make_attributes.py`).
- **File error codes.** A lookup that fails gives `FEDB`; opening, erasing or renaming a missing file gives `FED5`, and a
  missing directory `FED6`. The difference matters: DBX_INITIATE (DBXMAI 1180) makes a new file only for the last two.
  `FED4` is a name conflict, `FED1` a directory that is not empty, `FEF6` protection.
- **Error messages.** `SYS_CHECK_EXCEPTION` (SYS_EXCEPTION_HDLR 003d) takes the message number from the *code*,
  −code − 0x100, and overwrites the number the caller passed. For SIFT, SOM, DANCE and DRINK the caller's number is one higher. Until
  December 2026 `run.py` logged that one, so messages quoted from older logs of these programs are the next in the list.
- **Library 12** is gone from Maestro 4.05. The 1983 DANCE calls its number 1 (our name `NETL_0009`) once, at the end of the
  display start-up (DEPUBS 00c1), with a pointer to a word. `run.py` writes 0 there.
- **"MAESTRO V3.0".** The 1983 DTV carries this text as data for the fixed address 0:BFFE. It has none of the `INT 0xD0` stubs of
  the later programs. It was linked with Maestro 3.0 itself: 112 far calls go straight to 42 fixed addresses in that system, from
  0800:002A to 44EA:0203, without fixups. Maestro 3.0 is on none of the disks, so each routine was worked out from what DTV
  passes and what it does with the result. Most take the same arguments, in the same order, as a service of 4.05
  (36F4:0167 is `FILE_READ`, 2212:000A `CMD_GET_PORT`, 3633:03D3 `GIO_WRITE`). Some have no number in 4.05, or were not matched to one: numbers to text
  and back (3966), 32-bit multiply and divide (3EF9, in registers), the date (3A21). `emu/maestro3.py` has the whole table;
  `image.py` turns the calls to stubs, which are trapped there. 0800:002A gives ten bytes about the machine: DTV wants 5 in
  byte 6, or else a file named by `$DTV_CONTROL_REF$` with "URSA MINOR" in it, and the emulator gives 5. The other way, with
  that file, is not tested.
- **`SCAN` is empty.** The shell's table sends it to `FUNCS_LBGR`, where its procedure returns at once. `INV` lists
  directories.
- **Screen request 0x66** (SCR_MGR 00a1) chooses a display mode, the number at +0x1c, 0 to 4, from a table of 19-byte
  entries at SCR_MGR's data 0x392. Modes 1 and 3 are text, 110 × 46 cells; modes 2 and 4 are graphics, 143 × 100. TEC asks
  for 3.
- **Transfers in the background.** `FILE_START_READ` and `FILE_START_WRITE` begin one, the `POLL` calls finish it. A context
  has one at a time: a start while one is pending gives `FECD`, `FILE_POLL_READ` with none pending `FECC`,
  `FILE_POLL_WRITE` `FECB`, and these leave the outputs alone. TEC reads and writes its file this way.
- **Where a console read ends.** `GIO_READ_TRANSLATE` returns at a key its table flags 0x81, or when the buffer is full. DLS
  and DTA rely on it: they take what they get as the whole line. DED and CED (mode 0xFFFE) collect shorter reads
  themselves. The emulator used to return whatever had been typed so far, which only showed when DLS was typed to by
  hand: `GET F` was taken for a command. The mode word's bit 3 echoes the keys; 0 is the usual mode, which echoes. TEC
  passes 6 for keys typed into the text, which it draws itself.
- **Output to a port** (`TO`, `APPEND`). Byte +1 of a port descriptor says how the port is opened: 1 read, 2 write, 3 add to
  the end.
- **`%SUBMIT`** is not a command of the shell. The line reader looks for the word, followed by a blank, at the start of any
  line it reads (SUBMIT_CODE, segment 205, 0b27). It replaces `%0` to `%9` by the options in brackets, or by nothing
  (060a), and the file becomes the input. Files nest 16 deep (002d), and the break key drops them all (0892). The messages are
  subsystem 44's. Maestro reads a temporary copy; the emulator puts the text straight into the console's input.
- **CTRL Z in a submit file** gives the input to the keyboard, until CTRL Z is typed there. The emulator does this because
  Daisy's files say so (`PROF_FIX`: "TO CONTINUE TYPE: <CTRL>Z"; the release letter on the demos). The code that does it in
  Maestro was not found.
- **The end of typed text.** A read whose last character is `05` (PAN/CTRL E) returns the end-of-file code 0x101
  (GIO_TRANSLATE 0730). That is how `TYPE TO F` knows that the text is finished.
- **The shell's own current directory** has no job context to stand in. `CMD_ACCESS`'s data (segment 112) +0x49 leads to it
  through two far pointers; the path is at +0x40 there.
- **Not emulated:** `FILE_MOUNT` and `FILE_DISMOUNT`, raw disk
  access.

## What this means

- **Drawing goes to a separate display processor.** DED sends it messages through OS mailboxes (`SYSL_0009`,
  `0012`), and character cells go through `SCRL`. This matches the release letter's "display processor" and the
  font-graphics display.
- **The drawing file is an OS database** (DBXL), opened, updated and saved through it. That is why the file is
  DED's in-memory structure stored as it is.
- **An emulator for DED** would need the 105 entries DED uses, not all 259. Most of the work is in the file,
  profile, database, memory, message and port calls identified above. The display protocol is decoded under
  "Display messages": its drawing requests are served by DED's own code, so only the screen manager, `SCRL` and
  the cursor need writing.
