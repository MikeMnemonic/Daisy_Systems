"""card.py: the display card, as DNIX's driver CVC.LIB uses it.

It is the card that Maestro_Emulator draws, and its render.py makes the pictures. The card has two pages of cells (rows 0-127 and
128-255 of 256 cells each, a word a cell) and one 2000h-byte window, in which port 21h shows one of the three font planes
(0-2) or the colour map (3); 4 shows none. The character generator, glyphs 400h and up, follows the window. Where the card lies
in memory is the boot program's business: the kernel takes the places from the configuration block. So the places here are free.
"""
import os
import sys

import pcpu  # noqa: F401  sets the path to Maestro_Emulator/emu
import render

PAGES, FONT = (0x20000, 0x30000), 0x40000
PLANES, ROM, ROM_SIZE = 0x2000, FONT + 0x2000, 0x1000
COLOURS = 0x20                                        # the colour map's first entry that DNIX uses (a word each)


class Card:
    """What render.py needs of Maestro's emulator: mem, cell(), font_planes, palette, mseg()."""

    def __init__(self, mem):
        self.mem = mem
        self.page0, self.page1 = (mem.enter(at, 0x10000) for at in PAGES)
        self.window = mem.enter(FONT, PLANES + ROM_SIZE)
        self.banks = [bytearray(b'\xff' * PLANES) for _ in range(4)]
        self.bank = 4

    def out(self, port, value, word):
        if port == 0x21 and value != self.bank:
            self.keep()
            self.bank = value
            if value < 4:
                self.mem.flat[FONT:FONT + PLANES] = self.banks[value]

    def keep(self):
        if self.bank < 4:
            self.banks[self.bank][:] = self.mem.flat[FONT:FONT + PLANES]

    def set_colour(self, n, rgb):
        self.keep()
        self.banks[3][2 * (COLOURS + n)] = rgb ^ 0xff         # active low, like the planes (DECVC2 0385)

    @property
    def font_planes(self):
        self.keep()
        return self.banks[:3]

    @property
    def palette(self):
        """DNIX's 32 colours. A cell's two colour bits choose eight of them, and the glyph's pixel one of the eight."""
        self.keep()
        return [self.banks[3][2 * (COLOURS + i)] ^ 0xff for i in range(32)]

    def cell(self, row, col):
        return (self.page0 if row < 0x80 else self.page1), ((row & 0xff) << 8 | col & 0xff) * 2 & 0xffff

    def mseg(self, n):
        return self.rom                                   # render.py asks for the character generator only

    @property
    def rom(self):
        if '_rom' not in self.__dict__:
            self._rom = self.mem.enter(ROM, ROM_SIZE)
        return self._rom
