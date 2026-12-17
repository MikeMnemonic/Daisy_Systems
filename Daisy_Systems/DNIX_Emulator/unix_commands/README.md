# Unix commands for DNIX: replacements, NOT Daisy's

DNIX 5.01 came with 42 Unix commands on floppies 9 and 10. Both floppies are missing, and only the names and rounded sizes are left, in Daisy's
list of contents. These programs stand in for 24 of them. They were compiled in December 2026 from Unix Version 7 (1979) and, for `colrm`, `expand`,
`gets` and `head`, from Berkeley's 3BSD, and run in Daisy's shell in the emulator. **They say nothing about how Daisy's own versions behaved.** That Daisy's came
from the same source is likely from the names, but not known.

| | Commands |
|---|---|
| Here | `basename` `cal` `cat` `cb` `cmp` `colrm` `comm` `echo` `egrep` `expand` `gets` `head` `ls` `rev` `sed` `split` `sum` `tail` `tee` `test` `tr` `uniq` `wc` `yes` |
| Still missing | `chmod` `chown` `cp` `date` `kill` `mail` `make` `mkdir` `mv` `nice` `passwd` `ps` `pwd` `rm` `rmdir` `sleep` `sync` `time` |

Daisy's own `COPY`, `RENAME`, `ERASE` and `MKDIR` do the work of `cp`, `mv`, `rm` and `mkdir`.

The emulator looks in `root` here after all of Daisy's disks, so the commands are simply there: `python ../emu/dnix_live.py sh`, then `ls -l /BIN | head`.

| File | What it is |
|---|---|
| `root/USR/BIN` | The programs |
| `v7`, `bsd` | The original source of what is used, unchanged, from the Unix Heritage Society (tuhs.org) |
| `src` | Written for this: `sys.c`, the Unix calls done with DNIX's; `start.asm`; `doprnt.c`, the core of `printf`, which V7 has in PDP-11 assembler; `dnix.h` |
| `build.py` | Compiles everything. It needs Open Watcom and nasm. The few changes to the source are listed in it |
| `check.py` | Compares the commands with today's tools of the same names |
| `Caldera_licence.pdf` | The licence of the V7 source |

`egrep` is written for `yacc`, so `build.py` compiles V7's `yacc` for DNIX too and runs it there.

## Differences from Unix

- **A line ends with CR** (0D), as everywhere in DNIX. `tr` must be given `\015`, not `\012`, for it.
- **`ls -l`** shows everybody may do everything, because the emulator keeps no permissions. Which of DNIX's protection bits is read, write and execute is a guess. There is
  always one link, and `-i` shows no useful number.
- **Ctrl+C does nothing**, so `yes` without a reader that ends cannot be stopped: programs run one after the other here, and `yes | head` never ends either.

## V7's own faults, left as they are

- `sed 's/x*/-/g'`, a pattern that can match nothing, with `g`, never ends. 4BSD has the same code.

## Licence

Version 7: "Copyright(C) Caldera International Inc. 2001-2002. All rights reserved." `Caldera_licence.pdf` has the conditions: it must go with every copy of the
source or the programs. The 3BSD files are by the University of California, Berkeley, and rest on the same Unix licence.
