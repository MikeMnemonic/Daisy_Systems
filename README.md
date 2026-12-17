# Daisy Systems: the Logician's software, running again

Daisy's Logician was a 1980s workstation for designing chips and boards. Here are its release floppies, from bitsavers,
and two emulators that run the programs on them.

## Run the emulators

Daisy's own programs run here in a window on a Windows PC with Python 3. Install what they need once:

```
pip install unicorn capstone pillow
```

Then open a command prompt in this folder and start one of them:

| To run | Type | Manual |
|---|---|---|
| **DED**, the schematic editor | `cd Daisy_Systems\Maestro_Emulator\emu`<br>`python live.py` | [MANUAL.md](Daisy_Systems/Maestro_Emulator/emu/manual/MANUAL.md) |
| **The Maestro shell** (`CMD>`) | `cd Daisy_Systems\Maestro_Emulator\emu`<br>`python maestro_live.py` | [MAESTRO.md](Daisy_Systems/Maestro_Emulator/emu/manual/MAESTRO.md) |
| **The DNIX shell**, Daisy's Unix | `cd Daisy_Systems\DNIX_Emulator\emu`<br>`python dnix_live.py sh` | [README](Daisy_Systems/DNIX_Emulator/README.md) |

[Daisy_Systems/README.md](Daisy_Systems/README.md) says which emulator does what.

## What is here

| Folder | What is in it |
|---|---|
| [Disk_Images](Daisy_Systems/Disk_Images/) | Daisy Systems' own 1983–85 software floppies, from bitsavers (not from Atari's backups): images and extracted files, including the system directory `/PROJECT` and its fonts |
| [Maestro_Emulator](Daisy_Systems/Maestro_Emulator/) | The emulator of Maestro, the Logician's first operating system. It runs programs off the 1983–85 release disks (DED, the schematic editor; CED, the Calma editor; etc.) and the decoding write-up that drove its construction. It does not run DNIX, Daisy's later system |
| [DNIX_Emulator](Daisy_Systems/DNIX_Emulator/) | An emulator for DNIX, Daisy's later system, and its 5.01 tools. The DNIX shell runs live in a window (`emu/dnix_live.py sh`) with most of the commands that are on the disks, the TEC text editor and DED, the schematic editor. FSMC, MINI, PALVLA, SPARC, DANCE, DRINK, FIG, SIFT and SOM work too |
| [Web_Page](Daisy_Systems/Web_Page/) | A web site telling the story of the work, from the AMY drawings to the Maestro prompt, written for Hackaday. `build.py` makes it in `site/`; `SUBMIT_TO_HACKADAY.md` says how to publish and submit it |
| [Reference](Daisy_Systems/Reference/) | Reference material on Daisy Systems Corp. (e.g. Wikipedia source) |
