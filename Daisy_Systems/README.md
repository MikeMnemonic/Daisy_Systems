# Daisy Systems: the workstation and its software

Daisy's Logician was the 1980s workstation on which Atari's chips were drawn. Its release floppies are here, with two
emulators that run the programs on them.

## Start a program

You need Windows and Python 3, with the `tkinter` that its normal installer includes. Install the rest once:

```
pip install unicorn capstone pillow
```

Open a command prompt in this folder, then:

| To run | Type | Manual |
|---|---|---|
| DED 4.05, the schematic editor | `cd Maestro_Emulator\emu`<br>`python live.py` | [MANUAL.md](Maestro_Emulator/emu/manual/MANUAL.md) |
| The Maestro shell, with its `CMD>` prompt | `cd Maestro_Emulator\emu`<br>`python maestro_live.py` | [MAESTRO.md](Maestro_Emulator/emu/manual/MAESTRO.md) |
| The DNIX shell, a Bourne shell | `cd DNIX_Emulator\emu`<br>`python dnix_live.py sh` | [README](DNIX_Emulator/README.md) |
| DED 5.01 | `cd DNIX_Emulator\emu`<br>`python dnix_live.py` | [README](DNIX_Emulator/README.md) |

The emulators read the floppies' files from `Disk_Images`, so check out this whole folder, not an emulator alone.
The files on the floppies are never changed.

## Which emulator

| | [Maestro_Emulator](Maestro_Emulator/) | [DNIX_Emulator](DNIX_Emulator/) |
|---|---|---|
| System | Maestro, the Logician's first operating system | DNIX, the Unix that followed it in 1986 |
| Programs | release 4.05.10 and older: DED, CED, TEC, the netlist tools, the logic simulators | release 5.01: DED, TEC and the netlist tools; no simulator is on the disks |
| State | the more complete of the two, with full manuals. **Start here** | the shell and ten tools work; some of DNIX's floppies are missing |

## The other folders

| Folder | What is in it |
|---|---|
| [Disk_Images](Disk_Images/) | The release floppies, as images and as extracted files |
| [Web_Page](Web_Page/) | A web site that tells the story of this work |
| [Reference](Reference/) | Material about Daisy Systems Corporation |
