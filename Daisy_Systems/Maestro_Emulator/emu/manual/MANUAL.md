# DED on the emulator: user manual

DED is the schematic editor (Design Entry, "Drawing EDitor") of Daisy Systems' Logician workstations. This
manual covers DED V4.10.01 as shipped on Daisy's 4.05.10 release disks (May 1985), running on a PC under the
emulator in `Daisy_Systems/Maestro_Emulator/emu`. The emulator runs DED's original program code. It does not reimplement DED. It
stands in for the workstation's processor, its operating system (Maestro) and its display. So what DED does here,
including its bugs, is what it did on the Logician, apart from the gaps listed in
[Limitations](#14-limitations-of-the-emulator).

The screenshots were taken with the emulator itself (`tools/manual_shots.py`), from the key sequences given with
them.

## Contents

1. [What you need](#1-what-you-need)
2. [Starting DED](#2-starting-ded)
3. [The screen](#3-the-screen)
4. [The disk folder](#4-the-disk-folder)
5. [Keyboard and mouse](#5-keyboard-and-mouse)
6. [How DED reads what you type](#6-how-ded-reads-what-you-type)
7. [Tutorial: a first page](#7-tutorial-a-first-page)
8. [Editing what is on the page](#8-editing-what-is-on-the-page)
9. [Parts, blocks, buses, parameters and notes](#9-parts-blocks-buses-parameters-and-notes)
10. [Opening, viewing and saving drawings](#10-opening-viewing-and-saving-drawings)
11. [Information: INFORM and VALIDATE](#11-information-inform-and-validate)
12. [Soft keys and macros](#12-soft-keys-and-macros)
13. [Scripted and headless use](#13-scripted-and-headless-use)
14. [Limitations of the emulator](#14-limitations-of-the-emulator)
15. [Known DED bugs, and the fix](#15-known-ded-bugs-and-the-fix)
16. [Troubleshooting](#16-troubleshooting)
17. [Command reference](#17-command-reference)
18. [Maestro: the command shell](#18-maestro-the-command-shell)

---

## 1. What you need

**Software** (the versions it was built and tested with):

| | Version | Notes |
|---|---|---|
| Python | 3.14 | `tkinter` (Tk 9.0) is needed for the live window |
| unicorn | 2.1.4 | the x86 processor emulation |
| capstone | 5.0.7 | disassembler, used when the emulator sets itself up |
| Pillow | 13.0 | drawing the screen |

Install the last three with `pip install unicorn capstone pillow`.

The emulator is run with `python -I`, which leaves out the user's site-packages. The scripts add that folder
themselves, so packages installed with `pip install --user` are found.

**Files.** Nothing has to be copied: the emulator loads DED and Maestro from the release-disk extracts in the
archive:

- DED: `Daisy_Systems/Disk_Images/extracted/Daisy_bitpile__DAISY1__DESENG09/SYSTEM/COMMANDS.EMO/DED`
- Maestro: `.../extracted/Daisy_bitpile__DAISY_SY__OS_1__BOOT_405/MAESTRO2.SYS`

Everything DED reads and writes while it runs is in the disk folder, `emu/root` (section 4).

## 2. Starting DED

From `Daisy_Systems/Maestro_Emulator/emu`:

```
python live.py
```

DED starts and waits at its first prompt, `NEW PAGE:`. Press **Enter** to open page 1 of the current directory.
It is a new page if `1.DRAW` does not exist yet, an existing one ("OLD PAGE") if it does.

Options:

| Option | Effect |
|---|---|
| `--scale 2` | draw the screen twice as large |
| `--full-screen` | start in full screen (section 5; F11 switches it) |
| `--keys "\r"` | type these keys first (here: the Enter that opens page 1). Same syntax as `run.py --keys` (section 13) |
| `--root DIR` | use another disk folder instead of `emu/root` |
| `--fix endglyph` | apply the fix for DED's end-glyph bug (section 15) |
| `--no-softkeys` | do not load the soft keys (section 12) |
| `--lowercase` | send letters as typed. By default they are sent in capitals, which DED's names need |
| `--log FILE` | write the emulator's log (files opened, messages, errors) to FILE |
| `--trace` | with `--log`: log every operating-system call too |

Close the window to stop. Save first (section 10): closing does not save.

## 3. The screen

![The live window: DED's drawing window, the menu, the console rows, the status line and the key panel](images/00_live_window.png)

*The live window, with the AMY top sheet open and DED's main menu shown (`\r` then SNAP).*

From top to bottom:

- **DED's window.** The drawing page, in grid cells: one cell is 7 × 7 pixels at normal scale. The page is 256 × 192
  cells; the window shows 143 × 100 of them and pans over the rest. The small square is the **cursor**.
- **The menu** (only while it is shown). Rows of items in areas, drawn by Maestro's menu system (section 7.2).
  The menu takes no room of its own: its rows take the place of the lowest rows of DED's window, so the screen keeps the same height
  (DED's window, then the 9 console rows) whether or not the menu is shown.
- **The console rows.** DED's prompt `DED>`, and its echo of what you typed. Letters appear as you type them
  (Backspace takes one back); buttons are echoed in brackets, and `>>` marks each step DED has taken:
  `DED> WIRE >> 20,60 (MARK) >>80,60 (MARK) >> (EXECUTE) !!`.
- **The status line** (live window only). It shows whether DED is waiting for keys, where the cursor is, and DED's
  **last error message**. DED's messages go to the workstation's message display, which the emulator has no
  window for, so they appear here.
- **The key panel** on the right: the key map, for reference.

## 4. The disk folder

`emu/root` stands in for the Logician's disk. Daisy path names separate directories with spaces or slashes:
`/USER/DAISY 1.DRAW` is the file `emu/root/USER/DAISY/1.DRAW`.

| Folder | Contents |
|---|---|
| `PROJECT/` | DED's set-up, as in Atari's own project folder. `PROFILE` names the files below; `DED_CONFIG` holds DED's settings; `DED_MENU` holds the menus. Fonts: `ATARI.FONT` (symbols), `LINE.FONT`, `GRAPHIC.FONT`, `ROTATE.FONT`, `SYMBOL.FONT`, `USER.FONT`. Component libraries: `BASIC_LIB.REV3`, `FSM_LIB.REV2`, `DIS_LIB`, `IMP_LIB`. Macros: `MAC_LIB`; soft keys: `DED_SOFT.SFK` |
| `USER/DAISY/` | the current directory: drawing pages `1.DRAW`, `2.DRAW`…, and DED's keystroke file `DED_KEY.KEY` |
| `SYSTEM/` | Daisy's help files, read by `HELP` (section 17.1) |
| `TEMP/` | group files written by GROUP (section 8.6) |

DED also leaves files next to a page: `n.SHAD` (a scratch file while the page is open), `n.BAK` (the previous
version, made when you save), and report files (`REP`, `1.INFO`, section 11).

**Work on copies.** DED overwrites pages when you save. Keep originals elsewhere, or start with
`--root` pointing at a copy of `emu/root`.

**`BASIC_LIB.REV3` is a stand-in.** The AMY drawings name a library `/PROJECT BASIC_LIB.REV3` that does not
survive. The one in `emu/root` was rebuilt from the symbols stored in the AMY drawings (26 symbols: the border
`BD`, `LEMOS`, `REMOS`, `SDAND2`, `SDAND3`, `SDINV`, `SDNAND2`, `SDNOR2`, `SRINV`, `D4NOR`, connectors and
terminals). `DIS_LIB` (142 discrete-logic symbols) and `IMP_LIB` (31) are Atari's own; `FSM_LIB.REV2` is Daisy's
state-machine library.

## 5. Keyboard and mouse

The Logician had a keyboard with action keys, soft keys and a tablet puck. In the live window they are:

**DED's action keys**

| Key | Daisy key | What it does |
|---|---|---|
| Enter | EXECUTE | ends a command line, or carries out the command |
| Escape, Ctrl+D | DEFINE | ends typed text (a name, a value) |
| Backspace | | deletes the last character typed |
| Ctrl+M | MARK | a point: corners of a wire, the size of an object, the "from" point of a move |
| Ctrl+P | PLACE | a point: where an object goes |
| Ctrl+S | SELECT | picks the object under the cursor (or a menu item) |
| Ctrl+I | IDENTIFY / ERASE | picks part of an object; at the prompt, erases the selection |
| Ctrl+E | EXTRACT / COPY | fetches by name (a library part); at the prompt, copies the selection |
| Ctrl+R | CONFIRM / RESTORE | confirms; at the prompt, puts back the last thing erased |
| Ctrl+X | CANCEL | abandons the command, or undoes the last one |
| Ctrl+A | MACRO | ends a macro letter (`D` MACRO, `G` MACRO…) or runs a named macro |
| Ctrl+Z | ZOOM | `4` ZOOM shrinks to a quarter, `1` ZOOM back, `B` ZOOM to the border |
| Ctrl+N | SNAP | shows the menus |
| Ctrl+K | MENU | DED's menu key: `NAME` MENU opens the menu called NAME |
| Ctrl+Y | DITTO | repeats the last command |
| Ctrl+L | REDRAW | redraws the screen |
| Home | PARENT | up one level in the design hierarchy |
| End | CHANGE | to another page (type its name first) |
| Page Up / Page Down | PREVIOUS / NEXT | the previous / next numbered page |

**Soft keys:** F1–F12 and Shift+F2–Shift+F12 (section 12). Soft key 11 is Ctrl+F11, because F11 is full screen.

**Cursor and view**

| Key | Effect |
|---|---|
| arrows | move the cursor one cell. At the bottom of the window it goes on into the menu, if one is shown, and from the top of the menu back. At the other edges it stops |
| numeric keypad 7, 9, 1, 3 (Num Lock off) | the diagonal arrows |
| Shift+arrows | 8 cells at a time (for the FAST key, which sped the arrows up) |
| Ctrl+arrows | pan the view 4 cells, as the PAN/CTRL key did. In a long menu, scroll the list |
| F11 | full screen on and off (below) |
| Ctrl+H | in full screen: hide or show the console rows |
| Ctrl+B | the grid on and off (the video/GRID key): a dot in every empty cell |
| Ctrl+Shift+B | reverse video on and off (CTRL with video/GRID) |
| Tab / Shift+Tab | the cursor to the next / previous menu area |
| Ctrl+T | show or hide the menu |
| Ctrl+Break (or Ctrl+C) | soft abort (SHIFT OUTPUT CONTROL): stops a long FIND, GROUP or macro |

![Grid](images/35_grid.png)

*The grid, on part of the AMY top sheet. Keys: `{GRID}`.*

**Full screen (F11)** shows more of the drawing, not a larger picture of the same part. The Logician's screen shows
143 × 100 cells of DED's window, but the display memory holds all 256 × 237 of them, and DED keeps them all drawn. Full
screen shows as many as your monitor has room for, one pixel for one pixel. DED works on all of them: you can point, draw,
pan, zoom and use the menus anywhere on the screen. F11 again goes back to the Logician's size.

| Monitor | Cells shown | The AMY top sheet (231 × 150 cells) |
|---|---|---|
| 2560 × 1440 | 256 × 183 | all of it, with the console below |
| 1920 × 1080 | 256 × 132; 256 × 151 with the console hidden (Ctrl+H) | all of it with the console hidden |

![Full screen](images/36_full_screen.png)

*The AMY top sheet as full screen shows it on a 2560 × 1440 monitor. Keys: `\r{screen 256,183}`.*

It is the emulator's own addition: Maestro refuses a visible size over 143 × 118. DLS's display and the text screens keep
their size. It also works in `maestro_live.py`.

**The mouse is the puck.** Moving it moves the cursor, in DED's window or over the menu. The buttons press the
puck's buttons at that point:

| Button | Puck button |
|---|---|
| left | SELECT (the yellow button). Over the menu it picks the item |
| right | MARK |
| middle, or Shift+left | PLACE |

## 6. How DED reads what you type

DED reads a **line** at a time. A line ends with a button (MARK, PLACE, SELECT…), EXECUTE (Enter) or DEFINE
(Escape). What you typed before the button goes with it.

**Commands take two EXECUTEs.** Typing a command word and Enter *starts* the command. DED then waits for its
points and options, and a second Enter *carries it out*:

```
WIRE  Enter          start WIRE
      (points)       MARK, PLACE ... with the cursor or typed coordinates
      Enter          draw it
```

A command with nothing more to give can be finished at once by ending the word with a **space**: `SAVE ` Enter,
`VALIDATE ` Enter. `SAVE` Enter alone leaves you inside SAVE, and the next word you type is taken as the file
name to save under.

**Points come from the cursor or from typed coordinates.** A button with nothing typed before it uses the cursor.
With text before it, the text is a coordinate: `20,60` MARK is the point (20,60). `+30,+0` MARK is relative to the
last point. Text that is not a number gives "Range of coordinate is outside of schematic size". So `WIRE` MARK
fails: the MARK takes `WIRE` as a coordinate. End the command word with Enter or a space first.

**Grid coordinates** run from (0,0) at the bottom left of the page; y grows upwards.

**The prompt is the quick-screen editor.** At `DED>`, with no command running, the buttons act on objects
directly: SELECT picks, PLACE moves, ERASE erases, EXTRACT copies, RESTORE pastes, CANCEL undoes (section 8).

**Error messages** appear in the live window's status line. For example, "No design object is selected, cannot
perform operation" means a button that needs a selection was pressed with nothing selected.

## 7. Tutorial: a first page

### 7.1 Opening a page

Start `python live.py`. DED loads its set-up and asks for the page:

![The first prompt](images/01_first_prompt.png)

*At start-up: `KEYSTROKE FILE: /USER/DAISY DED_KEY.KEY` (DED records every key you type in that file), then the
prompt `NEW PAGE:`.*

Press **Enter**. Page 1 opens and DED waits at `DED>`:

![An empty page](images/02_new_page.png)

*An empty page: the frame of DED's window, the cursor at the bottom left, the console rows below. Keys: `\r`.*

### 7.2 The menus

Press **Ctrl+N** (SNAP) to show the menus:

![The main menu](images/03_main_menu.png)

*DED's main menu, in six areas: OBJECT EDIT, GENERAL EDIT, VIEWING, INFORMATION, DRAWING EDIT, ADVANCED. Keys: `{SNAP}`.*

Move the mouse onto an item and click the **left** button to pick it: the item's word is typed for you. Tab
steps the cursor from area to area. Starting a command brings up that command's own help menu: its options, the
buttons it uses, and topics:

![The WIRE command's menu](images/04_wire_menu.png)

*After `WIRE` Enter with the menu up: WIRE COMMAND HELP, the buttons WIRE takes (SELECT, IDENT, PLACE, MARK,
G MACRO, D MACRO, EXECUTE, CANCEL), and the END POINTS letters. Keys: `{SNAP}WIRE\r`.*

Ctrl+T hides the menu again.

### 7.3 Drawing a wire

1. Type `WIRE` and press Enter.
2. Point at the wire's start and press PLACE (middle button, or Ctrl+P), or put the cursor there before step 1.
3. Point at each corner and press MARK (right button). A MARK on a different row and column from the last point
   makes two segments at a right angle.
4. Press Enter to draw it.

![A wire being drawn](images/05_wire_marking.png)

*During WIRE: the wire from P (its start, PLACE) to M (the last MARK). Keys: `\r{at 20,20}WIRE\r20,60{MARK}80,60{MARK}`
(the start at the cursor, two MARKs at typed coordinates). Shown twice as large.*

![The finished wire](images/06_wire_done.png)

*After Enter: the wire (20,20)–(20,60)–(80,60).*

Rules of MARK inside WIRE (DED's help, all checked in the emulator):

- A MARK back along the wire cuts the wire back to that point, even past a corner.
- A MARK on the wire's start reverses the wire: the old end becomes the start, and you continue from the old start.
- CANCEL inside WIRE drops the wire being drawn.

### 7.4 Naming a net

Every net gets a default name (`XSIG1`, `XSIG2`…), not shown. To give it your own:

1. Point at the wire, type `NAME`, press Enter.
2. Press SELECT on the wire, type the name, press Escape (DEFINE).
3. Optionally PLACE the name where it should be drawn.
4. Press Enter.

![A named wire](images/07_named.png)

*The net named CLK. Keys: `{at 50,60}NAME\r{SELECT}CLK{DEFINE}{at 30,62}{PLACE}\r`.*

Names must be capitals, digits, `_` and `~`, up to 15 characters (block names: up to 10, with an optional suffix
of up to 4 after a dot).

**Global names** (those listed in `PROJECT/GLOBAL`, such as `VCC` and `GND`) are kept hidden, like default names,
and need no PLACE. DED gives one to a net only through a wire with a free (dangling) end: SELECT the net on such a
wire, next to its free end. Selected anywhere else, DED answers "Cannot name wire". In a script, that failure is
dangerous: NAME stays open, and the next command word is taken as the name.

## 8. Editing what is on the page

### 8.1 Moving, and undo

At `DED>`:

1. Press SELECT on an object.
2. Optionally MARK a "from" point (otherwise it is the point you selected at).
3. Press PLACE where that point should go. The object moves by the difference.
4. Press Enter to keep it.

![A moved wire](images/08_moved.png)

*The wire selected at (50,60) and PLACEd at (50,80): moved up 20 cells, its name with it. Keys:
`{at 50,60}{SELECT}{at 50,80}{PLACE}\r`.*

**CANCEL undoes.** Right after Enter, CANCEL undoes the last operation. Once you do something else, it is
committed and a second CANCEL does nothing.

![After CANCEL](images/09_undone.png)

*Ctrl+X (CANCEL) after the move: the wire is back where it was. Keys: `{CANCEL}`.*

### 8.2 Erasing, copying, pasting

| At `DED>` | Effect |
|---|---|
| SELECT, ERASE, Enter | erases the object. DED keeps a copy of the last thing erased |
| RESTORE | pastes that copy at the cursor (cut and paste). Each RESTORE pastes another copy |
| SELECT, then EXTRACT with the cursor elsewhere | copies the object there; PLACE moves the copy further, Enter keeps it |
| SELECT, DEFINE | edits the object's text (a name, a note) in the console's line editor |

### 8.3 Editing a wire

Inside WIRE:

| Keys | Effect |
|---|---|
| IDENTIFY on a wire | picks it up to keep drawing it: MARK then extends it from its free end, or cuts it back |
| IDENTIFY, PLACE | moves the whole wire, its start to the PLACE point |
| `G` MACRO on a segment, PLACE | drags that segment across its own direction; the neighbouring segments stretch |
| IDENTIFY, `D` MACRO, Enter | deletes that wire. Where two wires are left meeting, DED joins them into one |
| SELECT, `D` MACRO, Enter | deletes the whole net |

![Dragging a segment](images/10_segment_drag.png)

*`G` MACRO on the horizontal segment, PLACE 20 cells higher: (20,20)–(20,80)–(80,80). Keys:
`WIRE\r{at 50,60}G{MACRO}{at 50,80}{PLACE}\r`.*

After `G` MACRO, MARK only lasts on the segment that ends at the wire's free end. On any other segment DED quietly
undoes it at Enter, as its help warns ("you may need to manually extend the wire").

### 8.4 Joining and splitting nets

A wire can join another one in the middle of a segment or at a corner, not at its start or end ("Wire endpoint
incorrect"). When two nets are joined, the net keeps the name of the net where the joining wire **starts**. A
user-defined name beats a default one. When deleting a wire splits a net, the name stays with the part at the
deleted wire's start.

### 8.5 Several pages

`CHANGE 2` Enter goes to page 2 (making it if needed). Page Down and Page Up go to the next and previous page;
Home goes to the parent. Leaving a changed page asks whether to save it:

![Leaving a modified page](images/18_leave_prompt.png)

*`CHANGE 2` after drawing: "You are leaving a modified page. Do you wish to save it?"*

Type `Y` Enter to save it (or `N` Enter to discard the changes):

![On page 2](images/19_page_two.png)

*`Y` Enter: `SAVED /USER/DAISY 1.DRAW`, then the new page 2.*

### 8.6 Copying between pages: GROUP and READ

**GROUP** copies a set of objects to another page:

1. On the source page: `GROUP` Enter.
2. PLACE one corner and MARK the opposite corner of a window round the objects.
3. IDENTIFY, then CONFIRM, then Enter. DED writes the group to `/TEMP GROUP.DRAW`.
4. Change to the other page, then `GROUP` Enter, EXTRACT at the cursor, Enter.

The group's origin is its lower-left object, and EXTRACT puts it on the cursor. To keep several groups, name each
one before its Enter (`A` DEFINE, saved as `/TEMP A.DRAW`), and bring it back with `A` EXTRACT.

**READ** merges a whole page into the current one: `READ 1` DEFINE, then PLACE, then Enter. Page 1's
origin goes to the cursor.

Default net names are renumbered so they do not clash. User-defined net names are kept only when `DED_CONFIG` has
`COPY_SIGNAL_NAMES FF`; the recovered `DED_CONFIG` does not, so they become default names. Component names are
never copied.

## 9. Parts, blocks, buses, parameters and notes

### 9.1 Placing a library part

1. Put the cursor where the part goes.
2. `COMPONENT` Enter.
3. Type `/` and the part's library name, then EXTRACT (Ctrl+E).
4. Enter.

![Parts from the libraries](images/11_parts.png)

*Clockwise from top left: SDNAND2 and SDINV from the stand-in `BASIC_LIB.REV3`, RDFLOP and R2NAND from `DIS_LIB`.
Keys: `{at 30,70}COMPONENT\r/SDNAND2{EXTRACT}\r` and the same for the others. Shown twice as large.*

The part's **origin** goes on the cursor; for the gates that is a pin. A part that would stick out of the page is
refused ("Object is out of page bounds"). In COMPONENT, PLACE moves the part and MARK sets a new origin.

**Placing at typed coordinates:** `COMPONENT` Enter, `/RJKFLOP` EXTRACT, `60,21` PLACE, Enter. EXTRACT always
drops the part at the cursor first, and only then does PLACE move it. So the cursor must be somewhere the part
fits. With the cursor at the bottom-left corner, a flip-flop is refused as out of page bounds before PLACE is
reached. Put the cursor in the middle of the page first (`{at 70,50}` in a script). The border `BD1` is the
exception: it only fits with the cursor at the corner (`{at 0,0}`, then `0,0` PLACE).

**The saved position is not always the point you typed.** A drawing stores each part at its symbol's own
reference point, which can sit a little away from the origin that PLACE puts on the typed point. Measured in the
emulator (saved position minus typed point):

| Symbol | Offset |
|---|---|
| `R2AND`, `R2NAND`, `RWHOCON` | (0, −1) |
| `R1INV` | (−1, −2) |
| `RWHICON` | (−5, −1) |
| `RJKFLOP` | (0, −4) |
| `DWTERM` | (0, 0) |
| `BD1` | (+1, +1) |

To put a part where an existing drawing has it, PLACE at the stored position minus this offset.

**A symbol that is in no library** can be taken from a drawing that uses it, since every drawing carries a copy
of its symbols. `python tools/makelib.py OUT_LIB DRAWING…` builds a library from them; add it to the
`$DESIGN_COMPONENT_LIB_REF$` list in `PROJECT/PROFILE` (one `/PROJECT NAME` per line). Daisy's terminal `DWTERM`
(used for GND on the 74LS290 page) was found this way. Work on a copy of `emu/root` (`--root`) when changing
PROFILE.

**Turning a part:** `RR` MACRO (rotate right), `RL` MACRO (left), `FH` MACRO (flip horizontally), `FV` MACRO
(vertically), before Enter. DED stores the turned part as its own copy of the symbol.

### 9.2 Blocks

`BLOCK` Enter, PLACE the lower-left corner, MARK the upper-right corner, Enter. Name a block with NAME. A named
block has a directory of its own, for the pages that detail it.

### 9.3 Buses (bundles) and endpoint attributes

BUNDLE draws a bus, exactly as WIRE draws a wire. A wire ending on a bus taps it. A bus ending on a bus joins the
two.

Where a wire or bus meets a **block**, its end has an attribute. By default it is input from the left or top and
output to the right or bottom. To set it, type a letter and MACRO before the final Enter (or later: IDENTIFY the
wire, letter, MACRO, Enter):

| Letter | Attribute |
|---|---|
| `I` | input |
| `O` | output |
| `B` | bidirectional |
| `T` | tristate |

![A block with buses and a wire](images/12_block.png)

*Block ALU, a bus into its left side with `O`, a wire into it with `T`, and a bus out of its right side. Keys:
`{at 40,40}BLOCK\r{PLACE}{at 80,100}{MARK}\r`, then `{at 10,90}BUNDLE\r10,70{MARK}40,70{MARK}O{MACRO}\r`,
`{at 10,50}WIRE\r40,50{MARK}T{MACRO}\r`, `{at 80,70}BUNDLE\r110,70{MARK}\r`, `{at 50,90}NAME\r{SELECT}ALU{DEFINE}\r`.*

Two DED bugs affect these attributes (section 15): placing a block pin resets them all, and a segment edit
destroys their arrows.

### 9.4 Parameters and notes

**PARAMETER** attaches a typed value to a part: `PARAMETER` Enter, SELECT the part, `/` and the parameter type,
EXTRACT, the value, DEFINE, then PLACE where the text should go, then Enter:

```
PARAMETER\r91,21{SELECT}/DT{EXTRACT}21,11,32,23,12,35{DEFINE}85,18{PLACE}\r
```

The valid types are listed in `PROJECT/PARAM` (for example `DT` = 0x0E, `MPW` = 0xAB, `WD` = 0xFE: the type numbers
the drawing stores).

- **Global or local.** SELECT on the part makes a *global* parameter, one for the whole part. IDENTIFY (Ctrl+I,
  `{ERASE}` in a script) on one of its pins makes a *local* one, for that pin only. IDENTIFY must hit the pin's
  end point exactly, or DED answers "Please IDENT over an existing pin or parameter text". A part can have one
  parameter of each type globally and one per pin, so several values of the same type (Daisy's timing pages put
  `MPW` on each gate input) go on separate pins.
- **How the drawing records it.** A parameter's text record ends with a 16-bit pin index: 0xFFFF for a global
  parameter, otherwise the pin. On `RJKFLOP` the pins are numbered J 0, K 2, CL 3 and PR 4. On `R2AND` and
  `R2NAND` the upper input is 0 and the lower input 1. On `R1INV` the input is 0.
- **Types the symbol already carries.** Some symbols come with empty parameter slots (`R1INV` has one for `DT`,
  drawn inside the symbol). Assigning that type fills the slot, and the value then shows in the slot *and* where
  you PLACE it: the two are one value, and blanking one blanks both. Daisy's own 1983 drawings show the slot
  empty, so they were made by a DED release that behaved differently.

**NOTE** adds a line of documentation text to an object: `NOTE` Enter, SELECT the object, the text, DEFINE,
PLACE, Enter. A second NOTE on the same object *replaces* the first. To add a further line, put EXTRACT after
the SELECT, with the point typed again. EXTRACT with nothing typed acts at the screen cursor and answers "No
design object found at cursor location":

```
NOTE\r2,70{SELECT}74LS290{DEFINE}210,10{PLACE}\r
NOTE\r2,70{SELECT}2,70{EXTRACT}1/6/83{DEFINE}220,13{PLACE}\r
```

To attach notes to the border (the title block), SELECT one of its lines, such as `2,70` on its left edge. A
point inside the title block finds no object. The help allows only capitals, digits, `_` and `~` in notes, but
`1/6/83` was accepted.

## 10. Opening, viewing and saving drawings

### 10.1 Opening an existing drawing

Copy it into `emu/root/USER/DAISY` as `1.DRAW` (or `2.DRAW`…). Start DED and press Enter: "OLD PAGE".

The drawings in the archive (`Atari_IC_Design/07_Schematic_Drawings/Daisy_Drawings_1985/.../1.DWG.1` and the like) are in a
transfer format with line breaks inserted. Unwrap them while copying. From the archive root (`AMY_Chip_Sorted/`):

```
python -c "import sys; sys.path.insert(0, 'Atari_IC_Design/14_Tools_and_Decoded_Outputs/Decoded_Drawings'); import dwgrender as d; open('Daisy_Systems/Maestro_Emulator/emu/root/USER/DAISY/1.DRAW','wb').write(d.unwrap(open('Atari_IC_Design/07_Schematic_Drawings/Daisy_Drawings_1985/AMY_Top_Sheet/1.DWG.1','rb').read()))"
```

Drawings that are already plain `.DRAW` files (on the release disks) are copied as they are.

**A drawing is a folder; its pages are `1.DRAW`, `2.DRAW` … inside it.** `CHANGE /USER/XROM` Enter opens page 1 of
the drawing in `root/USER/XROM`; after that `CHANGE 3` Enter (or NEXT and PREVIOUS) moves between that drawing's pages,
and `CHANGE /USER/DAISY` Enter goes back. Give CHANGE the folder only: `CHANGE /USER/XROM/3` and
`CHANGE /USER XROM 3` do not open page 3.

The emulator's disk comes with the AMY drawings installed:

| Folder | Pages | Open with |
|---|---|---|
| `root/USER/DAISY` | `1.DRAW`: the AMY top sheet | Enter at start-up |
| `root/USER/XROM` | `1.DRAW`–`4.DRAW`: XROM sheets 1–4 (and `4.FYI`, XBLK17's pin list) | `CHANGE /USER/XROM` Enter, then `CHANGE 2` … |
| `root/USER/LS290` | `1.DRAW`: Daisy's 74LS290 model page, redrawn in the emulator from a script (section 13) | `CHANGE /USER/LS290` Enter |

![The AMY top sheet](images/13_amy_sheet.png)

*Atari's AMY top sheet (16 May 1985), opened in DED: the bus interface, NOISE, ENVGEN and XROM blocks. Keys: `\r`
with the drawing installed as `1.DRAW`.*

### 10.2 Zoom and pan

`4` ZOOM (type 4, then Ctrl+Z) shows the page at a quarter of its size; `B` ZOOM fits the border to the window;
`1` ZOOM returns. ZOOM works inside commands too: zoom out, MARK far away, zoom back.

![Zoomed out](images/14_zoomed_out.png)

*The whole sheet after `4` ZOOM (the part of the screen it occupies).*

Pan with Ctrl+arrows:

![Panned](images/15_panned.png)

*After `1` ZOOM and a pan 70 cells to the right: the PHASE, SINROM and accumulator blocks, and the title block
with Atari's logo. Keys: `1{ZOOM}{pan right 70}`.*

### 10.3 Saving

`SAVE ` Enter (note the space) saves the page. On leaving a changed page DED asks whether to save it (section 8.5).

![Saved](images/20_saved.png)

*`SAVED /USER/DAISY 2.DRAW`. DED reports "NOTHING CHANGED, SO NOTHING WAS SAVED" when there is nothing to save.*

The previous version is kept as `n.BAK`.

## 11. Information: INFORM and VALIDATE

**INFORM** lists an object's connectivity. Type `INFORM` Enter, SELECT the objects, then Enter. The listing appears
in the menu area and is written to `1.INFO`, beside the page:

![INFORM](images/16_inform.png)

*INFORM on the wire: "Connectivity information for the wirenet named XSIG1 with 0 solder dots and 1 wires… 2
dangling connections". Keys: `INFORM\r{at 50,60}{SELECT}`.*

**VALIDATE** checks the page's data structure and connectivity: `VALIDATE ` Enter.

![VALIDATE](images/17_validate.png)

*"Validation successful". Keys: `VALIDATE \r`.*

When it finds errors, `VALIDATE REP` DEFINE, CONFIRM (Ctrl+R), Enter writes the full report to the file `REP`.
For example: `SERIOUS error -> NET FRAME at …, ID = 3, wire 1, ENDPOINT_ID 2 is NONEXISTANT`.

## 12. Soft keys and macros

**Soft keys.** F1–F12 and Shift+F2–Shift+F12 type the strings defined in `PROJECT/DED_SOFT.SRC` (compiled as
`DED_SOFT.SFK`). Most run one of Daisy's command macros from `PROJECT/MAC_LIB`, which then prompt for what they
need:

| Key | Types | | Key | Types |
|---|---|---|---|---|
| F3 | `WC` MACRO (wire create) | | Shift+F3 | `WE` MACRO (wire edit) |
| F4 | `BC` MACRO (bundle create) | | Shift+F4 | `BE` MACRO (bundle edit) |
| F5 | `NW` MACRO (name wire) | | Shift+F5 | `N8W` MACRO (name eight wires) |
| F6 | `AC` MACRO | | Shift+F6 | `RPN` MACRO |
| F7 | `PA` MACRO | | Shift+F7 | `PR` MACRO |
| F8 | `NO` MACRO | | Shift+F8 | `NOTA` MACRO |
| F9 | `CA` MACRO | | Shift+F9 | `CTTLA` MACRO |
| F10 | `CO /LS04` EXTRACT | | Shift+F10 | `CO /LS74` EXTRACT |
| Ctrl+F11 | `CO /LS00` EXTRACT | | Shift+F11 | `CO /LS10` EXTRACT |
| F12 | `CO /LS02` EXTRACT | | Shift+F12 | `CO /LS27` EXTRACT |
| F1 | the control code 05 | | F2 | LF, DITTO (Shift+F2: code 05, LF, `CA` MACRO) |

F10–F12 fetch TTL parts that are in none of the libraries in `emu/root`.

![A soft key](images/21_soft_key.png)

*F3 (wire create): "To redefine the origin strike PLACE. Route the wire by striking MARK. Strike sfk2 to create
another…"*

**How the soft keys get loaded.** On the workstation DED reaches its soft keys through its function processor; what
loads them at boot is not known. The live window installs `DED_SOFT.SFK` itself at start-up
(`--no-softkeys` to skip).

**Repeating the last command.** Press MACRO (Ctrl+A) at `DED>`. DED writes the last command on the line, with its points and
keys as `%` codes. Enter runs it once more, and MACRO runs it and shows it again. You can change the line before you run it.

```
DED> BLOCK 20,60%P 40,80%M %X
```

**Keeping a macro.**

1. `STARTMAC` Enter, *name* DEFINE, Enter.
2. Give the commands to keep.
3. `ENDMAC` Enter. The macro is stored in `PROJECT/MAC_LIB`.
4. *name* MACRO runs it, now or in a later session.

`DIRMAC` Enter lists the macros. SELECT one to read it, and press MACRO to go back to the list.

**The codes.** The same codes work in soft keys and in macros you write yourself:

| Code | Key | | Code | Key |
|---|---|---|---|---|
| `%P` | PLACE | | `%I` | IDENTIFY |
| `%M` | MARK | | `%C` | CONFIRM |
| `%S` | SELECT | | `%D` | DEFINE |
| `%E` | EXTRACT | | `%X` | EXECUTE |
| `%O` | MACRO | | `%K` | CANCEL |

| Code | What it does |
|---|---|
| `%R(5,10)` | puts the cursor at column 5, row 10 |
| `%R(+5,-10)` | moves the cursor 5 right and 10 down |
| `%R(.SX+5,.SY+10)` | the same, counted from where the cursor was when the command started |
| `%GET_PIN_LOC(part,pin)` | the position of a part's pin, for ROUTE |
| `%OUTPUT(text)` | shows a message |
| `%INPUT(text)` | waits for you to type; Ctrl+E on the Logician's keyboard ends it. The text in brackets is offered as a start |
| `%ECHO`, `%NOECHO` | show or hide the commands of a macro as it runs |
| `%LOCK`, `%UNLOCK` | leave what is between them out of the macro being recorded |
| `%SAVE_CURSOR` | writes the cursor's position |

The second table is from Daisy's help (Primitive Functions) and was not tried in full. `%GET_PIN_LOC` was: it gave "Cannot
find pin_id by local text" for pins of `R2NAND`, and no name that works was found.

Macros need `ENABLE_AUTO_MACRO FF` in `DED_CONFIG` and a library under `$DED_CMD_MACRO_LIB_REF$` in `PROFILE`. The emulator's
disk folder has both.

## 13. Scripted and headless use

`run.py` runs DED without a window, typing keys from a string or a file, and stops when they run out:

```
python run.py --keys "\r{at 20,20}WIRE\r20,60{MARK}80,60{MARK}\rSAVE \r" --png screen.png
```

| Option | Effect |
|---|---|
| `--keys K` | keys to type (syntax below) |
| `--key-file F` | keys from a file, as raw bytes |
| `--png FILE` | when the run stops, save the screen (FILE), DED's window (`_window`) and all 256 × 256 cells (`_cells`) |
| `-i` | interactive: when the keys run out, read a line from the terminal (Enter is added; `.quit` stops). With `--png` the picture is rewritten each time |
| `--root DIR` | another disk folder |
| `--fix NAME` | a DED fix (section 15) |
| `--disk D` | take the program from another floppy (section 13.17) |
| `--quiet` | do not print every OS call |
| `--steps N` | an instruction budget |

**Key syntax**, for `--keys`, `live.py --keys` and the interactive line:

| Write | Means |
|---|---|
| `WIRE`, `20,60` | the characters |
| `\r` | Enter (EXECUTE); other Python escapes work too, e.g. `\xb6` |
| `{MARK}` `{PLACE}` `{SELECT}` `{EXTRACT}` `{ERASE}` `{RESTORE}` `{DEFINE}` `{CANCEL}` `{MACRO}` `{ZOOM}` `{SNAP}` `{MENU}` `{EXECUTE}` `{ESC}` | the buttons |
| `{at C,R}` | the cursor to cell C,R of DED's window |
| `{up N}` `{down N}` `{left N}` `{right N}` | move the cursor N cells. At the edge of the window the view pans by the rest, which the arrow keys do not do |
| `\xd7` `\xd8` `\xdc` `\xf0` `\xdf` `\xde` `\xda` `\xd6` | the arrow keys themselves, clockwise from up; with PAN/CTRL `\xed` `\xec` `\xfe` `\xfb` `\xfc` `\xfd` `\xeb` `\xee` |
| `{GRID}` `{VIDEO}` `{OUTPUT}` `{ABORT}` | the grid, reverse video, OUTPUT CONTROL (no effect here) and the soft abort |
| `{pan right N}` (and left, up, down) | pan without moving the cursor |
| `{screen 256,183}` | show so many cells of DED's window, as full screen does; `{screen 0,0}` for the Logician's 143 × 100 |
| `{menuat C,R}` | the cursor onto the menu, at screen cell C,R |
| `{pick NAME}` | the cursor onto the menu item NAME; then `{SELECT}` picks it |
| `{NEXTAREA}` `{PREVAREA}` `{MENUTOGGLE}` `{AREASTEP}` | the console's menu keys |

**Taking screenshots:** `python tools/manual_shots.py [OUTDIR] [--only NAME,…]` re-takes this manual's pictures.
The scenarios are in `tools/manual_scenarios.py`; each one is a list of key strings like those in the captions.

**Drawing a whole page from a script.** The `{at C,R}` cursor only reaches the part of the page in the window
(143 × 100 cells), so give every point as a typed coordinate instead. Typed coordinates work before PLACE, MARK,
SELECT, IDENTIFY and EXTRACT. One command per line, in this order:

```
{at 70,50}COMPONENT\r/R2NAND{EXTRACT}25,11{PLACE}\r               parts (section 9.1)
WIRE\r15,11{PLACE}25,11{MARK}\r                                   wires
NAME\r20,11{SELECT}R02{DEFINE}17,12{PLACE}\r                      names (section 7.4)
PARAMETER\r25,11{ERASE}/MPW{EXTRACT}15 0 S{DEFINE}24,9{PLACE}\r   parameters (section 9.4)
NOTE\r2,70{SELECT}74LS290{DEFINE}210,10{PLACE}\r                  notes
SAVE \r
```

Rules that matter for a script:

- **Draw parts before wires.** A wire end on a pin connects to it.
- **Draw each net's trunk before its branches.** A wire can end in the middle of another wire, making a T
  junction, but not on another wire's end. When a net is copied from an existing drawing, its wires have already
  been split at every junction. Join two of the three pieces at each junction into one wire, draw that first, and
  end the third piece on it.
- **SELECT points away from other objects.** SELECT finds the nearest object, so a point on a wire two cells from
  a pin can pick the part instead. Pick wire points far from parts.
- **One failed command can spoil the rest.** After an error, the command often stays open. The next command word
  is then taken as a name or a value, and the SELECT and PLACE that follow can move objects at the prompt. Run a
  long script in pieces and check each for errors (`run.py` prints them as `*** DED error`), or decode the saved
  page and compare it with what was meant.

**`tools/redraw.py`** writes such a script from an existing page, and compares the redrawn page with it:

```
python tools/redraw.py DRAWING OUT.keys [--list FILE]
python run.py --root DIR --steps 4000000000 --keys "\r$(cat OUT.keys)SAVE \r"
python tools/redraw.py DRAWING --compare DIR/USER/DAISY/1.DRAW
```

Run it on a new page in a copy of the disk folder (`--root`). `--list` also writes the commands one per line, for
reading. The script is in `--keys` syntax, so it cannot go through `--key-file`, which sends raw bytes. A long
script needs `--steps`: the default budget stops it part way. The tool knows the offsets, select points and pins
of the 74LS290 page's symbols only. With a drawing that uses other symbols it stops and names them; measure
those as in section 9.1 and add them to its tables.

**`tools/video.py`** films the same thing as a person would do it: `python tools/video.py OUT.webp DRAWING --root
DIR`, or `OUT.mp4` for an H.264 MP4 (needs `pip install --user imageio-ffmpeg`). Instead of typed coordinates, the cursor is moved to each point in small steps (eased, slightly curved,
sometimes overshooting) and the button pressed there, and the view pans as the cursor is pushed past the edge (a convenience of the emulator's scripted moves).
Keys are typed one at a time. A frame is taken each time DED asks for a key, and a pointer, click marks and a
caption line naming the keys and buttons are drawn over it. The page it draws is the same as the script's.
`emu/videos/ls290_drawing.webp` (10 minutes, an animated WebP that browsers play; `ls290_drawing.mp4` is the same
as an H.264 MP4) shows the 74LS290 page being
drawn, saved, and shown whole with `B` ZOOM.

`root/USER/LS290/1.DRAW` was made with `redraw.py`: 119 commands generated from Daisy's own 74LS290 page
(`daisy_dtv_4/INCLUDE/74LS290`), which DED ran without errors. Decoded and compared with the original, all 28
parts, every wire, every name, the timing parameters (on the same pins) and the notes match. The one difference
is the `DT` values shown a second time inside the buffers (section 9.4).

**Other tools** (`emu/tools`): `rettrace.py` prints what chosen DED procedures return; `errtrace.py` shows the call
chain of an error. `linedump.py`, `kbscan.py` and `giotrace.py` were used in the analysis.

### 13.1 CED, the component editor

The emulator also runs CED, Daisy's component editor (V4.10.01, 19 March 1985, from the DESENG03 disk), in which
the library symbols DED places are drawn. Add `--program CED` to `live.py`, `run.py`, or `Session(program='CED')`:

```
python live.py --program CED
```

CED uses the same keys, menus and console as DED. Its prompt is `CED>`, and its pages are components:
`/USER/DAISY 1.CSRC` (the source). Its main menu (SNAP) has OBJECT/FONT EDIT (AEDIT, AREA, BOX, LINE), OBJECT EDIT
(BIND, CANCEL, DELETE, NOTE, ORIGIN, PARAMETER, PIN, UNBIND), VIEW (PLOT), EXIT (EXIT, QUIT, SAVE) and ADVANCED
(the macro commands).

![CED's main menu](images/22_ced_menu.png)

*CED's main menu, after Enter and SNAP. Keys: `\r{SNAP}`.*

Enter at the first prompt starts the component: `NEW PAGE:`, or `OLD PAGE:` when `1.CSRC` exists (a saved component
opens again).

#### Drawing and saving a component

Graphics are drawn with BOX, LINE and NOTE. Each command starts with its word and Enter. PLACE and MARK give the
points, and Enter ends the command:

1. Move the cursor to (20,20), type `BOX` Enter, press PLACE (lower-left corner), move to (60,50), press MARK
   (upper-right corner), Enter.
2. At (20,35) type `LINE` Enter, PLACE, move to (10,35), MARK, Enter. A line can have bends: MARK at each one.
3. At (26,45) type `NOTE` Enter, then `COUNTER`, DEFINE, Enter.

![A box, a line and a note](images/23_ced_drawing.png)

*The box, line and note (twice the screen size). Keys: `{at 20,20}BOX\r{PLACE}{at 60,50}{MARK}\r`,
`{at 20,35}LINE\r{PLACE}{at 10,35}{MARK}\r`, `{at 26,45}NOTE\rCOUNTER{DEFINE}\r`.*

4. `SAVE ` Enter (with the space) saves the component as three files: the source (`1.CSRC`, which CED opens next
   time), the object DED reads (`1.COBJ`), and the graphics as a font (`1.DLIB`).

![SAVE](images/24_ced_saved.png)

*The console after SAVE. The typed text and the buttons are echoed as in DED.*

#### A component with pins

Pins are defined on **pin glyphs**, the connection points built into the symbol graphics. Boxes and lines have none,
so a component with pins is made from symbol glyphs: in AEDIT, or by fetching an existing library component with
AREA and editing it. Here the library's two-input NAND gate is fetched and its output pin defined:

1. At (30,20) type `AREA` Enter, then `/SDNAND2`, EXTRACT; PLACE at (30,20), Enter.

![SDNAND2](images/25_ced_library_part.png)

*SDNAND2 from the component library, placed at (30,20): a 3 × 6-cell gate with its inputs at the top and its output
bubble at the bottom (twice size). Keys: `{at 30,20}AREA\r/SDNAND2{EXTRACT}{at 30,20}{PLACE}\r`.*

2. Type `PIN` Enter. With the menu shown (SNAP), the PIN command's help appears: its buttons, and the pin types and
   attributes the form accepts.

![The PIN command's menu](images/26_ced_pin_menu.png)

*PIN COMMAND HELP, PIN COMMAND, and the PIN TYPE/ATTRIBUTE lists. Ctrl+T hides the menu again.*

3. Move the cursor onto the output bubble, (31,20), and press PLACE. The pin form appears, with the first field
   (NAME) ready for input. Its defaults are number 0, type WIRE, attribute INPUT, width 1.

![The pin form](images/27_ced_pin_form.png)

*The form after PLACE on the output pin. On a cell without a pin glyph CED says "Invalid pin character"; with no
area under the cursor, "You are attempting to place the net out of the schematic boundaries".*

4. Fill in the fields in order. For each one, type the value and press DEFINE, or press CONFIRM (Ctrl+R) to keep it:
   `Y` DEFINE (name), `3` DEFINE (number), CONFIRM (type stays WIRE), `OUTPUT` DEFINE (attribute). Enter to finish.

![The filled-in form](images/28_ced_pin_filled.png)

*NAME Y, NUMBER 3, ATTRIB OUTPUT. Keys: `Y{DEFINE}3{DEFINE}{RESTORE}OUTPUT{DEFINE}`, then `\r`.*

5. A parameter on the pin (a *local* parameter): `PARAMETER` Enter, `/LT` EXTRACT (the parameter type, from
   `/PROJECT PARAM`), `3` DEFINE (the value), IDENTIFY (Ctrl+I) on the pin, Enter. Without the IDENTIFY the parameter
   belongs to the whole component (a *global* parameter).

![A pin parameter](images/29_ced_pin_parameter.png)

*The value 3 beside the pin. Keys: `{at 33,18}PARAMETER\r/LT{EXTRACT}3{DEFINE}{at 31,20}{ERASE}\r`.*

The inputs' pin glyphs are at (30,25) and (32,25). SELECT on a defined pin (in PIN) shows its form again, for
changes.

#### The commands

The sequences come from CED's own on-line help, the per-command help menus in `/PROJECT CED_MENU` (SNAP, then the
command), and each was run here with `tools/ced_scenarios.py`. As in DED, the command word and Enter start a command,
and Enter (EXECUTE) ends it; "at" means: move the cursor there first. CONFIRM is Ctrl+R (RESTORE), IDENTIFY is Ctrl+I
(ERASE), and *X*(MACRO) means type the letter, then Ctrl+A.

| Task | Keys |
|---|---|
| **Box** | `BOX` Enter, PLACE at the lower-left corner, MARK at the upper-right, Enter. PLACE and MARK can be repeated until the box is right. With no PLACE, the first corner is where the cursor was when BOX started (a MARK on that same cell gives "Block too small") |
| Move / reshape / copy a box | `BOX` Enter, SELECT on it, then PLACE at the new lower-left corner (move) or MARK at the new upper-right (reshape); or EXTRACT on it, PLACE for the copy. Enter |
| Delete a box | `BOX` Enter, SELECT on it, D(MACRO), Enter |
| **Line** | `LINE` Enter, PLACE at the start, MARK at each bend and at the end, Enter. A diagonal move gets a 90-degree turn |
| Move / edit / delete a line | `LINE` Enter, IDENTIFY on it, then PLACE (moves the end marked P), MARK (moves the end marked M), or D(MACRO). Enter |
| **Note** | `NOTE` Enter, at the place type the text, DEFINE, Enter. MARK above the first character makes it vertical |
| Move / change / delete a note | `NOTE` Enter, SELECT on it, then PLACE (move), new text + DEFINE (change), DEFINE alone (edit the old text on the command line, DEFINE again), or D(MACRO), U(MACRO) to undo. Enter |
| **Origin** (where DED holds the part) | `ORIGIN` Enter, PLACE at the point, Enter. `ORIGIN` Enter, D(MACRO), Enter resets it to the lower-left corner |
| **Library component** | `AREA` Enter, type `/` and its library name (e.g. `/SDNAND2`), EXTRACT, PLACE where it goes, Enter |
| Move / delete an area | `AREA` Enter, SELECT on it, MARK (new handle point, optional) and PLACE (new position), or D(MACRO). Enter |
| **Pin** | `PIN` Enter, PLACE on a pin glyph of an area. A form appears: NAME, NUMBER, TYPE (WIRE, BUNDLE, CONNECTOR), ATTRIB (INPUT, OUTPUT, BI_DIRECTIONAL, TRISTATE; for connectors PAGE_/HIER_ IN, OUT, BI, INTERNAL; PASSIN, PASSOUT, PASSBI), WIDTH. For each field in turn type a value and DEFINE, or CONFIRM to keep it. Enter |
| Change / copy / move / delete a pin | `PIN` Enter, SELECT on the pin, then new values with DEFINE (change); new values and PLACE on another pin (copy); PLACE alone on another pin (move the definition); or D(MACRO). Enter |
| **Global parameter** | `PARAMETER` Enter, at the place type `/` and a type from `/PROJECT PARAM` (e.g. `/DT`), EXTRACT, type the value, DEFINE, Enter |
| Local (pin) parameter | as above, then IDENTIFY on a defined pin before Enter. SELECT (global) or IDENTIFY (local) on a parameter later to change it (value + DEFINE), move it (PLACE, MARK) or delete it (D(MACRO)) |
| **Group** | `BIND` Enter, SELECT then CONFIRM on each object, Enter. The group moves as one area. `UNBIND` Enter, SELECT on it, Enter |
| **Delete** an object | `DELETE` Enter, SELECT on it, Enter. CANCEL straight afterwards restores it |
| **Font editor** | `AEDIT` Enter, optionally PLACE and MARK the corners of a work area (or SELECT an existing area), Enter: the symbol libraries, the expanded view and the font-edit menu appear. Enter leaves AEDIT |
| **Save** | `SAVE ` Enter: `SOURCE SAVED TO 1.CSRC`, `OBJECT SAVED TO 1.COBJ`, `Daisy font saved to 1.DLIB` |
| **Leave** | `EXIT` Enter, Enter: saves and ends. `QUIT` Enter, Enter, then `Y` or `N` Enter: leave with or without saving |
| **Macros** | `STARTMAC` Enter, a name, DEFINE, Enter; the commands; `ENDMAC ` Enter ("Complete saving macro …"). `DIRMAC ` Enter lists them; *name*(MACRO) runs one at the cursor |

![AEDIT](images/30_ced_aedit.png)

*AEDIT, the font editor, after marking a work area from (70,10) to (90,30). Left: the symbol font libraries, glyph by
glyph, with row numbers (the two libraries AEDIT works with; the sparse upper one is probably the USER library,
the full one below it Daisy's). Right: the work area (large) and the expanded view
(small, where one glyph is edited dot by dot). EXTRACT on a library glyph puts it in the expanded view; PLACE in the
work area puts it there. Keys: `AEDIT\r{at 70,10}{PLACE}{at 90,30}{MARK}\r`.*

Notes:

- **PIN needs an area.** PLACE looks for an area (from AEDIT, a library component, or BIND) under the cursor, then for a
  pin glyph in that cell. Boxes and lines are not areas. With no area there CED answers "You are attempting to place
  the net out of the schematic boundaries" (it reuses DED's code 0xfed8); on a cell of the area without a pin glyph,
  "Invalid pin character". SDNAND2's pin cells, placed at (30,20), are (31,20) (the output) and (30,25), (32,25).
- **PLOT** runs to "The screen will be rasterized and plotted", then fails: the rasterizer task is not emulated, so
  the request is refused, CED reports an error and rings the bell, and the session carries on.
- **Macros** need `$CED_CMD_MACRO_LIB_REF$` in the PROFILE and the file it names. The release PROFILE has no such
  entry, so in 1985 CED's macro commands said "Command unavailable in this session". The emulator's disk now has
  the entry, pointing at `/PROJECT CED_MAC_LIB`, a copy of DED's `MAC_LIB` (so DIRMAC also lists DED's macros).
- CED's soft-key file is not among the release files, so F1–F12 do nothing.

### 13.2 DANCE, the netlist step

DANCE (V4.09.10, 30 April 1985, from the DESENG07 disk) is the first step from drawing to simulation: it reads a
drawing page and writes its connectivity (`n.DIF`) and an error report (`n.DFR`). DRINK, SPARC and the simulators
follow it; they are not emulated. DANCE is a batch command, not an editor, so it runs with `run.py` and needs no
window. On the Logician it was typed as `DANCE 1` or `DANCE 1 (T,N)`; here the part after the program's name goes in
`--args`:

```
python run.py --program DANCE --args "1"
python run.py --program DANCE --args "1 (T,N)"
```

The page is looked up in `/USER/DAISY` (`emu/root/USER/DAISY`): `1` means `1.DRAW`. `--quiet` hides the trace; the
console lines are prefixed `[/:CO]`. With the AMY top sheet installed as `1.DRAW`:

```
[/:CO] LOGICIAN DANCE VERSION V4.09.10
[/:CO] DANCE COMPLETE:    0 PAGES FLAGGED. HIGHEST SEVERITY WAS 0
exit: EXEC_TERMINATE_JOB(0x2)
```

and `1.DIF` and `1.DFR` appear beside the drawing. The report:

```
LOGICIAN DANCE VERSION V4.09.10                       DATE : 23-NOV-2026 08:10

ENVIRONMENT :  CONFIG, PARAM, GLOBAL, CONTS
PARAM IDS   :  CONTS=0002  WIDTH=0001  LREF=00AE  CTL=00A1  INHIBIT=003B

ERROR REPORT FOR /USER/DAISY PAGE 1

NO ERRORS FOUND
```

**Options** go in brackets, separated by commas. DANCE knows the letters P B T S X V L R W M F C U N and $; Daisy's
4.05.10 letter describes two of them:

| Option | What it does |
|---|---|
| `T` | checks the page's blocks: each block's drawing must exist. On the AMY top sheet it lists "DANCE : MISSING BLOCK ACC", ENVGEN, NOISE, PHASE, SEQCONT, SINROM and XROM, whose drawings are not in the archive (or not where DANCE looks) |
| `N` | also DANCEs every nested page below this one, once each |

An unknown letter gives "DANCE WARNING: CONFIG OPTION IGNORED".

**Where DANCE looks for a block's drawing:** in a folder named after the block, inside the page's folder. With the
XROM sheets copied to `emu/root/USER/DAISY/XROM`, `DANCE 1 (T,N)` finds XROM, DANCEs its four sheets as well
(`XROM/1.DIF` … `4.DIF`) and reports "3 PAGES FLAGGED. HIGHEST SEVERITY WAS 1": sheets 1, 2 and 4 use blocks with
default names (XBLK…) and blocks whose drawings are not there (X1B…, "CHECK NESTED FILE REFERENCE"); sheet 3 has no
errors.

**Checked against 1985-era output.** Bob Hemming's archived account (`Atari_IC_Design/07_Schematic_Drawings/Daisy_Design_Archives`)
keeps DANCE's own outputs beside his drawings. DANCE run here on his TIMING pages gives `.DIF` files of nearly the
same size (25,970 and 1,865 bytes against his 25,426 and 1,757; his were made in May 1984 by DANCE 4.04.00, before
4.05.10 changed DANCE's database) containing every name his contain, and reports in the same form with the same
PARAM IDS. His page 1 report warned that library type SUNAND2 had a zero use count in his library; with the 1985
library it has no errors.

### 13.3 DRINK, linking the pages

DRINK (V4.09.10, 1 May 1985, from the DESENG04 disk) comes after DANCE: it links the DANCEd pages of a design, and
of every block below it, into one tree, and checks the connections between pages and levels. It reads the `.DIF`
files and writes `TREE.DLNK` (the links) and `TREE.DFR` (its report) in the design's folder. Like DANCE it is a batch
command; DANCE every page first (`N` does the nested blocks too), then:

```
python run.py --program DANCE --args "1 (T,N)"
python run.py --program DANCE --args "2"
python run.py --program DRINK
```

`DRINK 1` (`--args "1"`), as in Daisy's demo scripts, gives the same result here. DRINK links the folder the job is
in, `/USER/DAISY`, and treats **every subfolder as a block**: a stray empty folder appears in the report as a block
with "BLOCK HAS NO PAGES".

On Bob Hemming's two TIMING pages the report lists, for the same signals, pages and codes and in the same order, the
16 findings his own DRINK run listed on 8 May 1984 (DRINK 4.07.00; message 021 is worded differently in 4.09.10):

```
ERROR REPORT FOR BLOCK DAISY - /USER/DAISY
021  NO INTERPAGE CONNECTION MADE TO SIGNAL "EPCK0F" ON PAGE "1"
...
052  SIGNAL "NTB" HAS NO LOAD IN BLOCK
...
053  SIGNAL "RES" HAS NO DRIVE IN BLOCK
...
DRINK COMPLETED AT 23-NOV-2026 08:18.
```

and its `TREE.DLNK` holds the same names as his. On the AMY top sheet with XROM nested below it (section 13.2),
DRINK links both levels and reports the blocks without drawings, and on XROM "HIERARCHY OUTPUT CONNECTOR EXPECTED
ON SIGNAL" IB0 to IB7.

Error messages of DANCE, DRINK and the later tools (SING, SIFT, SOM, the simulator, TCAL ...) are shown with their
text: `tools/errfiles.py` converts the release's message files.

### 13.4 SPARC, the simulator library compiler

SPARC (V4.05.10, 8 May 1985, from the DESENG03 disk) compiles a model configuration file, `SIF.MCF`, into the
library the simulator reads, `SIF.LIB`. The MCF says, for every library part, which simulator primitive models it
(`R2NAND L2NAND ... : NAND`, `RDFLOP: DFF ...`, PALs and PLAs as expressions) and with what delays. Daisy's demo
scripts run it as `SPARC (SIF.MCF -ON O)`, everything in brackets:

```
python run.py --program SPARC --args "(SIF.MCF -ON O)"
```

with `SIF.MCF` in `emu/root/USER/DAISY`. The demos on the release disks have MCFs: `DESENG08/USER/DTA_DEMO`,
`PAL_DEMO`, `FSMC_DEMO` (which also needs its `PLA_DEF` folder) and `DESENG05/USER/DLS_DEMO`. With the DTA demo's:

```
[/:CO] SIMULATOR PARAMETER COMPILER(SPARC) V4.05.10         23-Nov-26 08:30:00   SIF.MCF Page 1
[/:CO] Constrainer.
[/:CO] Generator.
[/:CO]    Adding library entry for LWTERM.
[/:CO]    Adding library entry for R1INV.
[/:CO]       Aliasing L1INV to R1INV.
...
[/:CO] End of processing
[/:CO] No user errors    No warnings    191K of memory used.
exit: EXEC_TERMINATE_JOB(0x0)
```

and `SIF.LIB` (29,594 bytes) beside the MCF; the PAL and FSMC demos give 9,961 and 7,792 bytes, also without errors.
In the demo flow the library is then copied to `/PROJECT/LIB/SIFT_LIB` for SIFT (section 13.5). Its format
matches the `SIF.LIB` Daisy shipped in `/PROJECT/LIB/SIFT_LIB` (the same header and directory of part names); that
file was built from an MCF not on the disks, so the bytes cannot be compared.

SPARC is written in Pascal; its runtime looks for `/PROJECT PP86.ENV`, which is not on the disks and is not needed.

### 13.5 SIFT, the simulator netlist

SIFT (V4.05.10, 16 May 1985, from the DESENG06 disk) comes after DRINK and SPARC. It reads the linked design
(`TREE.DLNK` and every page's `.DIF`) and looks up each component in SPARC's libraries. For each page it writes
`n.SIF`, a netlist of simulator primitives, and it writes `TREE.SIF` for the design's hierarchy. SOM and the simulator
read these files next. Daisy's demo scripts run the steps in this order:

```
DANCE 1
DRINK 1
SPARC (SIF.MCF -ON O)
COPY SIF.LIB TO /PROJECT/LIB/SIFT_LIB (B)
SIFT - - SIF_CONFIG
```

In the emulator, with a demo's files in `emu/root/USER/DAISY`:

```
python run.py --program DANCE --args "1"
python run.py --program DRINK --args "1"
python run.py --program SPARC --args "(SIF.MCF -ON O)"
copy emu\root\USER\DAISY\SIF.LIB emu\root\PROJECT\LIB\SIFT_LIB\SIF.LIB
python run.py --program SIFT --args "- - SIF_CONFIG"
```

**Where SIFT finds its files.** Two PROFILE entries tell SIFT where to look. Daisy's 4.05.10 `PROF_FIX` added
them, and the emulator's `/PROJECT PROFILE` has them too:

| Entry | Value | What it is |
|---|---|---|
| `$SIFT_COMPONENT_LIB_REF$` | `/PROJECT/LIB/SIFT_LIB SIF.LIB` | SPARC's libraries, searched in order (up to 10) |
| `$SIFT_CONFIGURATION_REF$` | `/PROJECT/CONFIG SIF_CONFIG` | the default configuration (the keywords for timing, type and select) |

`/PROJECT/CONFIG/SIF_CONFIG` and `/PROJECT/LIB/SIFT_LIB/SIF.LIB` are Daisy's own files, from the DESENG05 disk.
Typing just `SIFT` uses the default configuration. `SIFT - - SIF_CONFIG` uses the `SIF_CONFIG` in the design's
folder: the third name on the command line goes to the job's port 5, and SIFT reads its configuration from there.
SIFT searches the listed libraries in turn. The demos copy their own library over `SIF.LIB`, which replaces
Daisy's; to keep both, list the design's library as another line of `$SIFT_COMPONENT_LIB_REF$`.

With the DTA demo:

```
[/:CO] LOGICIAN SIFT VERSION 4.05.10
[/:CO] WARNING: SWITCH IGNORED, SAME AS CMP LIBRARY NAME. BLOCK "@DAISY" PAGE "1" CMP "XCMP18" SWITCH "HRES".
[/:CO] WARNING: SWITCH IGNORED, SAME AS CMP LIBRARY NAME. BLOCK "@DAISY" PAGE "1" CMP "PAL16L8" SWITCH "PAL16L8".
exit: EXEC_TERMINATE_JOB(0x2)
```

and `1.SIF` (12,186 bytes) and `TREE.SIF` (1,042 bytes). These hold the page's signals and flip-flops (`CLK`,
`DFFA!Q` …) and the design's globals and externals. The PAL and FSMC demos also run through: `1.SIF` is 7,464 and
6,588 bytes. No SIFT output from the 1980s is on the disks or in the archives, so the files cannot be checked
against Daisy's.

The trace shows "UTF: Can't read file." twice. That is normal: SIFT reads to the end of
a file, where the last read fails, then goes on.

### 13.6 SOM, the simulator's start-up files

SOM (V4.05.10, 3 May 1985, from the DESENG04 disk) is the last step before the simulator. It reads SIFT's
`TREE.SIF` and the pages' `.SIF` files, and the design's `SOM_MCF`. The MCF has these sections:

- `$SIGNAL_GENERATOR`: the waveforms on the inputs (`@DTA_DEMO 1:CLK = 0:F0 50:F1 100 R 0;`).
- `$INITIALIZE`: starting values for internal states (`@DTA_DEMO 1:XCMP6!QA=F0;`).
- `$DATA`: the PLA programming files.
- `$OUTPUT`: what the simulator records, and where.

SOM writes `IMAGE.SOM` and `T0.SOM`, which DLS (the simulator, section 13.7) loads when it starts. The demo
scripts run it after SIFT:

```
SOM - - SOM_MCF
```

The MCF names the design by its folder (`@DTA_DEMO`) and gives full paths (`/USER/DTA_DEMO MINI.CODE`), so a demo
must be in its own folder under `/USER`. `--dir` sets the job's folder, which is otherwise `/USER/DAISY`. With the
DTA demo copied to `emu/root/USER/DTA_DEMO`, the whole flow is:

```
python run.py --dir /USER/DTA_DEMO --program DANCE --args "1"
python run.py --dir /USER/DTA_DEMO --program DRINK --args "1"
python run.py --dir /USER/DTA_DEMO --program SPARC --args "(SIF.MCF -ON O)"
copy emu\root\USER\DTA_DEMO\SIF.LIB emu\root\PROJECT\LIB\SIFT_LIB\SIF.LIB
python run.py --dir /USER/DTA_DEMO --program SIFT --args "- - SIF_CONFIG"
python run.py --dir /USER/DTA_DEMO --program SOM --args "- - SOM_MCF"
```

SOM's output:

```
patched SOM: somparent
[/:CO] LOGICIAN SOM VERSION 4.05.10
[/:CO] SOM: INITIALIZATION
[/:CO] SOM: PROCESSING MCF
[/:CO] SOM: WRITING IMAGE.SOM
[/:CO] SOM: WRITING T0.SOM
[/:CO] SOM: TERMINATION
exit: EXEC_TERMINATE_JOB(0x2)
```

The DTA demo gives `IMAGE.SOM` (4,880 bytes, which names the output file `/USER/DTA_DEMO SIM.OUT`) and `T0.SOM`
(11,473 bytes, which names the PLA file `MINI.CODE`). SOM only records the PLA file's name; DLS reads the file. The
FSMC demo also runs cleanly. The PAL demo warns "DATA PLANE SIZE GREATER THAN 64K FOR PLA: @PAL_DEMO 1:C1". Its
PLA file, `VLAIF.OUT`, comes from PALVLA (section 13.9). The warning stays when that file is there, and where it
comes from has not been traced; the simulation runs regardless.
None of these files can be compared with Daisy's own output, because none is on the disks.

**The somparent fix.** `run.py` always applies a fix to SOM 4.05 in memory (`patches.py`). SOM finds names like
`XCMP6!QB` with a binary search of the page's name table. When two entries have the same name but different
parents, the search compares the parents' keys. For a top-level name, whose parent is 0xFFFF, that read lands
64 KB past the table's start, outside the table, in whatever memory is there. Both SIFT's sort order and SOM's own
code treat 0xFFFF as the highest parent. The emulator has 0 at that address, so without the fix the search went the
wrong way. SOM then reported "SFS 18: Signal name not found in page" for the DTA demo's
`XCMP6!QB`. The fix checks for 0xFFFF first. The program file is not changed.

### 13.7 DLS, the logic simulator

DLS (V4.05.10, 3 May 1985, from the DESENG04 disk) loads SOM's `IMAGE.SOM` and `T0.SOM` and simulates the design.
Its display shows the signals as a logic analyser would. It is interactive: it prompts `DLS >` and you type
commands. Run it with `-i` to type them yourself, or give them with `--keys`.

**Daisy's DLS demo** (`DESENG05/USER/DLS_DEMO/MICRO`) is a small 8-bit microprocessor: ALU, control, RAM, ROM,
timer and I/O blocks, two levels deep. Its `DLS.DEMO` script runs the whole chain. Copy the folder to
`emu/root/USER/DLS_DEMO/MICRO`, copy its `NESTED` file to `emu/root/PROJECT`, and then:

```
python run.py --dir /USER/DLS_DEMO/MICRO --program DANCE --args "1 (T,N)"
python run.py --dir /USER/DLS_DEMO/MICRO --program DRINK --args "-"
python run.py --dir /USER/DLS_DEMO/MICRO --program SPARC --args "(SIF.MCF -ON O)"
copy emu\root\USER\DLS_DEMO\MICRO\SIF.LIB emu\root\PROJECT\LIB\SIFT_LIB\SIF.LIB
python run.py --dir /USER/DLS_DEMO/MICRO --program SIFT --args "- - SIF_CONFIG"
python run.py --dir /USER/DLS_DEMO/MICRO --program SOM --args "- - SOM_MCF"
python run.py --dir /USER/DLS_DEMO/MICRO --program DLS --keys "GET FMT.DLS\rVI 0 100\rRUN 10000\rST 0\rW\r" --png wave.png
```

DLS reports `TOTAL NUMBER OF GATES = 1411`, runs to time 10000, and WAVE shows the signals that `FMT.DLS` lists:

![DLS WAVE display of the MICRO demo](images/31_dls_micro.png)

The processor runs the program in `PROG_ROM`. The bus shows the bytes fetched from addresses `001` to `009`
(`1B F0 1C F8 20 07 14 05 03`, exactly the ROM file's contents), and then the loop back to `003`. The accumulator
counts `F0`, `F1`, `F2`, `F3`, and output port P1 follows it. DLS warns "RAM … WAS NOT LOADED FROM FILE" because
the demo gives no initial contents for the RAM (SOM warns about that too).

The FSMC demo also runs, after its state machine has been made with FIG, FSMC and MINI (section 13.8). The state
machine steps through the states MINI's table gives, and C0 and C1 follow:

![DLS WAVE display of the FSMC demo](images/32_dls_fsmc.png)

**The commands the demos use**:

| Typed | Command | What it does |
|---|---|---|
| `GET FMT.DLS` | GET | loads the display format: the signals to show, their order and radix |
| `VI 0 100` | VIEW | the time window to show |
| `RUN 10000` | RUN | simulates up to that time; the status line counts the time |
| `ST 0` | START | the starting time of the display |
| `W` | WAVE | shows the waveforms (prompt `WAVE>`; PLACE, Ctrl+P, goes back) |
| `QUIT` | QUIT | asks "DO YOU WANT TO SAVE? (Y/N)" and ends |

DLS completes a command name when you type a space after it (`VI ` becomes `VIEW >> `). The other commands are in
its menu: INITIALIZE, CHANGE, DRAW, DISPLAY, SET, BREAK, FORMAT, LIST, TRIGGER, ACQUIRE, PUT, SAVE, PROBE, HISTORY,
DUMP and more. They have not been tried. The console shows the session as on the workstation (`DLS > VIEW >> 0 100`,
`DLS > RUN >> 10000`, and `WAVE>` while the waveforms are up).

**In the live window:**

```
python live.py --program DLS --dir /USER/DLS_DEMO/MICRO
```

The window shows the waveforms above and the console below. The panel on the right lists the commands. Type a
command and press RETURN; a space after a command name completes it.

**What DLS needed.**
- Its configuration, menu and font (`/PROJECT DLS_CONFIG`, `DLS_MENU` and `VLA.FONT`, from DESENG05), which the
  PROFILE already named.
- Several Maestro services that only DLS uses: reading a file line by line, direct (positioned) file access for
  its trace file in `/TEMP`, the free space on the disk, the `/TEMP` work files, and a font query.
- Two corrections to services the other programs already used:
  - **The command line's own key table.** DLS reads a command with a key table of its own, in which RETURN means
    "parse the command" and a space completes the command name. The emulator used the console's table instead, so
    every command was rejected with "SIM E 189: This command is not yet implemented".
  - **Symbol-table text fields.** A field of type C in a symbol-table file (such as `NESTED`) keeps the blanks
    before it, as Maestro reads it. SOM relies on this to find the folders of the processor's nested cells (`CELLS/74LS181`).
    Without it, SOM could not change to those folders and stopped with "SFS 22: Invalid signal number".

The display is drawn in DLS's own window (display unit 1, in text mode with its colour map). `--png` saves it.
DLS's colour map leaves the console's text colour black. Where that colour comes from on the workstation has not
been traced, so the emulator draws the console text white in that case.

### 13.8 FIG, FSMC and MINI, state machines from a drawing

These three tools (all V4.05.10, May 1985, from the DESENG08 disk) turn a state diagram drawn in DED into a PLA.
- **FIG** reads the DANCEd and DRINKed diagram and writes a state-machine description.
- **FSMC** compiles that description into a truth table.
- **MINI** minimises the table into the PLA file that SOM and DLS load.

Daisy's FSMC demo (`DESENG08/USER/FSMC_DEMO`) draws its state diagram in the `PLA_DEF` folder. Its script, step by
step, with the demo copied to `emu/root/USER/FSMC_DEMO`:

```
CHA -PLA_DEF                  (the next five steps run in /USER/FSMC_DEMO/PLA_DEF)
DANCE 1                       python run.py --dir /USER/FSMC_DEMO/PLA_DEF --program DANCE --args "1"
DRINK 1                       python run.py --dir /USER/FSMC_DEMO/PLA_DEF --program DRINK --args "1"
FIG TO 1.FSM                  python run.py --dir /USER/FSMC_DEMO/PLA_DEF --program FIG --args "TO 1.FSM"
FSMC (1.FSM PLA_OUT)          python run.py --dir /USER/FSMC_DEMO/PLA_DEF --program FSMC --args "(1.FSM PLA_OUT)"
MINI (PLA_OUT PLA_MIN)        python run.py --dir /USER/FSMC_DEMO/PLA_DEF --program MINI --args "(PLA_OUT PLA_MIN)"
CHA +                         (back to /USER/FSMC_DEMO)
SPARC, DANCE 1, DRINK 1, SIFT, SOM and DLS as in sections 13.4-13.7, with --dir /USER/FSMC_DEMO
```

FIG writes `1.FSM`, the diagram as text:

```
FSM  PLA_DEF;
INPUTS   READBUF, DATAIN, DATAOUT;
OUTPUTS  BUF_FULL, C0, C1;
STATE  C_BUF  0000;
   C0;
   C1;
   IF DATAIN THEN
      NEXTSTATE C_BUF;
   ELSE
      NEXTSTATE W1;
...
```

It has 13 states (B_FULL, C_BUF, W1 to W11). FSMC ("Parsing... Analyzing... Producing Truth Table...") writes
`PLA_OUT`: 17 rows of inputs, present state and next state (4 bits) and outputs. MINI reports "7 inputs, 7 outputs,
17 function product terms … The final output includes 16 product terms. 1 product terms were removed" and writes
`PLA_MIN`. In DLS (image 32 above) the machine starts in state 0000 (C_BUF, with C0 and C1 high). When DATAIN falls
at 500 it goes to 1101, then 0001, then 1110, where C0 rises: the rows of MINI's table, in order. None of the three
tools needed anything new from the emulator.

### 13.9 PALVLA, the PAL assembler

PALVLA (V4.05.10, 8 May 1985, from the DESENG08 disk) assembles PAL equations into the PLA file that SOM and DLS load.
Daisy's PAL demo (`DESENG08/USER/PAL_DEMO`) is the FSMC demo's buffer controller again, this time written by hand as
PAL equations in `DEMO.ASM`. Its script starts with `PALVLA (DEMO.ASM)`:

```
python run.py --dir /USER/PAL_DEMO --program PALVLA --args "(DEMO.ASM)"
```

```
[/:CO] DAISY PALVLA COMPILER V4.05.10  23-Nov-26 20:35:00   DEMO.ASM         Page 1
[/:CO]  Copyright (C) 1985 DAISY SYSTEMS Corporation.
[/:CO] File VLAIF.OUT written.
```

PALVLA finds the PAL device descriptions through `$PAL_TAB_REF$` in the PROFILE. The emulator's PROFILE has the
entry that Daisy's 4.05.10 PROF_FIX adds, `/PROJECT/LIB/FSM_LIB PAL.TAB`, and `PAL.TAB` itself from DESENG08.
Without them PALVLA stops with "Unable to open file: PAL.TAB". The rest of the script (SPARC, DANCE, DRINK, SIFT,
SOM, DLS) then runs as for the other demos. DLS loads 152 gates. Its C0 and C1 waveforms are the same as the FSMC
demo's (image 32), as they should be for the same controller. Its state bits differ because the PAL encodes the
states differently.

![DLS WAVE display of the PAL demo](images/33_dls_pal.png)

SOM warns "DATA PLANE SIZE GREATER THAN 64K FOR PLA: @PAL_DEMO 1:C1". The simulation runs regardless. Where the
warning comes from has not been traced.

### 13.10 DTA, the testability analyser

DTA (V4.05.10, 8 May 1985, from the DESENG08 disk) measures how hard each signal of a design is to control and to
observe. For each signal it reports the combinational and sequential 0- and 1-controllability and observability
(CC0, CC1, SC0, SC1, CO, SO). It can also choose where test points would help most. It reads SOM's files, so it
comes at the end of the DTA demo's script, after SOM:

```
python run.py --dir /USER/DTA_DEMO --program DTA --keys "N\rR0\rAB1 1\rR0\r\x1a\rE\r"
```

DTA asks one-key questions and acts on the key at once:
- **N:** answers "RESTART ? (Y/N)". DTA then builds its tables from the library, `NESTED`, the `.SIF` files and SOM's
  `IMAGE.SOM` and `T0.SOM`, and prints its testability report.
- **R with range 0:** lists the six figures for every signal.
- **A, then B, then `1 1`:** asks for one input and one output test point, found by binary search. DTA reports "THE
  OPTIMAL INPUT POINT IS @DTA_DEMO 1:XCMP81!6Q" and "THE OPTIMAL OUTPUT POINT IS @DTA_DEMO 1:XCMP81!PHONY". The
  improvement column shows 49 to 72 % for the six figures, 65 % on average.
- **E:** exits.

The demo script types RETURN after each letter, so DTA shows its menu once more with an empty answer. The
workstation would do the same with this script. DTA uses only the console. Its `DTA_LIB` comes through
`$DTA_LIB_TAB_REF$`, now `/PROJECT/LIB/DTA_LIB DTA_LIB` as PROF_FIX sets it, with the file from DESENG08. DTA reads
its answers with a plain GIO_READ on the console. Maestro sends such a read to the same line editor as GIO_READ_TRANSLATE, and so does the emulator now.

### 13.11 TIN, simulation results to tester vectors

TIN is a library for user programs. It reads DLS's output file and a control file that describes the tester's pins,
and turns each simulation cycle into a test vector. Daisy shipped it with an example program, TIN_DEMO (source in
`/USER/TIN/PAS/TIN_DEMO.P`, built program on the DESENG06 disk). The TIN demo (`DESENG06/USER/TIN/EXAMPLE`) is a
register design two levels deep. Its script runs the usual chain (with `COPY NESTED TO /PROJECT`), then DLS, whose
`SOM_MCF` asks for an output file `DLS.OUT`, and finally:

```
python run.py --dir /USER/TIN/EXAMPLE --program TIN_DEMO --args "DLS.OUT TIN_MCF (E)"
```

**DLS's output matches Daisy's.** The demo folder on the disk already contains a `DLS.OUT`, which looks like DLS's
output from when Daisy made the demo. The emulator's DLS writes the same 211 data rows (every one of 28 signals at
every time step, H, U and `-` states included). Only the header lines that name the signals differ. The emulator
writes the names listed in the `SOM_MCF` (`@EXAMPLE/REGISTER 1:DBUS7`). Daisy's file names each net by one of its
other names (`@EXAMPLE 1:DBUS7`; for the register outputs `@EXAMPLE/REGISTER/BLK8 1:XCMP6`). Why the two differ has
not been traced. The shipped file may come from an earlier release: TIN_DEMO's source says V4.05.05.

TIN_DEMO lists the control file (pin numbers, names, directions, stimulus and strobe timing) and then writes the
tester program:

```
LSET DA 1111000000 0011111111 ;
LSET MA 0000000000 0000000000 ;
ENABLE  MA,DA;
SET F   1010000000 0010101010 ;
LSET DB 1111000000 0000001111 ;
LSET MB 0000010111 1111110000 ;
ENABLE  MB,DB;
SET F   0101000101 0111111111 ;
...
```

**Where command-line names go.** TIN_DEMO settles how a command's names reach the program:
- The first name goes to port 4 and the second to port 5. TIN_DEMO reads `DLS.OUT` from port 4 and `TIN_MCF` from
  port 5.
- A name after `TO` goes to port 6.
- Daisy's `SIFT - - SIF_CONFIG` and `SOM - - SOM_MCF` forms put the name on port 5.

This comes from Maestro's command parser. It gives each plain name the next input number and each `TO` name the next
output number, and Maestro then maps inputs 2 and 3 to ports 4 and 5 and outputs 4 and 5 to ports 6 and 7. How the
parser counts a lone `-` has not been traced; the `- - NAME` form is taken as the demos and the release letter use
it. Ports that the command line leaves empty get Maestro's defaults (`:NULL` on ports 5 and 7).

### 13.12 TCAL, timing calculation

TCAL is a library for user programs that work out the delays of a design from its loading (capacitance, drive,
fan-in, fan-out) and write them into SOM's `IMAGE.SOM` before simulation. Daisy's example program is TCAL_DEMO (source
`/USER/TCAL/PAS/TFUN.P`, built program on the DESENG07 disk). The TCAL demo (`DESENG07/USER/TCAL/EXAMPLE`) is a
keyboard encoder with counter, multiplexer and synchroniser blocks.

Its script first edits `/PROJECT PARAM` with SED (section 13.15). The edit renames the reserved parameter
numbers 90 to 95 to CAP, DRIVE, FANIN, FANOUT, PAD and LAYOUT_CAP, the names its `SIF_CONFIG` asks SIFT to extract.
Section 13.15 shows how to run it, or make the change by hand in `emu/root/PROJECT/PARAM` (keep a copy: the script
saves the old one as `PARAM.OLD`).
Without it, SIFT stops with "ERROR 29: Missing reserved param". Then:

```
python run.py --dir /USER/TCAL/EXAMPLE --program DANCE --args "1 (T)"
python run.py --dir /USER/TCAL/EXAMPLE --program DRINK --args "-"
python run.py --dir /USER/TCAL/EXAMPLE --program SPARC --args "(SIF.MCF -ON O)"
copy SIF.LIB to /PROJECT/LIB/SIFT_LIB, then SIFT - - SIF_CONFIG and SOM - - SOM_MCF as before
python run.py --dir /USER/TCAL/EXAMPLE --program TCAL_DEMO --args "IMAGE.SOM ('SLOW')"
python run.py --dir /USER/TCAL/EXAMPLE --program DLS --keys "GET FMT\rINIT 10000\rVI 0 400\rRUN 35000\rST 0\rW\r"
```

TCAL_DEMO prints six delay figures for every signal. They are 0 for the inputs, and 204, 102, 204, 204, 102, 204
for a typical net, up to 340 for the most heavily loaded. It ends with "DELAY CALCULATION COMPLETED. TOTAL NUMBER OF
ERRORS FOUND = 0". DLS then simulates with those delays: the scan counter steps 1 to E, a key press raises KD, and
the encoded key appears on Z_BUS and is latched.

![DLS WAVE display of the TCAL demo](images/34_dls_tcal.png)

### 13.13 DTV, the timing verifier

DTV (V4.05.10, from the DESENG10 disk) is run like DLS and has the same commands, but looks for timing errors. Buses
also show states such as `ss` and `cc` as well as values; their meaning is not documented on the disks (*stable* and
*changing* is a guess). Daisy's script `DTV.DEMO` is for the same 8-bit processor as the DLS demo. Follow
section 13.7 as far as SIFT, then give SOM the other configuration file:

```
python run.py --dir /USER/DLS_DEMO/MICRO --program SOM --args "- - SOM_MCF.DTV"
python run.py --dir /USER/DLS_DEMO/MICRO --program DTV --keys "GET FMT.DTV\rVI 0 25\rRUN 10000\rST 0\rW\r" --png dtv.png
```

DTV reports "TIMING ERRORS FOUND" and draws the waves:

![DTV WAVE display of the MICRO demo](images/41_dtv_micro.png)

The ROM bytes `1B F0 1C F8 20 07 14 05` are fetched in the same order as in DLS. There is no DTV output of Daisy's to
compare the rest with, and the errors it found have not been looked at. SOM writes over the files it made for DLS, so
run SOM again with `SOM_MCF` before going back to DLS.

In the live window: `python live.py --program DTV --dir /USER/DLS_DEMO/MICRO`.

### 13.14 DMLC and DMLI, the DML language

DML is a small Pascal-like language for programs that write text files. DMLC (from the DESENG05 disk) compiles a
program and DMLI runs it:

```
python run.py --dir /USER/COMP --program DMLC --args "MCF.DML TO MCF.OBJ"
python run.py --dir /USER/COMP --program DMLI --args "MCF.OBJ TO MCF_LOG"
```

`MCF.DML` is Daisy's own, from `PROJECT/COMP` on the 1983 "verif" disk; copy it to `emu/root/USER/COMP`. It writes a
file of commands, and Daisy's copy of that file, `MCF_LOG`, is on the same disk: the one made here is the same, byte for
byte. The 1983 and the 5.01 versions of DMLC and DMLI give the same file too.

The compiled files have the same length, 1,457 bytes, but differ in 751 of them. In 741 of those the file made here has a
zero, where Daisy's has scraps of what was in the workstation's memory before, such as pieces of error messages. The
other ten have not been explained.

DMLC prints the source with line numbers on the console. The 1983 disk "dtv_1" has ten more programs, in `DTV_MODELS`. They have not
been tried.

### 13.15 SED, the stream editor

SED (V1.01.00, from the DESENG03 disk) is a stream editor after the one in Unix, with a command language of its own: `--args "(H)"`
prints its help. `SED TEXT COMMANDS` edits the file TEXT as the file COMMANDS says. Daisy's TCAL demo uses it to
rename six parameters. The commands are in its script `TCAL.DEMO`, between the line `TYPE TO TCAL.TMP` and the Ctrl+E that
follows `LAYOUT_CAP  95,`. Put those lines in a file `TCAL.TMP` (lines end with CR alone), and then:

```
python run.py --dir /USER/TCAL/EXAMPLE --program SED --args "/PROJECT/PARAM TCAL.TMP (W I L 3)"
```

Exactly six lines change, `DAISY_RES16` to `DAISY_RES1B`, which become CAP, DRIVE, FANIN, FANOUT, PAD and LAYOUT_CAP. The
option W writes over the input; the old file is kept as `PARAM.BAK`.

### 13.16 SING, state machines in the 1983 way

SING (V4.09.10, from the DESENG02 disk) walks through a linked drawing and writes a text file as a *master control file*
and a set of compiled DML models tell it. Daisy's 1983 "hwcomp" disk has a complete example, `USER/FSM`: a state diagram,
the control file `FSM_MCF`, four models and the script `MAKE_PLA`. With it SING does the job that FIG does in section 13.8.
Copy `USER/FSM` to `emu/root/USER/FSM` and `PROJECT/FSM_LIB.REV1` to `emu/root/PROJECT`, and then:

```
python run.py --dir /USER/FSM/EXAMPLE1/PLA_DEF --program DANCE --args "1 (T,N)"
python run.py --dir /USER/FSM/EXAMPLE1/PLA_DEF --program DRINK --args "-"
python run.py --dir /USER/FSM/EXAMPLE1/PLA_DEF --program SING --args "1 /USER/FSM/MCF/FSM_MCF"
python run.py --dir /USER/FSM/EXAMPLE1/PLA_DEF --program FSMC --args "(LANGUAGE.SING PLA_OUT)"
python run.py --dir /USER/FSM/EXAMPLE1/PLA_DEF --program MINI --args "(PLA_OUT PLA_MIN)"
```

SING writes `LANGUAGE.SING`, and FSMC and MINI accept it. The 1983 SING (V4.05.00) writes the same file, byte for byte.
It is the state machine of the 1985 FSMC demo: FIG's `1.FSM` has the same inputs, outputs, 13 states and steps, and only the
layout and order differ. (`MAKE_PLA` gives FSMC and MINI their file names without brackets, with `TO`. The 4.05.10
versions want them in brackets.)

### 13.17 The simulators of 1983 and 1984

`--disk` takes a program from another floppy: the folder in `Disk_Images/extracted`, or the last part of its name. Two older
sets of the simulator are on the disks:

| `--disk` | Programs |
|---|---|
| `daisy_verif` (1983) | SIFT, SOM and DLS 4.00.00 |
| `VSS_4.4.1` (1984, two floppies) | SIFT and SOM 4.04, DLS and DTV of release 4.4.1 |

Both sets want the linked design in the form that the 1983 DRINK writes, so take DANCE (4.04.00) and DRINK (4.07.00) from
`daisy_dms`. They do not use SPARC: SIFT reads the part definitions itself.

Daisy's example from the same time is `USER/FSM/EXAMPLE1` on the "hwcomp" disk, a chip that takes in eight bits one after the
other. First make its logic array, `PLA_MIN`, with the commands of section 13.16. Then:

1. Add these lines to the end of `emu/root/PROJECT/PROFILE` (its lines end with CR only). SIFT 4.05 no longer uses them:

   ```
   $SIF_MCF_REF$
   /USER/FSM/EXAMPLE1 SIF_MCF
   $END$
   ```

2. Copy `DLS_CONFIG` into `emu/root/PROJECT`, after saving the one there: `PROJECT/DLS_CONFIG` of `UNK01__VSS_4.4.1` or of
   `daisy_verif`. With another release's file DLS stops with "SIM E 203: Illegal configuration variable was encountered".
3. For 1983 only, copy `SIF_MCF` and `SOM_MCF` from `emu/manual/example1_1983` over those in `EXAMPLE1` (see below).
4. Run the programs, here those of 1983. For 1984 put `VSS_4.4.1` in place of `daisy_verif`:

   ```
   python run.py --dir /USER/FSM/EXAMPLE1 --disk daisy_dms --program DANCE --args "1"
   python run.py --dir /USER/FSM/EXAMPLE1 --disk daisy_dms --program DRINK --args "1"
   python run.py --dir /USER/FSM/EXAMPLE1 --disk daisy_verif --program SIFT --args "- - SIF_MCF"
   python run.py --dir /USER/FSM/EXAMPLE1 --disk daisy_verif --program SOM --args "- - SOM_MCF"
   python run.py --dir /USER/FSM/EXAMPLE1 --disk daisy_verif --program DLS --keys "GET FMT\rVI 0 50\rRUN 10000\rST 0\rW\r" --png waves.png
   ```

![DLS of 1983](images/42_dls_1983.png)

The bits shift into `SP`, `BUF_FULL` goes high after the eighth, and `READBUF` clears it. DTV 4.4.1 takes the same commands as
DLS and shows no timing errors here.

**The changed files.** The example's own `SIF_MCF` was written for a later SIFT than the one of 1983. SIFT 4.00 does not know the
words `SELECT_KEYWORD` and `DTV_PARAM_KEYWORD`, delays for single pins, timing checks, or a part inside an expression. SOM 4.00
does not know `TIMING_CHECK`. The files in `example1_1983` are our rewrite without these. `SP_PLA` is a plain `PLA`, and the
flip-flops of the LS194 are written as gates. The logic is Daisy's, but the delays are one set for each part.

**A check.** With the rewritten files both DLS versions show the same 15 signals, and the clock, changing at the same times
from 150 to 9150. The bus `SP` was compared by eye only. No output of Daisy's for this example is on the disks.

### 13.18 DTV of 1983, the first timing verifier

DTV V3.4 is on the four `daisy_dtv` disks. Unlike the later DTV (13.13) it takes no commands: it reads a description of the
circuit and a control file, and writes a report.

Daisy's example is a 3-bit counter. Copy the folder `USER/CNTR` of `daisy_dtv_1_cpy1` into `emu/root/USER`, then:

```
python run.py --disk daisy_dtv_1_cpy1 --program DTV --dir /USER/CNTR --args "DTV.SRC DTV.MCF TO DTV.OUT"
```

Without `TO` the report goes to the console. The lines of all these files end with CR only.

| File | What it holds |
|---|---|
| `DTV.SRC` | the circuit: its gates and flip-flops with their delays, the signal names, and the minimum pulse widths and setup and hold times to check. It is ready made |
| `DTV.MCF` | the control file: the cycle time, the length of a phase (the unit for `P` in the case file), wire delays, and the names of the next two files. `-` before a name is taken as the job's folder |
| `DTV.CASE` | what the inputs do. `T 0:0` is low from time 0, `T 0:S` is steady at an unknown level, and `P 2` is high during phase 2. Several `$CASE_ANALYSIS` blocks are verified one after the other; `DTV_MODELS/DTV.CASE` has two |
| `DTV.PLOT` | which signals to print, and the characters for their states |

Options go in brackets after the names: `(M1,XREF)`.

| Option | Effect |
|---|---|
| `M0` to `M6` | progress messages |
| `XREF` | cross-reference lists: what drives each signal, and what it drives |
| `STAT` | run-time statistics |
| `WAIT` | wait for a key before starting |
| `HELP` | list the options; nothing is verified. `WAIT` is not in the list |
| `M7` to `M9`, `VECT`, `EVAL` | dumps for finding faults in DTV itself |

The report for the counter lists six setup and hold errors and a spike, then the signals at each time one of them changes:

```
  CLOCK, "CLK", RISES AT   363
  DATA , "IN0", SHOULD BE STABLE FROM   343 FOR    27 TIME UNITS
```

This one can be checked by hand. The clock before rises by 285, the flip-flop takes up to 40 and the two gates after it 15 each, so
`IN0` settles at 355, after 343. The counter counts through its eight states. There is no report of Daisy's to compare with.

Disks 2 to 4 hold descriptions of common logic parts, `INCLUDE/74LS138` and so on. Each is only a fragment, without the
`$EXTERNAL` and `$PAGE` parts that DTV needs around it.

DTV was linked with Maestro 3.0, which is lost. `emu/maestro3.py` takes the place of the routines it calls (`OS_CALLS.md`,
"MAESTRO V3.0"). It also runs from Maestro's command shell (section 18), if its file is copied to `/SYSTEM/COMMANDS0` under a
name of its own, such as `DTV83`.

## 14. Limitations of the emulator

- **HELP reads its files from the disk folder** (`root/SYSTEM`), as it does on a Logician without a network. A folder
  without them, for example an older copy given with `--root`, makes DED say "Cant help, check that file /SYSTEM HELP.NODE
  exists and ETHERNET is up". Copy `SYSTEM` from `emu/root` into it.
- **EXIT and QUIT end the session.** EXIT saves the page and ends the job (the status line says "DED exited:
  EXEC_TERMINATE_JOB"). Close the window and start it again to go on. On the workstation the command shell came back;
  start DED from `maestro_live.py` (section 18) to have that.
- **The cursor follows the mouse only while DED waits for keys.** During a long command it catches up afterwards.
- **No PLOT output.** The rasterizer, a separate Maestro task, is not emulated. DED says "The screen will be rasterized" or "A
  graphic side-file will be written", then reports an error, and writes no file.
- **Reverse video** shows each colour's complement. Maestro leaves that to the display, so the real colours are not known.
- **OUTPUT CONTROL** does not hold the output.
- **Blinking** is shown with a guessed rate (half a second).
- **The soft keys are installed by the window**, not by DED (section 12).
- **DED's messages** are shown only in the status line, not on a message display.
- **Report files** (`REP`, `1.INFO`) are saved in the directory DED names, under `emu/root`.

## 15. Known DED bugs, and the fix

Daisy's letter for release 4.05.10 lists these problems; all occur here, because this is DED's own code:

| Bug | What happens | What to do |
|---|---|---|
| Moving a connector that has a bus attached by quick-screen editing | the bus is rerouted wrongly; wires tapping it point at a net that no longer exists. VALIDATE reports "ENDPOINT_ID … is NONEXISTANT". INFORM on such a wire crashed the workstation; here it shows an empty row | reroute the wires and the bus. Do not INFORM those wires first |
| Deleting a bus segment, then attaching wires to the bus by quick-screen editing | the wires stay unconnected | BUNDLE, SELECT the bus, Enter |
| A segment edit (`G` MACRO) of a wire or bus ending on a block | the arrow at the block end becomes garbage | re-assign the attribute, or run `live.py --fix endglyph` |
| Placing a block pin | every wire and bus on the block loses its attribute | re-assign the attributes after adding pins |

**`--fix endglyph`** repairs the third bug in DED's code as loaded, without changing DED's file. After a segment
edit DED then writes the end glyphs again. One difference remains: an end that had the *default* arrow gets the
*explicit* arrow of the same direction (for example 7A instead of 5E), because DED's data does not record
whether the attribute was a default.

## 16. Troubleshooting

| Symptom | Cause, and what to do |
|---|---|
| "Unknown request, try hitting SNAP button and using MENUs" | the word is not a DED command, or the previous command is still waiting for its EXECUTE. Press Ctrl+X (CANCEL) and type the command again |
| "Range of coordinate is outside of schematic size" | text before a button that is not a coordinate, e.g. `WIRE` MARK. End the command word with Enter or a space |
| "No design object is selected, cannot perform operation" | a button that needs a selection, pressed with nothing selected. SELECT first |
| "The router is unable to reach this frame" | ROUTE's SELECT was used on a block or a part. PLACE a point on it instead (section 17.2) |
| "OK to proceed?" comes back after Enter | UPDATE wants the letter `Y` (section 17.5) |
| "Please place the group" | READ needs a PLACE before its last Enter |
| A command seems to do nothing | it is waiting for its second Enter (section 6) |
| SAVE saved under a strange name | `SAVE` Enter followed by more text: the text became the file name. Use `SAVE ` Enter |
| Names come out wrong | DED's names need capitals; do not use `--lowercase` for names |
| "Object is out of page bounds" | the part or block would stick out of the page; place it further in. With typed coordinates, EXTRACT first puts the part at the cursor, so the cursor must also be somewhere it fits (section 9.1) |
| "Cannot name wire" | a global name (VCC, GND) given through a wire without a free end. SELECT next to the net's free end (section 7.4). NAME stays open afterwards: CANCEL it |
| "Please IDENT over an existing pin or parameter text" | IDENTIFY missed the pin's end point (section 9.4) |
| "No design object found at cursor location" | nothing at the point. For a further note line, type the point before EXTRACT; for the border, SELECT one of its lines (section 9.4) |
| A second note replaced the first | a further line needs EXTRACT after the SELECT (section 9.4) |
| An archive drawing does not open | it was copied without unwrapping (section 10.1) |
| The window is taller than the screen | use a smaller `--scale` (the window is 1001 × 835 pixels at scale 1, plus the status line and key panel) |
| The bottom of the drawing is hidden | the menu is shown over it. Ctrl+T hides the menu |
| The status line says "stopped" | DED has left (EXIT) or the emulator met something it does not emulate. `--log FILE` shows what |

## 17. Command reference

Every DED command, with its keys. The sequences are from Daisy's own help for this version of DED (4.05.10), and nearly
all were tried in the emulator. The text says where something failed. To read the full text of a command, use `HELP` (section 17.1).

How to read the tables:

- `BL` in **BL**OCK is the shortest form DED accepts.
- **Enter starts the command and Enter carries it out.** The tables leave both out: "PLACE, MARK" under BLOCK means
  `BLOCK` Enter, PLACE, MARK, Enter.
- *name* SELECT means: type the name, then press SELECT. Without a name, the button takes the object under the cursor.
- `D` MACRO means: type the letter, then press MACRO (Ctrl+A).
- The help calls IDENTIFY `{IDENT}` and CONFIRM `{CONF}`. They are Ctrl+I and Ctrl+R (section 5).

### 17.1 HELP

`HELP` Enter opens Daisy's help. The text is above, and a menu with three columns is below: the four options and the topics
chosen so far, the current topics, and the topics under the last one chosen.

![Daisy's help](images/43_ded_help.png)

*`HELP` Enter: how to use the help, and DED's topics.*

| To | Do |
|---|---|
| see the next page ("Want to see more?") | Enter. Any other choice also ends the question; CANCEL stops the text |
| open a topic | SELECT it with the mouse, or move the cursor to it and press SELECT |
| go back | SELECT an earlier topic in the left column |
| save the text to a file | `L` Enter, then a file name. What you read from then on goes to the file; `L` Enter again stops it |
| go back to the drawing | `E` Enter |

![Help for BLOCK](images/44_ded_help_block.png)

*The help for BLOCK, from DED Commands. Keys: `HELP\r{CANCEL}{pick DED Commands}{SELECT}{pick BLOCK}{SELECT}`.*

The topics are the commands, design objects, the PROFILE file, action keys, quick-screen editing, the keystroke file, the
tablet, primitive functions, automatic macros, command macros, and how objects are named. The files are in
`root/SYSTEM/GEN_HELP` and are ordinary text (lines end in CR).

### 17.2 Drawing

| Command | To | Keys |
|---|---|---|
| **BL**OCK | create | PLACE a corner, MARK the opposite one |
| | move / copy | SELECT (or *name* SELECT), PLACE / EXTRACT (or *name* EXTRACT), PLACE |
| | change the size | SELECT, then MARK or PLACE |
| | delete | SELECT, `D` MACRO |
| **WI**RE | create | PLACE the start, MARK each corner and the end |
| | go on with a wire | IDENTIFY it near the end, MARK… |
| | move a segment | the cursor on it, `G` MACRO, PLACE (section 8.3) |
| | take back a part | MARK back along the wire |
| | set the arrow at a block | `I`, `O`, `B` or `T` MACRO (section 9.3) |
| | delete | IDENTIFY, `D` MACRO: that wire. SELECT, `D` MACRO: the whole net |
| **BU**NDLE | | as WIRE, for buses |
| **RO**UTE | join points | PLACE on each point, CONFIRM |
| | join nets | SELECT each wire or bus, CONFIRM |
| | options, at any time | `B` MACRO a bus, `W` MACRO a wire (the default), `I` MACRO one connection at each Enter, `C` MACRO all at once again |
| **CO**MPONENT | place a part | `/`*name* EXTRACT, PLACE; MARK changes the origin |
| | move / copy | SELECT, PLACE / EXTRACT, PLACE |
| | turn | `RR` or `RL` MACRO right or left, `FH` or `FV` MACRO flip |
| | delete | SELECT, `D` MACRO |
| **PI**N | put a pin on a block | PLACE, then five values, each ended by DEFINE: name, number, type, attribute, width. CONFIRM keeps the value shown |
| | move / delete | SELECT, PLACE / SELECT, `D` MACRO |
| **CE**LL | frame part of the page | PLACE, MARK (a dashed box). Change it and delete it as a block. A part or block with `LREF` set to the cell's name and `CTL` set to `N` is detailed by what is in the cell |
| **DE**LETE | delete anything | SELECT the objects, or *name* SELECT |

![ROUTE](images/45_route.png)

*ROUTE from the left block to the right one. Keys: `ROUTE\r30,35{PLACE}70,50{PLACE}{RESTORE}\r`. The wire crosses the block
between them. Daisy's help says so too: "the ROUTE command does not provide obstacle avoidance".*

- **SELECT in ROUTE is for nets.** On a block or a part it gives "The router is unable to reach this frame" (error 298).
  Use PLACE on the point you want.
- **SELECT and PLACE in ROUTE are switches.** Pressing again on the same thing takes it off the list.
- **A named block has a directory.** Deleting the block deletes the directory if it is empty. If it holds pages, DED says
  "File erase failed" and you must delete them first, in Maestro.

### 17.3 Text: names, notes, parameters

| Command | To | Keys |
|---|---|---|
| **NA**ME | name a net, part or block | SELECT, *name* DEFINE, PLACE. MARK above the origin writes it upwards |
| | name one wire of a net | IDENTIFY instead of SELECT |
| | copy a name to another object | SELECT or IDENTIFY the first, EXTRACT, then SELECT or IDENTIFY the second |
| | edit it | SELECT, DEFINE, change the text on the line, DEFINE |
| | delete it | SELECT, `D` MACRO |
| **NOT**E | | as NAME, up to 256 characters. A further note on the same object: section 9.4 |
| **PARA**METER | set | SELECT or IDENTIFY, `/`*type* EXTRACT, *value* DEFINE, PLACE. Edit and delete as NAME |

Names have up to 15 characters (block names 10): capitals, digits, `_` and `~`. Values have up to 64. Two types matter for
the programs after DED:

- **`CTL`** says what a block or part is. `N` is nested: it is detailed by pages of its own. `T` is terminal: it is the end
  of the hierarchy. Only `N` without `T` lets CHANGE go inside. There are also `I` inhibit, `C` contention, `P` physical
  connector and `B` bundle value.
- **`CONTS`** lists a bus's signals, for example `ADR(0:3)`, up to 256 of them.

### 17.4 Looking and finding

| Command | To | Keys |
|---|---|---|
| **F**IND | find an object | *name* SELECT. Before it, `C`, `BL`, `BU`, `E` or `W` DEFINE looks only at components, blocks, buses, externals or wires |
| | go on | MACRO goes to the next one; `B` MACRO shows it at full size, `L` MACRO goes back |
| **IN**FORM | list connections | SELECT the objects (section 11). `IN ` Enter clears the list |
| **VA**LIDATE | check the page | *file* DEFINE, CONFIRM writes a report; `I`, `D`, `G` or `ALL` MACRO chooses the checks. It stops after 40 errors |
| **TY**PE | show a text file in the menu area | `TYPE` *file* Enter. `TYPE ` Enter clears it |
| **VI**SIBILITY | hide a class of objects | *class* DEFINE, `OFF` MACRO (`ON` MACRO shows it). `VISIBILITY ` Enter shows everything again |
| **PAI**NT | colour | *class* DEFINE (or SELECT an object), then `0` to `3` or a colour name, MACRO. `0` gives the default back |
| **BO**RDER | draw the page frame | *size* MACRO, or PLACE, MARK |
| **NOB**ORDER | hide it | |

- **Classes** for VISIBILITY and PAINT are BLOCK, COMPONENT, WIRE, BUNDLE and OBJECT, and for text NAME, NOTE, PARAMETER and
  TEXT, which LOCAL or GLOBAL narrows. VISIBILITY also has EXTERNALS.
- **FIND does not look in notes.** It found no text of a note in the trials.
- **Border sizes**, in cells:

| A | B | C | D | E | E1 | A0 | A1 | A2 | A3 | A4 | N | X |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 78 × 60 | 120 × 78 | 151 × 120 | 230 × 149 | 301 × 239 | 480 × 312 | 331 × 223 | 234 × 149 | 166 × 117 | 117 × 83 | 83 × 58 | 69 × 149 | 139 × 109 |

`U` takes the whole page and `S` the screen. Tried: A, A4, E, S and `U`.

### 17.5 Pages and files

| Command | To | Keys |
|---|---|---|
| **CH**ANGE | go to a page | `CHANGE 3` Enter; `CHANGE /C/D 3.DRAW` Enter for another directory; *block* SELECT goes inside a block. Alone, it goes back to the page before |
| **NE**XT, **PR**EVIOUS | the next or previous numbered page | NEXT after the last page makes a new one |
| **PARE**NT | up one level | |
| **GR**OUP | choose objects | a window (PLACE, MARK) and IDENTIFY inside it, or IDENTIFY single objects; then CONFIRM |
| | move / copy / delete them | SELECT, PLACE / EXTRACT, PLACE / SELECT, `D` MACRO |
| | take them to another page | Enter, change the page, `GROUP` Enter, EXTRACT (section 8.6) |
| **RE**AD | merge a page into this one | *page* DEFINE, PLACE |
| **SA**VE | save | `SAVE ` Enter, or *name* DEFINE to save under another name |
| **EX**IT, **Q**UIT | leave DED | EXIT saves first; QUIT asks "Do you want to save (Y/N)?" |
| **U**PDATE | fetch parts again after the library changed | `/`*name* EXTRACT, or `/*` EXTRACT for all. DED asks "OK to proceed?": type `Y`, without Enter |
| | clean up | `C` MACRO drops unused parts from the page's library, `S` MACRO squeezes the page |
| **PL**OT | plot the page | does not work in the emulator (section 14) |

- **IDENTIFY outside the GROUP window** takes everything outside it. IDENTIFY on an object already chosen takes it off
  again. `E` MACRO, CONFIRM takes off all those that blink.
- **READ needs its PLACE.** Without it DED says "Please place the group".
- **UPDATE's choices** are words ended by DEFINE, given before the part: KEEP or ERASE, RETAIN or REPLACE, ALL or DEFAULT, and
  COPY or NOCOPY. DED shows the ones in force: "Actions chosen are: KEEP RETAIN NOCOPY ALL".

### 17.6 Quick-screen editing and keys

At `DED>`, with no command running: SELECT, then PLACE moves, COPY (Ctrl+E) copies, ERASE (Ctrl+I) erases, RESTORE (Ctrl+R)
puts back, DEFINE edits text (section 8). ZOOM, SNAP, DITTO, REDRAW and CANCEL are keys (section 5). `REDRAW` can also be
typed.

The macro commands **ST**ARTMAC, **EN**DMAC and **DI**RMAC are in section 12.

## 18. Maestro: the command shell

`emu/maestro_live.py` starts Daisy's own command interpreter instead of a single program:

```
python maestro_live.py
```

The window logs you in and shows Maestro's prompt, `CMD>`. From there you can look through the disks, copy and edit files,
and start DED, CED, DLS and the batch programs with the command lines of section 13, without `run.py`. The programs and
their demos are already on its disk, which is a separate folder outside the archive.

```
CMD> CHA /USER/XROM
CMD> DED 1
```

Maestro has a manual of its own: **[Maestro on the emulator](MAESTRO.md)**. It has a first session, the commands, the TEC
editor, the messages, and what does not work.
