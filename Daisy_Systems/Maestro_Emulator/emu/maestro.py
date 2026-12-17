"""maestro.py: the INT 0xD0 service layer DED expects from Maestro, Daisy's operating system.

DED calls the OS through stub routines: CALLF stub, where the stub is `MOV AH,lib; MOV AL,fn; INT 0xD0; RETF n`.
When INT 0xD0 is reached, SS:SP points at the CALLF return address (IP, CS), and the caller's arguments follow it,
last pushed first. So argument word i is at SS:SP + 4 + 2i, in the order Ghidra lists the stub's parameters, and a
far pointer is (offset word, selector word). The result goes back in AX; the stub's RETF n then pops the arguments.
Status convention: 2 = done, a value >= 0x8000 = error.

Services are methods named after Daisy's own names (names.py); an unimplemented one stops the run with its name.
Their behaviour is taken from Maestro's code and DED's use of the results (../OS_CALLS.md).
"""
import os
import struct

from ucpu import SS, SP, AX, CS, DS, ES, CPUError
from names import name as service_name
from disk import matches

OK = 2


class Unimplemented(CPUError):
    pass


class Exit(Exception):
    pass


class WaitingForKeys(Exception):
    """DED asked for a key and none is queued (non-interactive run)."""


class Maestro:
    # Services run as Maestro's own code (its handler is jumped to, with the stack as Maestro would see it): pure
    # library routines, whose calls to other services are trapped (install_traps). SYMTAB (AH 2, AL 14-17) does
    # wildcard matching ('?', '*'); DBXL (AH 7) is the design-database layer over the directory context and FILE.
    # DBX_INITIATE and DBX_TERMINATE stay in Python.
    # SYM_VERIFY_FILE_NAME (2, 6; SYMLOD 010c) checks a name's characters and lengths (at most 10, or up to 10
    # before a dot and 4 after); DEBLKU calls it when a block is renamed (its name is its drawing's file name).
    # SYM_SET_IDENT_CHAR (2, 4; SYMLOD 0032) gives every legal identifier character (SYMLOD_DATA +0x47: A-Z a-z
    # 0-9 _$&~#?*.:) the given class in a 3-byte-per-character table. The command parser's table builder
    # (CMD_TABLE_ACCESS 0127) relies on it to make letters and digits name characters (class 0x0d).
    # The command library's loaded modules are pure library code too: the parser (CMDPRS: CMD_SKIP_WHITE,
    # CMD_GET_TOKEN), its tables (CMD_TABLE_ACCESS: CMD_GET_GLOBAL, CMD_GET_MAX) and the path and context utilities
    # (CMD_UTILITY: CMD_MESSAGE ... CMD_ADD_PATH_NAME, 4/31-44). DBXMAI already calls them directly; VALIDATE's
    # report (DED UTPORT 01a7, 024f) calls CMD_CREATE_PATH_NAME and CMD_COPY_NAMES through INT 0xD0.
    # CMD_BUILD_FILE_DSC (4, 12) runs natively too: CED's PLOT calls it for its temporary raster file, after
    # CMD_GET_TEMP_NAME (MTOS_GET_DATE_TIME mode 1).
    # SYMLOD's checking and parsing services (2/3-2/13 but 2/4's neighbours 0-2) call only SYMLOD and UTARI2; DLS
    # parses its configuration file with them. SYM_ADD_NAME (2, 18) is for SING's symbol tables
    NATIVE = ({(2, 3), (2, 4), (2, 5), (2, 6), (2, 14), (2, 15), (2, 16), (2, 17), (2, 18)} | {(2, al) for al in range(7, 14)}
              | {(4, al) for al in (12, 17, 18, 19, 28)} | {(4, al) for al in range(31, 45)}
              # TMPFIL (AH 8): the /TEMP work files, through the FILE services; DLS asks for them
              | {(8, 0), (8, 1), (8, 2)}
              | {(7, al) for al in range(21) if al not in (4, 5)}
              | {(9, al) for al in range(9)}
              # SCR_PAN (SCRL 5): the screen manager's own pan, SCR_DISP_UTILITIES 08ff (also request 0x13's
              # handler); DSHGLB calls it after a scale change so the scroll registers follow
              | {(10, 5)})

    def __init__(self, cpu, root, log=print, native_services=None, image=None):
        self.cpu = cpu
        self.mem = cpu.mem
        self.root = root                      # host directory standing in for the Daisy file system
        self.log = log
        self.image = image                    # image.Image: the memory map (Maestro's paragraphs, the heap)
        self.calls = 0
        self.trace = True
        cpu.int_handler = self.interrupt
        self.mailboxes = {}                   # name -> handle (SYS_FIND_GLOBAL_CATALOG_ITEM)
        self.next_handle = 0x100
        self.native_services = native_services or {}
        self.make_screen_globals()
        self.install_traps()
        if image is not None and image.maestro3:
            import maestro3
            maestro3.install(self)
        # The start-up module's data (Maestro segment 74, SYS_SYSTEM_START_UP_DATA) holds the screen manager's
        # request mailbox at +0x1a: MUINIT reaches it through a far pointer (MUINIT data +0xff) and sends the menu's
        # display messages there.
        self.mailboxes['SCR_REQUEST_MBOX'] = self.next_handle
        self.next_handle += 1
        if self.mseg(74) is not None:
            self.mem.ww(self.mseg(74), 0x1a, self.mailboxes['SCR_REQUEST_MBOX'])
        self.define_console()

    # ---- the console (unit 0) ---------------------------------------------------------------------------------------
    # On the workstation Maestro's console tasks (CI_*, DISPLAY_INTERFACE) set up display unit 0 at boot from
    # configuration not found in the archive. DED's own windows are on unit 1 and start at row 9 + h, below
    # "the 9 prompt rows and the h menu rows" (../OS_CALLS.md, "The two window descriptors"), and the menu system
    # (MUINIT) carves its areas out of unit 0's window. So unit 0 is defined here as a stand-in: a text-mode window
    # (status 0x26, like DED's own text window) 110 columns wide and CONSOLE_ROWS rows high at the top of the cell
    # grid, which scrolls. Console output (GIO_WRITE) is written into it in the system font (font 0).
    CONSOLE_ROWS = 9
    CONSOLE_COLS = 110

    def define_console(self):
        m = self.mem
        sel = self.alloc(0x40)
        w, h = self.CONSOLE_COLS, self.CONSOLE_ROWS
        import struct
        desc = struct.pack('<BHHHHHHBB', 1, 0, 0, w, h, w, h, 0x26, 1) + struct.pack('<HH', 0x13, sel)
        desc += struct.pack('<HHHHB', 0, 0, h, w, 0x20)
        m.write(sel, 0, desc)
        m.wb(sel, 0x30 + 0x1a, 0)
        m.wb(sel, 0x30 + 0x1b, 0)
        self.put_ptr((sel, 0x30 + 0x1c), sel, 0)
        self.scr_0c((sel, 0x30))
        self.console_lines = []

    def console_text(self, text, pending=''):
        """Show the console: completed lines scroll up through unit 0's prompt rows, the last row holds the
        pending prompt. Each character is a font-0 cell (0x400 + table[c])."""
        lines = getattr(self, 'console_lines', None)
        if lines is None:
            return
        if text is not None:
            lines.append(text)
            del lines[:-(self.CONSOLE_ROWS - 1)]
        if 0 not in getattr(self, 'fonts', {}):
            return                              # the system font is set up by the first font reset (0x6a)
        rows = lines[-(self.CONSOLE_ROWS - 1):] + [pending]
        rows = [''] * (self.CONSOLE_ROWS - len(rows)) + rows
        for y, line in enumerate(rows):
            for x in range(self.CONSOLE_COLS):
                c = ord(line[x]) & 0x7f if x < len(line) else 32
                # rows increase up the screen: the pending prompt is row 0, at the bottom
                self.mem.ww(*self.cell(self.CONSOLE_ROWS - 1 - y, x), self.glyph(0, c))

    # ---- the screen manager's global data (SCR_GET_GLOBAL, Maestro SCR_MISC_MOD 004d) ----------------------------
    def make_screen_globals(self):
        """Allocate the structures SCR_GET_GLOBAL hands out, laid out as in Maestro:
        item 0: font table, 17 entries of 6 bytes (+1 = 0xFF when the font is loaded, +2 = far pointer to the font);
        item 1: display-unit table, 2 records of 0x2d bytes, then the scroll ports (0x5a) and control ports (0x5e);
        item 2: a word in the start-up module's data (zero until set; its use is not traced);
        items 3, 4, 5: the bytes holding the unit and window that have the cursor, and the next byte;
        item 6: a 64 KB buffer (SYS_ABS_PTR + 8, not traced); items 7, 8: the page buffers, cell rows 0-127 and
        128-255 (256 columns x 2 bytes per row).
        When Maestro is loaded these are Maestro's own data, so that its screen-manager code (run for the requests
        Python does not implement, and for the menus) sees the same tables: the font table is SCR_MGR data 0, the
        unit table SCR_SCREEN data 0, the cursor's unit and window bytes SCR_MGR data 0x35e/0x35f (SCR_DISP_UTILITIES
        data 0x1d/0x21 point there), the start-up word SYS_SYSTEM_START_UP data 0x2e, and SYS_ABS_PTR data holds
        far pointers to the two page buffers (+0, +4) and the buffer of item 6 (+8)."""
        native = self.mseg(183) is not None
        self.font_table = self.mseg(179) if native else self.alloc(17 * 6)
        self.unit_table = self.mseg(183) if native else self.alloc(0x80)
        for i, port in enumerate((0x22, 0x24)):
            self.mem.ww(self.unit_table, 0x5a + 2 * i, port)
        for i, port in enumerate((0x20, 0x28)):
            self.mem.wb(self.unit_table, 0x5e + i, port)
        self.startup_data = self.mseg(74) if native else self.alloc(0x40)
        self.cursor_at = (self.mseg(179), 0x35e) if native else (self.alloc(4), 0)
        self.mem.wb(*self.cursor_at, 0xff)          # no window has the cursor yet
        self.buffer6 = self.alloc(0x1000)
        # the cell pages are where the display hardware has them: segments D000 and E000 (image.PAGES)
        self.page0, self.page1 = 0xD000, 0xE000
        for pg in (self.page0, self.page1):
            self.mem.add(pg, bytes(0x10000))
        if native:
            for off, sel in ((0, self.page0), (4, self.page1), (8, self.buffer6)):
                self.put_ptr((self.mseg(79), off), sel, 0)
        c = self.cursor_at
        self.globals = {0: (self.font_table, 0), 1: (self.unit_table, 0), 2: (self.startup_data, 0x2e),
                        3: c, 4: (c[0], c[1] + 1), 5: (c[0], c[1] + 2),
                        6: (self.buffer6, 0), 7: (self.page0, 0), 8: (self.page1, 0)}

    # ---- memory ---------------------------------------------------------------------------------------------------
    def alloc(self, size):
        """A new block of at least size bytes (zeroed) from the heap (image.Image.heap: real-mode memory between the
        image and the cell pages, and above them); returns its segment value (a paragraph). First fit; consecutive
        allocations are contiguous, as Maestro's are (DED relies on it when it reads a drawing into several blocks
        and walks them as one area)."""
        # exactly the paragraphs asked for: DED reads a drawing into blocks of 6144 bytes allocated one after the
        # other and walks them as one area (DEFI10), so there must be no gap between consecutive blocks
        n = max(1, (size + 15) // 16)
        if not hasattr(self, 'free_blocks'):
            self.free_blocks = list(self.image.heap)
            self.blocks = {}
        for i, (p, k) in enumerate(self.free_blocks):
            if k >= n:
                if k > n:
                    self.free_blocks[i] = (p + n, k - n)
                else:
                    del self.free_blocks[i]
                self.blocks[p] = n
                self.mem.flat[p * 16:(p + n) * 16] = bytes(n * 16)
                return p
        raise CPUError(f'out of memory allocating {size:#x} bytes')

    def free(self, para):
        n = self.blocks.pop(para, None)
        if n is None:
            return False
        self.free_blocks.append((para, n))
        self.free_blocks.sort()
        merged = []
        for p, k in self.free_blocks:              # coalesce neighbours
            if merged and merged[-1][0] + merged[-1][1] == p:
                merged[-1] = (merged[-1][0], merged[-1][1] + k)
            else:
                merged.append((p, k))
        self.free_blocks = merged
        return True

    def mseg(self, n):
        """The paragraph of Maestro's segment n, or None if Maestro is not in the image."""
        return self.image.maestro.get(n) if self.image else None

    # ---- arguments ------------------------------------------------------------------------------------------------
    def w(self, i):
        c = self.cpu
        return self.mem.rw(c.s[SS], c.r[SP] + 4 + 2 * i)

    def p(self, i):
        """The far pointer made of argument words i (offset) and i + 1 (selector)."""
        return self.w(i + 1), self.w(i)

    def put_ptr(self, ptr, sel, off):
        """Store a far pointer (sel:off) at the far address ptr = (sel, off)."""
        self.mem.ww(ptr[0], ptr[1], off)
        self.mem.ww(ptr[0], ptr[1] + 2, sel)

    def string(self, ptr):
        """A length-prefixed string at ptr."""
        n = self.mem.rb(*ptr)
        return self.mem.read(ptr[0], ptr[1] + 1, n).decode('latin-1')

    # ---- dispatch -------------------------------------------------------------------------------------------------
    def interrupt(self, cpu, n):
        self.cpu = cpu                          # the engine that raised it (a nested call runs on its own engine)
        if n != 0xd0:
            raise CPUError(f'INT {n:#x} at {cpu.start_cs:#x}:{cpu.start_ip:#06x}')
        if not getattr(self, 'cmd_tables_built', False):
            self.build_command_tables()
        ah, al = (cpu.r[AX] >> 8) & 0xff, cpu.r[AX] & 0xff
        nm = service_name(ah, al)
        if (ah, al) in self.NATIVE and (ah, al) in self.native_services:
            # jump into Maestro's handler: SS:SP already holds [return to DED's caller][arguments], as after the
            # far call Maestro's own dispatcher makes; the handler's RETF n returns straight to DED's caller.
            self.calls += 1
            if self.trace:
                caller = self.mem.rw(cpu.s[SS], cpu.r[SP] + 2), self.mem.rw(cpu.s[SS], cpu.r[SP])
                self.log(f'  [{self.calls:5}] {caller[0]:04x}:{caller[1]:04x} {nm} (Maestro code)')
            cpu.s[1], cpu.ip = self.native_services[(ah, al)]
            return
        fn = getattr(self, nm, None)
        caller = self.mem.rw(cpu.s[SS], cpu.r[SP] + 2), self.mem.rw(cpu.s[SS], cpu.r[SP])
        self.calls += 1
        if fn is None:
            raise Unimplemented(f'{nm} (AH {ah}, AL {al}) called from {caller[0]:#06x}:{caller[1]:#06x}; '
                                f'args {[hex(self.w(i)) for i in range(8)]}')
        self.run_service(fn, nm, caller)

    # ---- the command parser's tables ------------------------------------------------------------------------------
    # Maestro's command parser (CMDPRS) reads a character table, 3 bytes per character, at CMD_TABLE_ACCESS_DATA
    # +0x3e (handed out by CMD_TABLE_ACCESS 0002, kind 0) and the descriptors at +0..+0x2c. Nothing in the file
    # initialises them: CMD_TABLE_ACCESS 0127, called by the command shell (CMD_MAIN) at start-up, builds them. It
    # copies a default table, CI_MAIN_DATA's 0x300 bytes, over the character table (CI_MAIN 0515, a copy from its own
    # data segment), then sets the classes of the separators, letters and digits (00e7, SYMLOD 0002/0032) and fills
    # the descriptors. The emulator runs no shell, so the tables stayed zero, and any native code that parses with
    # them never found the end of a token: DBXMAI's DBX_PUSH_CONTEXT, which parses a path such as
    # '/TEMP GROUP.DRAW' when GROUP writes its group file, looped in CMDPRS 0202 for ever.
    # Here 0127 runs once, at the first OS call (when DED's stack exists), with CI_MAIN's copy done in Python:
    # CI_MAIN is a replaced module and is not loaded.
    def build_command_tables(self):
        self.cmd_tables_built = True
        img = self.image
        if img is None or not {115, 116, 207} <= img.loaded:     # CMD_TABLE_ACCESS code and data, SYMLOD
            return
        code, data = img.maestro[115], img.maestro[116]
        self.mem.write(data, 0x3e, bytes(img.maestro_bytes[167][:0x300]))
        call = bytes(self.mem.read(code, 0x13a, 5))              # CALLF CI_MAIN:0515 (ptr, 0x300): RETF 6
        if call[0] != 0x9a:
            raise CPUError(f'CMD_TABLE_ACCESS 013a is not the expected far call: {call.hex()}')
        self.mem.write(code, 0x13a, b'\x83\xc4\x06\x90\x90')     # ADD SP,6: drop its arguments instead
        try:
            self.call_far((code, 0x127), [])
        finally:
            self.mem.write(code, 0x13a, call)
        if self.trace:
            self.log('          built the command parser\'s tables (CMD_TABLE_ACCESS 0127)')

    def run_service(self, fn, nm, caller, note=''):
        cpu = self.cpu
        result = fn()
        if result is None:
            result = OK
        if isinstance(result, tuple):          # a far pointer result comes back in ES:BX (Maestro convention)
            sel, off = result
            cpu.s[0] = sel
            cpu.r[3] = off
            result = OK
        cpu.r[AX] = result & 0xffff
        if self.trace:
            self.log(f'  [{self.calls:5}] {caller[0]:04x}:{caller[1]:04x} {nm}{note} -> {result & 0xffff:#06x}')

    # ---- Maestro's library code calling services directly -------------------------------------------------------
    # Services in NATIVE run as Maestro's code, and that code far-calls other services' handlers directly (DBXMAI
    # calls FILE_INITIATE, SYS_CREATE_SEGMENT, CMD_GET_CONTEXT_PTR ...). Each handler entry whose service has a
    # Python method is trapped: the method runs on the same stack layout ([return][arguments]) and the trap returns
    # with the handler's own RETF n, found by disassembling the handler.
    def install_traps(self):
        for key, addr in self.native_services.items():
            if len(key) == 3:                   # an entry point shell.py hooks, not a service
                continue
            ah, al = key
            if (ah, al) in self.NATIVE:
                continue
            nm = service_name(ah, al)
            if getattr(self, nm, None) is not None:
                self.cpu.traps[addr] = lambda cpu, nm=nm, addr=addr: self.trapped(cpu, nm, addr)
        self.cpu.apply_traps()

    def retf_bytes(self, addr):
        """The n of the first RETF n in the handler at addr (linear disassembly; Maestro's handlers are PL/M
        procedures with one exit)."""
        cache = self.__dict__.setdefault('_retf', dict(self.image.retf) if self.image else {})
        if addr not in cache:
            try:
                import capstone
            except ImportError:            # python -I hides the user site-packages, where capstone is installed
                import site
                import sys
                sys.path.append(site.getusersitepackages())
                import capstone
            md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_16)
            code = bytes(self.mem.read(addr[0], addr[1], min(0x4000, 0x10000 - addr[1])))
            n = None
            for ins in md.disasm(code, addr[1]):
                if ins.mnemonic == 'retf':
                    n = int(ins.op_str, 0) if ins.op_str else 0
                    break
            if n is None:
                raise CPUError(f'no RETF in the handler at {addr[0]:#x}:{addr[1]:#x}')
            cache[addr] = n
        return cache[addr]

    def trapped(self, cpu, nm, addr):
        self.cpu = cpu
        caller = self.mem.rw(cpu.s[SS], cpu.r[SP] + 2), self.mem.rw(cpu.s[SS], cpu.r[SP])
        self.calls += 1
        self.run_service(getattr(self, nm), nm, caller, ' (from Maestro)')
        n = self.retf_bytes(addr)
        cpu.ip = cpu.pop()
        cpu.s[1] = cpu.pop()
        cpu.r[SP] = (cpu.r[SP] + n) & 0xffff

    # ---- the job context (the "parameter object") ------------------------------------------------------------
    # Maestro's command interpreter hands a job its context: 8 port pointers at +0x1a, +0x26, +0x2a, +0x2e, +0x1e,
    # +0x22, +0x32, +0x36 for ports 0-7 (CMD_GET_PORT, Maestro CMD_MESSAGE_INTERFACE 0002). A port descriptor is a
    # type byte (1 = a named file; DED tests for it) and, at +4, the port's name (here length-prefixed).
    # DED's ports: 1 = input (a file means keystroke playback), 2 = messages, 5 = the PROFILE (a file overrides
    # the default), 6 = the keystroke file to record.
    PORT_FIELDS = [0x1a, 0x26, 0x2a, 0x2e, 0x1e, 0x22, 0x32, 0x36]
    PORT_FILE, PORT_DEVICE = 1, 2
    PORT_DEFAULT = 8                # a default device port (CMD_UTILITY 06a6: :SCREEN, :NULL)

    def make_job_context(self, ports):
        ctx = self.alloc(0x80)
        # +0x44: a far pointer to the command's options, the text in brackets after the command (CMD_GET_OPTION_PTR,
        # CMD_MESSAGE_INTERFACE 0388), from self.options (e.g. 'T,N'). They are laid out as a path structure: a count,
        # 4 bytes, then one 20-byte entry (length, text) per option. DANSUP 0609 reads them that way: it starts at
        # +5, matches each entry's first letter against its option letters, and steps 0x14 bytes.
        opts = getattr(self, 'options', '').replace(',', ' ')
        self.options_buf = self.alloc(0x200)
        self.mem.write(self.options_buf, 0, self.path_bytes(opts))
        self.put_ptr((ctx, 0x44), self.options_buf, 0)
        self.port_descs = self.alloc(8 * 0x80)
        for i in range(8):
            off = i * 0x80
            kind, name = ports.get(i, (0, ''))
            self.mem.wb(self.port_descs, off, kind)
            if kind == self.PORT_FILE:              # +1: 1 a file to read, 2 one to write (TO); SED looks at it
                self.mem.wb(self.port_descs, off + 1, 1 if i in (0, 1, 4, 5) else 2)
            self.mem.write(self.port_descs, off + 4, self.path_bytes(name))
            if kind == self.PORT_FILE and not name.startswith(('/', ':')):
                # a bare file name ('SIF_CONFIG') is in the job's directory: its path gets the directory's open
                # handle (filled in below, once the directory is open), as CMD_BUILD_PORT_DSC does
                self.mem.write(self.port_descs, off + 5, bytes(4))
                self.relative_ports = getattr(self, 'relative_ports', []) + [off]
            self.mem.ww(ctx, self.PORT_FIELDS[i], off)
            self.mem.ww(ctx, self.PORT_FIELDS[i] + 2, self.port_descs)
        # +0x3c: the job's directory context (CMD_GET_CONTEXT_PTR), laid out as Maestro's CMD_UTILITY reads it:
        # +2 the current file name (length, then up to 19 bytes), +0x16 its extension (length, bytes), +0x3f the
        # number of leading path levels to skip, +0x40 the current directory as a path structure (count, 4 bytes,
        # 20-byte names at +0x45). CMD_CONTEXT_FILE_NAME (0183) and CMD_GET_CONTEXT_PATH_NAME (00b8).
        # The 4 bytes after the path's count (+0x41) are a far pointer to the directory, open: Maestro keeps the
        # current directory open (CMD_FUNC 089e opens it with FILE_OPEN mode 3 and stores the handle there), and
        # DBXUTL 00f9 builds every relative path (count 1, the file name) with that handle, which path_text resolves.
        self.dir_ctx = self.alloc(0x100)
        # the job's directory: /USER/DAISY unless run.py --dir names another ('/USER/DTA_DEMO', as SOM's demo MCF needs)
        job_dir = '/' + ' '.join(p for p in getattr(self, 'job_dir', '/USER/DAISY').split('/') if p)
        self.mem.write(self.dir_ctx, 0x40, self.path_bytes(job_dir))
        self.put_ptr((self.dir_ctx, 0x41), *self.open_directory(job_dir, 3))
        for off in getattr(self, 'relative_ports', []):
            self.mem.write(self.port_descs, off + 5, bytes(self.mem.read(self.dir_ctx, 0x41, 4)))
        self.mem.ww(ctx, 0x3c, 0)
        self.mem.ww(ctx, 0x3e, self.dir_ctx)
        return ctx

    # ==== SYSL (AH 1) ==============================================================================================
    def SYS_GET_PARAMETER_OBJECT_PTR(self):
        """(kind, &ptr): DEMAIN asks for kind 1, the job's context (see make_job_context)."""
        self.put_ptr(self.p(1), self.get_job_context(), 0)
        return OK

    def get_job_context(self):
        if not hasattr(self, 'job_context'):
            # port 3: DANCE writes its messages there (opened after port 2); here the console too.
            # port 4: the command's file argument ('1' in "DANCE 1 (T,N)", self.context_name), a file port: DANCE
            # passes port 4 to DBX_INITIATE, which makes that file the database context's current file
            ports = {0: (self.PORT_DEVICE, ':CI'), 1: (self.PORT_DEVICE, ':CI'),
                     2: (self.PORT_DEVICE, ':CO'), 3: (self.PORT_DEVICE, ':CO')}
            if getattr(self, 'context_name', ''):
                ports[4] = (self.PORT_FILE, self.context_name)
            # port 5: a command's third input ('SIF_CONFIG' in "SIFT - - SIF_CONFIG"; CMD_UTILITY 0440 fills port 5
            # from it). SIFT (SIFENV 0103) reads its configuration from it when it is a file.
            if getattr(self, 'port5_name', ''):
                ports[5] = (self.PORT_FILE, self.port5_name)
            # port 6: the command's output ("FIG TO 1.FSM": self.output_name); the console when none is given. The
            # Pascal runtime (SPARC) opens it as its standard output and stops with "file not open" if it is empty.
            out = getattr(self, 'output_name', '')
            ports[6] = (self.PORT_FILE, out) if out else (self.PORT_DEVICE, ':CO')
            # ports 5 and 7 when the command line leaves them empty: ":NULL", descriptor type 8, as Maestro's
            # CMD_UTILITY 06a6 fills them (from CMD_UTILITY_DATA +0x0f; ports 3 and 6 get ":SCREEN", for which :CO
            # stands here). TIN_DEMO takes port 7's name for its listing; an empty name gave it a garbage one.
            ports.setdefault(5, (self.PORT_DEFAULT, ':NULL'))
            ports.setdefault(7, (self.PORT_DEFAULT, ':NULL'))
            self.job_context = self.make_job_context(ports)
        return self.job_context

    def CMD_GET_JOB_CONTEXT_PTR(self):
        """(): the job's directory context, in ES:BX. As Maestro CMD_ACCESS 0002: the task's parameter object
        (SYS task handler, kind 1) and the far pointer at its +0x3c. VALIDATE (DEVALI 00a3:0e7f) hands it to
        CMD_CREATE_PATH_NAME for its report file's path."""
        ctx = self.get_job_context()
        return (self.mem.rw(ctx, 0x3e), self.mem.rw(ctx, 0x3c))

    def SYS_CREATE_MAILBOX(self):
        """(flags, &handle)."""
        h = self.next_handle
        self.next_handle += 1
        self.mem.ww(*self.p(1), h)
        return OK

    def SYS_DELETE_MAILBOX(self):
        return OK

    def SYS_CREATE_MESSAGE(self):
        """(mailbox, class, code, size, &message): as Maestro SYS_MESSAGE_SERVICE 0002. Size 0 initialises the
        caller's own buffer at *message in place (DELOAD and DED's display requests use a buffer in their data);
        a size of at least 0x1a allocates the message and stores its pointer, with the size at +4. The code goes
        at +0x10, the class at +0x0e."""
        mbox, cls, code, size, out = self.w(0), self.w(1), self.w(2), self.w(3), self.p(4)
        if size == 0:
            sel, off = self.mem.rw(out[0], out[1] + 2), self.mem.rw(*out)
        elif size < 0x1a:
            return 0xffff
        else:
            sel, off = self.alloc(size), 0
            self.put_ptr(out, sel, off)
            self.mem.ww(sel, off + 4, size)
        self.mem.ww(sel, off + 0x10, code)
        self.mem.wb(sel, off + 0x0e, cls)
        return OK

    def SYS_SEND_RECEIVE_MESSAGE(self):
        """(&message, mailbox): send a request and wait for the reply; the server writes its status at +0x18."""
        msg, mbox = self.p(0), self.w(2)
        code = self.mem.rw(msg[0], msg[1] + 0x10)
        server = {v: k for k, v in self.mailboxes.items()}.get(mbox)
        fn = getattr(self, f'serve_{(server or "").lower()}', None)
        if fn is None:
            raise Unimplemented(f'message {code:#x} to mailbox {mbox:#x} ({server})')
        status = fn(msg, code)
        self.mem.ww(msg[0], msg[1] + 0x18, OK if status is None else status)
        return OK

    # ---- the screen manager (SCR_REQUEST_MBOX) -------------------------------------------------------------------
    # Requests 0x64-0x79 go to Maestro's font module (SCR_MGR 04b0, jump table at 04d5): 0x6a reset the font
    # buffers (SCFONT 05d0), 0x71 load a font (SCFONT 06f1, mode 2), 0x73 load the colour map (SCFONT 117a).
    def serve_scr_request_mbox(self, msg, code):
        if self.trace:
            self.log(f'          screen request {code:#x} (unit {self.mem.rb(msg[0], msg[1] + 0x1a)}, window '
                     f'{self.mem.rb(msg[0], msg[1] + 0x1b)})')
        handler = getattr(self, 'display_handlers', {}).get(code)
        if handler:
            # a request DED registered itself (0x1f): call its handler with a far pointer to the message, as the
            # screen manager does. The handler writes the status at +0x18.
            self.call_far(handler, [msg[0], msg[1]])
            return self.mem.rw(msg[0], msg[1] + 0x18)
        fn = getattr(self, f'scr_{code:02x}', None)
        if fn is None and code in self.SCR_NATIVE:
            # Maestro's own handler (the far procedure SCR_SCREEN 0e70's jump table calls), given the message
            seg, off = self.SCR_NATIVE[code]
            return self.call_far((self.mseg(seg), off), [msg[0], msg[1]])
        if fn is None:
            raise Unimplemented(f'screen manager request {code:#x}')
        return fn(msg)

    # Request code -> Maestro's far handler (segment, offset), from SCR_SCREEN's jump table at 0e83. Codes 0, 3, 4,
    # 7, 8, 0x0a, 0x0c, 0x1e-0x20, 0x24, 0x25 go to near procedures in SCR_SCREEN and need Python versions, and 0x17
    # (SCWRIT 06a5) writes in the font planes, so it has one too.
    SCR_NATIVE = {0x01: (184, 0x46b), 0x02: (184, 0x327), 0x05: (186, 0x961), 0x06: (188, 0x376),
                  0x09: (188, 0x448), 0x0b: (184, 0x05d), 0x0d: (186, 0x77c), 0x0e: (186, 0x866),
                  0x0f: (186, 0x8f4), 0x10: (188, 0x653), 0x11: (188, 0x687), 0x12: (188, 0x7a2),
                  0x13: (188, 0x8ff), 0x14: (182, 0x6f2), 0x15: (182, 0x62b), 0x16: (184, 0x598),
                  0x18: (193, 0x080), 0x19: (193, 0x368), 0x1a: (193, 0x43d),
                  0x1b: (188, 0xd5e), 0x1c: (188, 0xc8d), 0x1d: (182, 0x7bc), 0x21: (188, 0x7a2),
                  0x22: (188, 0x448), 0x23: (188, 0x8ff)}

    def call_far(self, target, words):
        """Call the far procedure target = (segment, offset) with the given argument words (pushed in order, so a
        far pointer is [segment, offset]) and run it until it returns; returns AX. It runs on a nested engine
        (ucpu.UCPU.nested) with the caller's stack, below its stack pointer, and returns to a sentinel paragraph
        holding HLT, where the nested engine stops."""
        if not hasattr(self, 'sentinel'):
            self.sentinel = self.alloc(16)
            self.mem.wb(self.sentinel, 0, 0xf4)
        parent = self.cpu
        child = parent.nested()
        child.s[SS], child.r[SP] = parent.s[SS], parent.r[SP]
        child.s[DS], child.s[ES] = parent.s[DS], parent.s[ES]
        self.cpu = child
        try:
            for wv in words:
                child.push(wv)
            child.push(self.sentinel)
            child.push(0)
            child.s[CS], child.ip = target
            child.run_until(self.sentinel * 16)
            return child.r[AX]
        finally:
            self.cpu = parent

    # ---- windows (SCR_SCREEN 012b, 0687; ../OS_CALLS.md, "The window descriptor") -------------------------------
    def scr_0c(self, msg):
        """Define a window from a descriptor (+0x1c far pointer) on unit +0x1a: as Maestro SCR_SCREEN 012b."""
        m = self.mem
        unit = m.rb(msg[0], msg[1] + 0x1a)
        d = self.msg_ptr(msg, 0x1c)
        desc = m.read(d[0], d[1], 0x13)
        count = desc[0x0e]
        ents = (m.rw(d[0], d[1] + 0x11), m.rw(d[0], d[1] + 0x0f))
        u = unit * 0x2d
        T = self.unit_table
        m.write(T, u, desc)
        x0, y0 = desc[1] | (desc[2] << 8), desc[3] | (desc[4] << 8)
        vcols, vrows = desc[9] | (desc[10] << 8), desc[0x0b] | (desc[0x0c] << 8)
        recs = self.alloc(0x25 * count)
        copies = self.alloc(9 * count)
        m.write(copies, 0, m.read(ents[0], ents[1], 9 * count))
        m.ww(T, u + 0x0f, 0)
        m.ww(T, u + 0x11, copies)
        m.ww(T, u + 0x17, 0)
        m.ww(T, u + 0x19, recs)
        m.ww(T, u + 0x1b, vrows)
        m.ww(T, u + 0x1d, vcols)
        m.ww(T, u + 0x1f, (y0 << 8) + x0)
        e0x, e0y = m.rw(ents[0], ents[1]), m.rw(ents[0], ents[1] + 2)
        m.ww(T, u + 0x21, x0 + (e0x if count == 1 else 0))
        m.ww(T, u + 0x23, y0 + (e0y if count == 1 else 0) + vrows - 1)
        if unit == 1:                       # the rows already left out for a menu that is up (ceil(15h / 7))
            self.covered_rows = -(-15 * getattr(self, 'menu_rows', 0) // (15 if desc[0x0d] & 4 else 7))
            self.extra_cells = (0, 0)
        for k in range(count):
            e = ents[1] + 9 * k
            ex, ey = m.rw(ents[0], e), m.rw(ents[0], e + 2)
            eh, ew, fl = m.rw(ents[0], e + 4), m.rw(ents[0], e + 6), m.rb(ents[0], e + 8)
            r = 0x25 * k
            m.ww(recs, r, ex + x0)
            m.ww(recs, r + 2, ey + y0)
            m.ww(recs, r + 9, ((ey + y0) << 8) + ex + x0)
            m.ww(recs, r + 4, ew)
            m.ww(recs, r + 6, eh)
            m.wb(recs, r + 8, 0xff if fl & 0x20 else 0)
            m.ww(recs, r + 0x0f, 0)
            m.ww(recs, r + 0x11, 0x6000)
            m.wb(recs, r + 0x15, fl & 0x1e)
            m.wb(recs, r + 0x16, 0x20)
            m.wb(recs, r + 0x17, 8)
            m.wb(recs, r + 0x18, 1)
            m.ww(recs, r + 0x0b, ex + x0)
            m.ww(recs, r + 0x0d, ey + y0 + (eh - 1 if fl & 0x80 else 0))
        if unit == 1:
            self.fit_screen()
        self.log(f'          window on unit {unit}: origin ({x0},{y0}), {desc[5] | (desc[6] << 8)} x '
                 f'{desc[7] | (desc[8] << 8)}, visible {vcols} x {vrows}, status {desc[0x0d]:#04x}, {count} sub-window')

    # ---- a larger screen than the Logician's (live.py's full screen; not Maestro's) --------------------------------
    # DED draws its whole window, 256 columns by 247 - h rows of the cell memory, and the display shows 143 x 100 of
    # them. Maestro refuses a larger visible size (SCR_SCREEN 012b: 143 x 118), but the size is only two pairs of words
    # in the unit record, which DED's and Maestro's own code read whenever they pan, zoom or keep the cursor in view.
    # So a larger one, set here, shows more of the same drawing, and everything else follows.
    LOGICIAN_CELLS = (143, 100)
    screen_cells = LOGICIAN_CELLS               # the size wanted, without the menu
    extra_cells = (0, 0)                        # what DED's present window has been given beyond its descriptor

    def fit_screen(self):
        """Give DED's graphics window the visible size screen_cells, as far as the window reaches. The bottom left corner
        stays where it is if it can, and the cursor stays in view. Other windows (text, DLS's) keep their own size."""
        m, T, u = self.mem, self.unit_table, 0x2d
        status = m.rb(T, u + 0x0d)
        if m.rw(T, u + 0x1d) - self.extra_cells[0] != self.LOGICIAN_CELLS[0] or status & 4 or m.rb(T, u + 0x0e) != 1:
            return
        r = self.window_record(1, 0)
        x0, y0, width, height = (m.rw(r[0], r[1] + o) for o in (0, 2, 4, 6))
        cols, rows = min(self.screen_cells[0], width), min(self.screen_cells[1], height)
        self.extra_cells = (cols - self.LOGICIAN_CELLS[0], rows - self.LOGICIAN_CELLS[1])
        rows -= getattr(self, 'covered_rows', 0)            # the menu's rows
        left, low = m.rw(T, u + 0x21), m.rw(T, u + 0x23) - m.rw(T, u + 0x0b) + 1
        m.ww(T, u + 0x1d, cols)
        m.ww(T, u + 0x1b, rows)
        if status & 8:                                      # zoomed: each cell is shown twice as large
            cols, rows = cols // 2, rows // 2
        m.ww(T, u + 0x09, cols)
        m.ww(T, u + 0x0b, rows)
        col, row = m.rw(r[0], r[1] + 0x0b), m.rw(r[0], r[1] + 0x0d)
        if not left <= col < left + cols:
            left = col - cols // 2
        if not low <= row < low + rows:
            low = row - rows // 2
        left, low = max(x0, min(left, x0 + width - cols)), max(y0, min(low, y0 + height - rows))
        m.ww(T, u + 0x21, left)
        m.ww(T, u + 0x23, low + rows - 1)
        self.log(f'          visible part of unit 1 now {cols} x {rows} from ({left},{low})')

    def scr_07(self, msg):
        """The unit's display modes (SCR_SCREEN 05a4): +0x1c is 0 display on, 1 off, 2 toggle (status bit 0x02), or 3
        reverse video on, 4 off, 5 toggle (bit 0x01, SCR_SCREEN 0081). Maestro then loads the unit's control port;
        render.py reads the status byte instead."""
        m = self.mem
        at = m.rb(msg[0], msg[1] + 0x1a) * 0x2d + 0x0d
        what = m.rb(msg[0], msg[1] + 0x1c)
        if what > 5:
            return 0xfef3
        bit = 2 if what < 3 else 1
        v = m.rb(self.unit_table, at)
        m.wb(self.unit_table, at, (v | bit, v & ~bit & 0xff, v ^ bit)[what % 3])
        return OK

    def scr_17(self, msg):
        """The grid (SCWRIT 06a5): on a graphics unit, toggle bit 0x10 of row 3 of one glyph in plane 0: the blank one,
        glyph-table entry 0 of the first loaded font (1-15), which cleared cells hold. So one dot appears in, or
        goes from, the middle of every empty cell. Then toggle the unit's status bit 0x10. Done here because the
        font planes are not in the emulated memory."""
        m = self.mem
        at = m.rb(msg[0], msg[1] + 0x1a) * 0x2d + 0x0d
        status = m.rb(self.unit_table, at)
        font = next((n for n in range(1, 16) if m.rb(self.font_table, 6 * n + 1) & 1), None)
        if status & 4 or font is None:
            return OK
        sel, off = m.rw(self.font_table, 6 * font + 4), m.rw(self.font_table, 6 * font + 2)
        glyph = m.rw(sel, off + 0x0f) + m.rw(sel, off + 0x0a)
        self.font_planes[0][(glyph * 8 + 3) & 0x1fff] ^= 0x10
        m.wb(self.unit_table, at, status ^ 0x10)
        self.log(f'          grid {"off" if status & 0x10 else "on"} (glyph {glyph:#x} of font {font})')
        return OK

    def scr_11(self, msg):
        """Read the window size (SCR_DISP_UTILITIES 0687): into the buffer at +0x1c, +0 status, +1/+3 the window's
        width and height, +5/+7 the visible columns and rows (capped), +9 the scroll flag, +0x0b/+0x0d the cursor
        relative to the window, +0x0f the saved cell, +0x11 the record's +0x13."""
        m = self.mem
        unit, win = m.rb(msg[0], msg[1] + 0x1a), m.rb(msg[0], msg[1] + 0x1b)
        out = self.msg_ptr(msg, 0x1c)
        u = unit * 0x2d
        T = self.unit_table
        recs = m.rw(T, u + 0x19)
        r = 0x25 * win
        w, h = m.rw(recs, r + 4), m.rw(recs, r + 6)
        m.wb(out[0], out[1], m.rb(T, u + 0x0d))
        m.ww(out[0], out[1] + 1, w)
        m.ww(out[0], out[1] + 3, h)
        m.ww(out[0], out[1] + 5, min(m.rw(T, u + 9), w))
        m.ww(out[0], out[1] + 7, min(m.rw(T, u + 0x0b), h))
        m.ww(out[0], out[1] + 9, m.rb(recs, r + 8))
        m.ww(out[0], out[1] + 0x0b, m.rw(recs, r + 0x0b) - m.rw(recs, r))
        m.ww(out[0], out[1] + 0x0d, m.rw(recs, r + 0x0d) - m.rw(recs, r + 2))
        m.ww(out[0], out[1] + 0x0f, m.rw(recs, r + 0x0f))
        m.ww(out[0], out[1] + 0x11, m.rw(recs, r + 0x13))

    def scr_1e(self, msg):
        """Change how many rows of a unit are visible (SCR_SCREEN 08f5): add +0x1c to the count (unit +0x1b, and +0x0b,
        which is half of it while zoomed). With +0x1e = 0 the bottom row stays where it is and the scroll position
        (+0x23, the top row) moves; with 1 the top row stays. The cursor is brought back into the visible part. If the
        console loses the rows the cursor is in, the cursor goes to the first cell of DED's window."""
        m, T = self.mem, self.unit_table
        unit, win = m.rb(msg[0], msg[1] + 0x1a), m.rb(msg[0], msg[1] + 0x1b)
        keep_top = m.rb(msg[0], msg[1] + 0x1e)
        if keep_top > 1:
            return 0xfeea
        u = unit * 0x2d
        r = self.window_record(unit, win)
        low = (m.rw(T, u + 0x23) - m.rw(T, u + 0x0b) + 1) & 0xffff
        row = m.rw(r[0], r[1] + 0x0d)
        rows = (m.rw(T, u + 0x1b) + m.rw(msg[0], msg[1] + 0x1c)) & 0xffff
        m.ww(T, u + 0x1b, rows)
        m.ww(T, u + 0x0b, rows // 2 if m.rb(T, u + 0x0d) & 8 and not m.rb(T, u + 0x0d) & 4 else rows)
        if not keep_top:
            m.ww(T, u + 0x23, (low + m.rw(T, u + 0x0b) - 1) & 0xffff)
        single = m.rb(T, u + 0x0e) == 1 and m.rb(r[0], r[1] + 0x15) & 2
        if single and row < low:
            m.ww(T, u + 0x23, (low + m.rw(T, u + 0x23) - row) & 0xffff)
        self.call_far((self.mseg(188), 0x889), [T, u, r[0], r[1], T, u + 0x23])     # keep the view inside the window
        top = m.rw(T, u + 0x23)
        if single:
            row = min(max(row, top - m.rw(T, u + 0x0b) + 1), top)
            self.hide_cursor(r)
            m.ww(r[0], r[1] + 0x0d, row)
            self.show_cursor(r)
        owner = getattr(self, 'cursor_owner', None)
        if unit == 0 and owner and owner[0] == 0 and m.rb(T, 0x2d + 0x0e) == 1:
            o = self.window_record(*owner)
            if m.rw(o[0], o[1] + 0x0d) > top:
                w = self.window_record(1, 0)
                self.set_cursor(1, 0, m.rw(w[0], w[1]), m.rw(w[0], w[1] + 2))
        return OK

    def scr_6f(self, msg):
        """Divide the screen between the units, sent by MENU_SHOW (SCR_MGR 0216): +0x1c is the change in DED's visible
        rows (unit 1) and +0x1e in the console's (unit 0), with +0x20 and +0x21 as request 0x1e's flag for each. Both
        counts must stay 0-118. SCR_MGR passes the changes to the units as request 0x1e, the console's first."""
        m, T = self.mem, self.unit_table

        def signed(v):
            return v - 0x10000 if v & 0x8000 else v
        split = (signed(m.rw(msg[0], msg[1] + 0x1c)), signed(m.rw(msg[0], msg[1] + 0x1e)),
                 m.rb(msg[0], msg[1] + 0x20), m.rb(msg[0], msg[1] + 0x21))
        # The menu code works from Maestro's own row counts (98, or 78 beside DED's menu) and sends the difference from
        # the present one, so a larger screen (fit_screen) keeps its extra rows by adding them back.
        split = (split[0] + self.extra_cells[1],) + split[1:]
        if not (0 <= split[0] + m.rw(T, 0x48) <= 0x76 + max(self.extra_cells[1], 0) and 0 <= split[1] + m.rw(T, 0x1b) <= 0x76) or max(split[2:]) > 1:
            return 0xfef4
        sub = self.__dict__.setdefault('_split_msg', self.alloc(0x30))
        for unit, rows, keep_top in ((0, split[1], split[3]), (1, split[0], split[2])):
            m.write(sub, 0, bytes(0x30))
            m.ww(sub, 0x10, 0x1e)
            m.wb(sub, 0x1a, unit)
            m.ww(sub, 0x1c, rows & 0xffff)
            m.wb(sub, 0x1e, keep_top)
            self.scr_1e((sub, 0))
        self.menu_rows = max(0, getattr(self, 'menu_rows', 0) + split[1])
        self.covered_rows = getattr(self, 'covered_rows', 0) - split[0]     # for render.screen_layout
        self.log(f'          display split {split}; menu rows now {self.menu_rows}')

    def scr_21(self, msg):
        """Where is the cursor (SCR_MGR, then SCR_DISP_UTILITIES 07a2): the reply's +0x1a/+0x1b get the unit and
        window holding the cursor, and the buffer at +0x1c its column and row relative to that window."""
        m = self.mem
        unit, win = m.rb(*self.cursor_at), m.rb(self.cursor_at[0], self.cursor_at[1] + 1)
        if unit >= 2:
            return 0xfedc
        m.wb(msg[0], msg[1] + 0x1a, unit)
        m.wb(msg[0], msg[1] + 0x1b, win)
        r = self.window_record(unit, win)
        out = self.msg_ptr(msg, 0x1c)
        m.ww(out[0], out[1], (m.rw(r[0], r[1] + 0x0b) - m.rw(r[0], r[1])) & 0xffff)
        m.ww(out[0], out[1] + 2, (m.rw(r[0], r[1] + 0x0d) - m.rw(r[0], r[1] + 2)) & 0xffff)

    def scr_24(self, msg):
        """Give the cursor to window +0x1b of unit +0x1a (SCR_SCREEN 0c5c → SCR_DISP_UTILITIES 1256): hide it in the
        window that has it and clear that record's cursor flag (+0x15 bit 0x02), record the new unit and window
        (SCR_GET_GLOBAL items 3 and 4), set the flag and show it there. With +0x1c = 1 it is also placed at
        (+0x1d, +0x1f) relative to the window (SCR_DISP_UTILITIES 0448)."""
        m = self.mem
        unit, win = m.rb(msg[0], msg[1] + 0x1a), m.rb(msg[0], msg[1] + 0x1b)
        cb = self.cursor_at
        if m.rb(*cb) < 2 and getattr(self, 'cursor_owner', None):
            old = self.window_record(*self.cursor_owner)
            self.hide_cursor(old)
            m.wb(old[0], old[1] + 0x15, m.rb(old[0], old[1] + 0x15) & ~2 & 0xff)
        m.wb(cb[0], cb[1], unit)
        m.wb(cb[0], cb[1] + 1, win)
        self.cursor_owner = (unit, win)
        r = self.window_record(unit, win)
        m.wb(r[0], r[1] + 0x15, m.rb(r[0], r[1] + 0x15) | 2)
        mode = m.rb(msg[0], msg[1] + 0x1c)
        if mode == 1:
            m.ww(r[0], r[1] + 0x0b, m.rw(msg[0], msg[1] + 0x1d) + m.rw(r[0], r[1]))
            m.ww(r[0], r[1] + 0x0d, m.rw(msg[0], msg[1] + 0x1f) + m.rw(r[0], r[1] + 2))
        self.show_cursor(r)
        self.log(f'          cursor to unit {unit} window {win} at ({m.rw(r[0], r[1] + 0x0b)}, '
                 f'{m.rw(r[0], r[1] + 0x0d)})')

    def scr_20(self, msg):
        """Clear a window's attachments (SCR_SCREEN 0b97; CED's EXIT and QUIT send it on the way out): window +0x1b
        of unit +0x1a, or every window of the unit (the count at unit record +0x0e) when +0x1b is 0xFF. In each
        window record the words at +0x1b, +0x1d, +0x1f, +0x21 and +0x23 become 0."""
        m = self.mem
        unit, win = m.rb(msg[0], msg[1] + 0x1a), m.rb(msg[0], msg[1] + 0x1b)
        u = unit * 0x2d
        recs = (m.rw(self.unit_table, u + 0x19), m.rw(self.unit_table, u + 0x17))
        wins = range(m.rb(self.unit_table, u + 0x0e)) if win == 0xff else (win,)
        for w in wins:
            for off in (0x1b, 0x1d, 0x1f, 0x21, 0x23):
                m.ww(recs[0], recs[1] + 0x25 * w + off, 0)
        self.log(f'          unit {unit}: window {"all" if win == 0xff else win} attachments cleared')
        return OK

    def scr_1f(self, msg):
        """Register display-request handlers: +0x1c count, +0x1e far pointer to the codes (words), +0x22 far pointer
        to the handlers (far pointers). DED registers its own drawing code (DSHMGR) for 0x26-0x31, 0x13, 0x23."""
        m = self.mem
        n = m.rw(msg[0], msg[1] + 0x1c)
        codes, handlers = self.msg_ptr(msg, 0x1e), self.msg_ptr(msg, 0x22)
        self.display_handlers = {}
        for i in range(n):
            c = m.rw(codes[0], codes[1] + 2 * i)
            self.display_handlers[c] = (m.rw(handlers[0], handlers[1] + 4 * i + 2),
                                        m.rw(handlers[0], handlers[1] + 4 * i))
        self.log('          registered display handlers: ' +
                 ', '.join(f'{c:#x}' for c in sorted(self.display_handlers)))

    def msg_ptr(self, msg, off):
        return self.mem.rw(msg[0], msg[1] + off + 2), self.mem.rw(msg[0], msg[1] + off)

    def scr_6a(self, msg):
        """Reset the fonts (SCFONT 05d0): every plane blank (0xFF, fonts are active-low); the next free byte is 0x10
        (glyphs 0 and 1 stay blank); font 0, the system text font, is the character generator outside the 1024 RAM
        glyphs: its record (FONT_DS 0x7f0, Maestro's TEXT_FONT module) gets offset 0x2000, glyph base 0x400, and
        its 128-entry table maps a character to 0x400 + 2n (the top half; the bottom half is the next glyph). Fonts
        1-15 are marked free (0xFF, not loaded, no record)."""
        m = self.mem
        self.font_planes = [bytearray(b'\xff' * 0x2000) for _ in range(3)]
        self.font_next = 0x10
        self.fonts = {}
        for n in range(16):
            m.write(self.font_table, 6 * n, b'\xff\x00\x00\x00\x00\x00')
        rom = self.rom_font()
        if rom:
            sel, off = rom
            m.ww(sel, off + 4, 0x2000)
            m.ww(sel, off + 0x0a, 0x400)
            m.wb(self.font_table, 1, 0xff)
            self.put_ptr((self.font_table, 2), sel, off)
            self.fonts[0] = {'record': sel, 'base': 0x400, 'count': 0, 'mode': 0xff}

    def scr_6e(self, msg):
        """A font's size in bytes (SCFONT 0ffc, sent by CED's SAVE): font number +0x1c (0xfee7 unless < 16); its
        record from the font table (+2 far pointer; 0xfee4 if none); +0x1e gets record +0x0c * 2 + record +6 + 0x14."""
        m = self.mem
        n = m.rb(msg[0], msg[1] + 0x1c)
        if n >= 0x10:
            return 0xfee7
        off, sel = m.rw(self.font_table, 6 * n + 2), m.rw(self.font_table, 6 * n + 4)
        if not (off | sel):
            return 0xfee4
        size = m.rw(sel, off + 0x0c) * 2 + m.rw(sel, off + 6) + 0x14
        m.ww(msg[0], msg[1] + 0x1e, size & 0xffff)
        self.log(f'          font {n} size {size:#x}')
        return OK

    def scr_6c(self, msg):
        """Unload a font (SCFONT 0b51 with mode 0; sent by CED's SAVE, which copies its font out first). Font number
        +0x1c (0xfee7 unless < 16), its record from the font table (0xfee4 if none; 0xfee2 if its glyphs are not in
        the planes, offset >= 0x2000, the system font). With a buffer at +0x20 (capacity +0x1e, 0xfee1 if less than
        table words * 2 + bytes + 0x14) the font is copied out in scr_71's form: +0x0e 0 (one plane: plane 0, as
        mode 0 reads), +0x10 glyph count, +0x12 table length, +0x14 the bitmaps, then the table. Then its glyph
        bytes leave the planes: later bytes move down and the freed end is blanked (0xFF); fonts above it move
        down; its table entry becomes free (mode 0xFF, not loaded, no record), and fonts that shared its glyphs
        (mode byte = its number) are marked not loaded. SCFONT 04e4 also reclaims the record's space in Maestro's
        record heap; here records are separate allocations and are left."""
        m = self.mem
        n = m.rb(msg[0], msg[1] + 0x1c)
        if n >= 0x10:
            return 0xfee7
        off, sel = m.rw(self.font_table, 6 * n + 2), m.rw(self.font_table, 6 * n + 4)
        if not (off | sel):
            return 0xfee4
        start, size, tlen = m.rw(sel, off + 4), m.rw(sel, off + 6), m.rw(sel, off + 0x0c)
        if start >= 0x2000:
            return 0xfee2
        out = self.msg_ptr(msg, 0x20)
        if out != (0, 0):
            if m.rw(msg[0], msg[1] + 0x1e) < tlen * 2 + size + 0x14:
                return 0xfee1
            m.ww(out[0], out[1] + 0x0e, 0)
            m.ww(out[0], out[1] + 0x10, size >> 3)
            m.ww(out[0], out[1] + 0x12, tlen)
            m.write(out[0], out[1] + 0x14, bytes(self.font_planes[0][start:start + size]))
            m.write(out[0], out[1] + 0x14 + size, m.read(sel, off + 0x0f, 2 * tlen))
        if size:
            end = self.font_next
            for p in self.font_planes:
                p[start:end - size] = p[start + size:end]
                p[end - size:end] = b'\xff' * size
            self.font_next = end - size
            for n2 in range(16):
                o2, s2 = m.rw(self.font_table, 6 * n2 + 2), m.rw(self.font_table, 6 * n2 + 4)
                if n2 == n or not (o2 | s2):
                    continue
                b2 = m.rw(s2, o2 + 4)
                if start < b2 < 0x2000:
                    m.ww(s2, o2 + 4, b2 - size)
                    m.ww(s2, o2 + 0x0a, (b2 - size) >> 3)
                    if n2 in self.fonts:
                        self.fonts[n2]['base'] = (b2 - size) >> 3
        m.write(self.font_table, 6 * n, b'\xff\x00\x00\x00\x00\x00')
        self.fonts.pop(n, None)
        for n2 in range(16):
            if m.rb(self.font_table, 6 * n2) == n:
                m.wb(self.font_table, 6 * n2 + 1, 0)
        self.log(f'          font {n} unloaded: {size} bytes from {start:#x}')
        return OK

    def rom_font(self):
        """(selector, offset) of the system font's record, from SCFONT data 0x21a (Maestro's FONT_DS 0x7f0); the
        bitmaps are FONT_DS's first 0x7f0 bytes, 8 per glyph."""
        if self.mseg(181) is None:
            return None
        return self.mem.rw(self.mseg(181), 0x21c), self.mem.rw(self.mseg(181), 0x21a)

    def scr_6b(self, msg):
        """Load a font into plane 0 only (SCFONT 06f1 with argument 0, sent by CED after its SAVE has unloaded the
        font, 0x6c): see load_font."""
        return self.load_font(msg, 0)

    def scr_71(self, msg):
        return self.load_font(msg, 2)

    def load_font(self, msg, arg=2):
        """Load a font (SCFONT 06f1): +0x1c font number, +0x1d mode (3 = expand a one-plane font to pixel value 3,
        0xFF = the font is already in three planes), +0x20 far pointer to the font: +0x0e 2 if three-plane, +0x10
        glyph count, +0x12 table length, +0x14 the bitmaps (8 bytes per glyph, per plane), then the table.
        Builds Maestro's font record and its font-table entry (see make_screen_globals).
        arg is the procedure's argument: 2 for request 0x71, 0 for 0x6b. With 0 (SCFONT 0767 also forces it for a
        one-plane font) only plane 0 gets the bitmap, planes 1 and 2 are blanked (0xFF; SCFONT 08ae), and the table
        follows the first plane. Request 0x71's one-plane fonts keep the emulator's earlier handling (all three
        planes)."""
        m = self.mem
        num, mode = m.rb(msg[0], msg[1] + 0x1c), m.rb(msg[0], msg[1] + 0x1d)
        font = self.msg_ptr(msg, 0x20)
        if num >= 0x10 or not (mode == num or mode < 0x10 or mode == 0xff):
            return 0xfee7
        if m.rw(self.font_table, num * 6 + 2) or m.rw(self.font_table, num * 6 + 4):
            return 0xfee3
        planes3 = m.rw(font[0], font[1] + 0x0e) == 2 and arg != 0
        count, tlen = m.rw(font[0], font[1] + 0x10), m.rw(font[0], font[1] + 0x12)
        size = count * 8
        if self.font_next + size > 0x2000:
            return 0xfee8
        base = self.font_next
        nplanes = 3 if planes3 else 1
        bitmaps = [m.read(font[0], font[1] + 0x14 + p * size, size) for p in range(nplanes)]
        table = m.read(font[0], font[1] + 0x14 + nplanes * size, 2 * tlen)
        linked = False
        if mode == 0xff:
            for p in range(3):
                if planes3:
                    self.font_planes[p][base:base + size] = bitmaps[p]
                elif arg == 0:
                    self.font_planes[p][base:base + size] = bitmaps[0] if p == 0 else b'\xff' * size
                else:
                    self.font_planes[p][base:base + size] = bitmaps[0]
        else:
            # mode < 0x10: a character table over font[mode]'s glyphs (SCFONT 0ade). Nothing goes into the planes;
            # the record takes font[mode]'s offset and glyph base if it is loaded, and is otherwise marked not
            # loaded until font[mode] arrives (the fix-up below). DED's text and rotate fonts (mode 3) index the
            # symbol font: GRAPHIC.FONT maps character c to glyph 2 * (c - 32).
            src = self.fonts.get(mode)
            if src and m.rb(self.font_table, mode * 6) == 0xff:
                base, linked = src['base'] * 8, True
            size = 0
        rec = self.alloc(0x11 + 2 * tlen)
        m.ww(rec, 4, base)
        m.ww(rec, 6, size)
        m.ww(rec, 8, count)
        m.ww(rec, 0x0a, base // 8)
        m.ww(rec, 0x0c, tlen)
        m.wb(rec, 0x0e, num)
        m.write(rec, 0x0f, table)
        m.wb(self.font_table, num * 6, mode)
        m.wb(self.font_table, num * 6 + 1, 0xff if mode == 0xff or linked else 0)
        m.ww(self.font_table, num * 6 + 2, 0)
        m.ww(self.font_table, num * 6 + 4, rec)
        self.fonts[num] = {'record': rec, 'base': base // 8, 'count': count, 'mode': mode}
        if mode == 0xff:
            # SCFONT 0a83: every font waiting on this one (mode byte = this font's number) now shares its glyphs
            for n2 in range(16):
                r2 = m.rw(self.font_table, n2 * 6 + 4)
                if n2 != num and m.rb(self.font_table, n2 * 6) == num and r2:
                    m.ww(r2, 4, base)
                    m.ww(r2, 0x0a, base // 8)
                    m.wb(self.font_table, n2 * 6 + 1, 0xff)
                    self.fonts[n2]['base'] = base // 8
                    self.log(f'          font {n2} now uses font {num}\'s glyphs from glyph {base // 8}')
            self.font_next += size
        self.log(f'          font {num}: {count} glyphs at glyph {base // 8}, {tlen} table entries, mode {mode:#x}')

    def scr_73(self, msg):
        """The colour map (SCFONT 117a): +0x1c the number of entries, +0x1e far pointer to (pixel value, 3-3-2 RGB)
        word pairs (README.md, "The colour table")."""
        m = self.mem
        n = m.rw(msg[0], msg[1] + 0x1c)
        pairs = self.msg_ptr(msg, 0x1e)
        if not hasattr(self, 'palette'):
            self.palette = [0] * 32
        for i in range(n):
            pix = m.rw(pairs[0], pairs[1] + 4 * i)
            rgb = m.rw(pairs[0], pairs[1] + 4 * i + 2)
            if pix < 32:
                self.palette[pix] = rgb & 0xff
        self.log(f'          colour map: {n} entries')

    def serve_stamon_request_mbox(self, msg, code):
        """Maestro's status monitor: codes 8 and 9 carry a far pointer to text (+0x1a) and a word (+0x1e)."""
        text_ptr = (self.mem.rw(msg[0], msg[1] + 0x1c), self.mem.rw(msg[0], msg[1] + 0x1a))
        n = self.mem.rw(msg[0], msg[1] + 0x1e)
        text = self.mem.read(text_ptr[0], text_ptr[1], min(n, 200)).decode('latin-1') if text_ptr != (0, 0) else ''
        self.log(f'          status monitor {code}: {text!r}')

    def serve_raster_request_mbox(self, msg, code):
        """The rasterizer task (PLOT: CED sends code 6 to rasterize the screen for the plotter or a .RAST file).
        It is not emulated: the request is refused (status 0xffff) so that the program reports the failure."""
        self.log(f'          rasterizer request {code:#x}: not emulated, refused')
        return 0xffff

    # Event flags (SYS_EVENT_FLAG_SERVICES): the screen manager waits on one before writing cells (SCR_LINE_EDIT
    # 0002, from SCWRIT). There are no other tasks here, so a wait is satisfied at once.
    def SYS_SET_EVENT_FLAG(self):
        return OK

    def SYS_RESET_EVENT_FLAG(self):
        return OK

    def SYS_WAIT_EVENT_FLAG(self):
        return OK

    def SYS_TEST_EVENT_FLAG(self):
        return OK

    def SYS_RECEIVE_CONTROL(self):
        """(region): take a region (a lock); DED's display handlers bracket their work with it. No contention here."""
        return OK

    def SYS_SEND_CONTROL(self):
        return OK

    def SYS_BELL(self):
        """(): sound the bell; DED rings it when it rejects an input or reports a problem."""
        self.log('          *** bell')
        return OK

    def SYS_INIT_8087(self):
        """(): reset the 8087 coprocessor (UT87 001a: hardware ports 0xd9 and 0x82, FNINIT, FLDCW). SPARC calls it first,
        then stores the control word and takes a zero as "no coprocessor". The emulated x87 does not start in its
        reset state (its control word reads 0), so the engine's FPU registers get FNINIT's values: control word
        0x037F (all exceptions masked), status 0, every register empty. (Set on the running engine itself: an FNINIT
        run through call_far would reset the nested engine's FPU instead.) UT87's FLDCW loads the word at 0:0, which
        the boot code must have set; it is not traced and not done. The routine keeps every register, AX too."""
        from unicorn import x86_const as X87
        uc = self.cpu.uc
        uc.reg_write(X87.UC_X86_REG_FPCW, 0x037f)
        uc.reg_write(X87.UC_X86_REG_FPSW, 0)
        uc.reg_write(X87.UC_X86_REG_FPTAG, 0xffff)
        return self.cpu.r[AX]

    def SYS_SET_INTERRUPT_VECTOR(self):
        """(handler offset, handler segment, vector, mode, DS): SPARC (segment 1, 00d6) installs its own handlers for
        the processor's exceptions (vector 0 divide error, 5, ...), which report the fault (MW_term, MW_DUMP_STACK).
        Recorded only: the emulator stops on such a fault itself (Maestro's SYS_RESOURCE_MANAGER 03b4 enters the
        handler in its interrupt table)."""
        vec = self.w(2)
        self.__dict__.setdefault('int_vectors', {})[vec] = (self.w(1), self.w(0), self.w(3), self.w(4))
        self.log(f'          interrupt {vec:#x} -> {self.w(1):04x}:{self.w(0):04x} (recorded)')
        return OK

    def SYS_RESTORE_INTERRUPT_VECTOR(self):
        """(vector, ...): undoes SYS_SET_INTERRUPT_VECTOR; recorded only."""
        self.__dict__.setdefault('int_vectors', {}).pop(self.w(0), None)
        return OK

    def SYS_ENABLE_8087(self):
        """(): UT87 0048: FNCLEX and the coprocessor's interrupt enabled (hardware ports 0xd9, 0x82). SPARC calls it
        when it finds no coprocessor. Nothing to do here; every register is kept."""
        return self.cpu.r[AX]

    def SYS_GET_CONFIG(self):
        """(size, buffer): copy the system configuration block (at most 0x160 bytes; Maestro SY2CNF 0002 copies it
        from a block whose address is at 0:000c, probably set up by the boot monitor). DED reads byte 0x0f
        (1 = colour display, DECOLR_0b14); the other fields are unknown and left zero."""
        size, buf = self.w(0), self.p(1)
        if size > 0x160:
            return 0xffff
        cfg = bytearray(0x160)
        cfg[0x0f] = 1
        self.mem.write(buf[0], buf[1], bytes(cfg[:size]))
        return OK

    def SYS_CHECK_EXCEPTION(self):
        """(subsystem, w1, port, w4, w5, message number, code): report an error. DEHK07 calls it with subsystem
        0x10, DED's own message file ERR_016 (err016.json, message N for code -(0x100 + N)); printed to the log.
        As Maestro SYS_EXCEPTION_HDLR 003d, a code that is not negative is no exception: it returns 0 and reports
        nothing. Maestro's own code passes every status through it (MUH_SCROLL_WINDOW 0255, subsystem 4, during
        INFORM's listing, with status 2)."""
        sub, num, code = self.w(0), self.w(6), self.w(7)
        if code < 0x8000:
            return 0
        # message files: errNNN.json, from the release's /SYSERR ERR_NNN (subsystem NNN in decimal: 0x10 DED/CED's
        # ERR_016, 0x13 DANCE's ERR_019). Record n of the file (80-character records, CR-ended) is message n.
        tables = self.__dict__.setdefault('message_tables', {})
        if sub not in tables:
            import json
            p = os.path.join(os.path.dirname(__file__), f'err{sub:03d}.json')
            tables[sub] = json.load(open(p, encoding='utf-8')) if os.path.exists(p) else {}
        # The number comes from the code, not from the caller: SYS_EXCEPTION_HDLR 003d overwrites the caller's, which
        # for SIFT, SOM, DANCE and DRINK is one higher. Codes from 0xff01 are subsystem 1's, which has no table here.
        if code <= 0xff00:
            num = 0xff00 - code
        text = tables[sub].get(str(num), '?')
        self.log(f'          *** DED error {code:#06x} (subsystem {sub:#x}, message {num}): {text}')
        return OK

    def NETL_0009(self):
        """(&word): the last call of the 1983 tools' display start-up (DEPUBS 00c1: DANCE V4.04). Maestro 4.05 has no
        library 12, and later builds of DEPUBS do not call it. The word is for the network; 0 will do here, and only
        the modules that draw on the screen share its segment."""
        self.mem.ww(*self.p(0), 0)
        return OK

    def SYS_CREATE_SEGMENT(self):
        """(flags, size low, size high, &pointer): allocate memory, as a new segment; the pointer is sel:0000."""
        size = self.w(1) | (self.w(2) << 16)
        if size > 0x10000:
            return 0xfe9d
        sel = self.alloc(size)
        self.put_ptr(self.p(3), sel, 0)
        return OK

    def SYS_DELETE_SEGMENT(self):
        """(pointer): free memory allocated by SYS_CREATE_SEGMENT."""
        sel = self.p(0)[0]
        if not self.free(sel):
            return 0xfe9c
        return OK

    def SYS_FIND_GLOBAL_CATALOG_ITEM(self):
        """(w0, w1, type, &handle, &name): look up a catalogued object by its length-prefixed name. DED uses it for
        the screen manager's and the rasterizer's request mailboxes (type 0x0e)."""
        result, nm = self.p(3), self.p(5)
        name = self.string(nm)
        if name not in self.mailboxes:
            self.mailboxes[name] = self.next_handle
            self.next_handle += 1
        self.mem.ww(*result, self.mailboxes[name])
        self.log(f'          catalog item {name!r} -> {self.mailboxes[name]:#x}')
        return OK

    # ==== SYML (AH 2): symbol tables ===============================================================================
    # A table descriptor: +0 far pointer to the entries, +4 key length, +6 entry size, +8 entry count,
    # +0x0c index of the last entry found (Maestro SYMTAB).

    def table(self, ptr):
        m = self.mem
        base = (m.rw(ptr[0], ptr[1] + 2), m.rw(*ptr))
        return base, m.rw(ptr[0], ptr[1] + 4), m.rw(ptr[0], ptr[1] + 6), m.rw(ptr[0], ptr[1] + 8)

    def SYM_PATH_TO_PORT_NAME(self):
        """(&out, b2, b1, path): a port descriptor for a path, as Maestro SYMLOD 0194: a new segment of count * 20 + 9
        bytes; +0 the type (1, a file; 8 for a network path, which NETUTL tells), +1 b1, +2 b2, +3 0xFF for a
        remote path, then the path structure (count, its 4 bytes, the names) from +4. DLS asks for it for its
        configuration file."""
        out, b2, b1, path = self.p(0), self.w(2) & 0xff, self.w(3) & 0xff, self.p(4)
        n = self.mem.rb(*path)
        sel = self.alloc(n * 20 + 9)
        self.mem.write(sel, 0, bytes([self.PORT_FILE, b1, b2, 0]))
        self.mem.write(sel, 4, bytes(self.mem.read(path[0], path[1], n * 20 + 5)))
        self.put_ptr(out, sel, 0)
        return OK

    def SYM_LOAD_SYMBOL_TABLE(self):
        """(&table, path count, array of path pointers): load a symbol-table text file (Maestro SYMLOD 0b05/07b5).
        The file has "$FORMAT_CARD$", one format line of columns ("25A 5H 5H": width and type), "$END$", then one
        entry per line, its fields separated by blanks. Types (SYMLOD 04a6): D decimal, stored as a 2-byte number;
        C and A text, copied into a width-byte field and zero-padded; H hex, (width + 1) / 2 bytes, little-endian.
        The result is one zeroed block: a 0x0e-byte table descriptor (+0 entries pointer, +4 key length = the first
        column's width, +6 entry size, +8 and +0x0a count) followed by the entries. Lines of 1 character or less are
        skipped."""
        out, n, arr = self.p(0), self.w(2) & 0xff, self.p(3)
        path = None
        for i in range(max(n, 1)):
            p = (self.mem.rw(arr[0], arr[1] + 4 * i + 2), self.mem.rw(arr[0], arr[1] + 4 * i))
            t = self.path_text(p)
            if os.path.isfile(self.host_path(t)):
                path = t
                break
        if path is None:
            self.log(f'          symbol table not found')
            return 0xfeff
        text = open(self.host_path(path), 'rb').read().decode('latin-1')
        lines = text.replace('\r\n', '\r').replace('\n', '\r').split('\r')
        i = 0
        while i < len(lines) and not lines[i].strip().startswith('$FORMAT_CARD'):
            i += 1
        if i + 1 >= len(lines):
            self.log(f'          symbol table {path!r} has no $FORMAT_CARD$')
            return 0xfefe
        cols = []
        for tok in lines[i + 1].split():
            cols.append((int(tok[:-1]), tok[-1].upper()))
        i += 2
        while i < len(lines) and not lines[i].strip().startswith('$END'):
            i += 1
        sizes = []
        for w, t in cols:
            sizes.append(2 if t == 'D' and w else w if t in 'CA' else (w + 1) // 2)
        size = sum(sizes)
        entries = []
        ident = set('ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_$&~#?*.:')   # SYMLOD_DATA +0xdf
        for line in lines[i + 1:]:
            if len(line) <= 1:
                continue
            # SYM_PARSE_DATA_LINE (SYMLOD 062f) walks the line with a cursor. A (SYM_PARSE_IDENT 03a2) skips blanks
            # and takes identifier characters; C (02b8) takes the characters as they are from the cursor, blanks
            # included, up to the end of the line or the width: in NESTED ("15A 80C") the path field starts with
            # the blanks after the name, which SOM (SIFSUP 12d4) skips. D and H skip blanks and take a number.
            pos, toks = 0, []
            for w, t in cols:
                if t == 'C':
                    toks.append(line[pos:pos + w])
                    pos += len(toks[-1])
                    continue
                while pos < len(line) and line[pos] == ' ':
                    pos += 1
                start = pos
                if t == 'A':
                    while pos < len(line) and pos - start < w and line[pos] in ident:
                        pos += 1
                else:
                    while pos < len(line) and line[pos] != ' ':
                        pos += 1
                toks.append(line[start:pos])
            e = bytearray()
            for (w, t), sz, tok in zip(cols, sizes, toks):
                if t in 'CA':
                    e += tok.encode('latin-1')[:w].ljust(sz, b'\0')
                elif t == 'H':
                    t2 = tok[:-1] if tok[-1:] in 'Hh' else tok      # COLOR_TAB writes 07H
                    v = int(t2, 16) if t2 else 0
                    e += (v & ((1 << (8 * sz)) - 1)).to_bytes(sz, 'little')
                else:
                    t2 = tok[:-1] if tok[-1:] in 'Dd' else tok
                    v = int(t2) if t2 else 0
                    e += (v & ((1 << (8 * sz)) - 1)).to_bytes(sz, 'little')
            entries.append(bytes(e))
        sel = self.alloc(0x0e + size * len(entries))
        self.mem.ww(sel, 0, 0x0e)
        self.mem.ww(sel, 2, sel)
        self.mem.ww(sel, 4, cols[0][0] if cols else 0)
        self.mem.ww(sel, 6, size)
        self.mem.ww(sel, 8, len(entries))
        self.mem.ww(sel, 0x0a, len(entries))
        for k, e in enumerate(entries):
            self.mem.write(sel, 0x0e + k * size, e)
        self.put_ptr(out, sel, 0)
        self.log(f'          symbol table {path!r}: {len(entries)} entries of {size} bytes ({cols})')
        return OK

    def SYM_TERMINATE(self):
        return OK

    def SYM_FIND_ENTRY(self):
        """(&entry, name, table): the entry whose key (the first key-length bytes) equals the name; FEFE if none.
        As Maestro SYMTAB 04b4: linear search, the index is left at table + 0x0c."""
        out, name, tab = self.p(0), self.p(2), self.p(4)
        (bsel, boff), keylen, size, count = self.table(tab)
        key = self.mem.read(name[0], name[1], keylen)
        for i in range(count):
            off = boff + i * size
            if self.mem.read(bsel, off, keylen) == key:
                self.mem.ww(tab[0], tab[1] + 0xc, i)
                self.put_ptr(out, bsel, off)
                return OK
        self.mem.ww(tab[0], tab[1] + 0xc, count)
        self.put_ptr(out, bsel, boff + count * size)
        return 0xfefe

    # ==== SCRL (AH 10) =============================================================================================
    # ---- cell memory (Maestro DRAW_AREA, FILL_AREA, SCR_LINE_EDIT, SCR_SCREEN) ------------------------------------
    def cell(self, row, col):
        """The address of a cell: rows 0-127 are in the first page buffer, 128-255 in the second, 0x200 bytes a
        row (Maestro computes ((row << 8) | col) * 2 in 16 bits and picks the page by row < 0x80)."""
        return (self.page0 if row < 0x80 else self.page1), ((((row & 0xff) << 8) | (col & 0xff)) * 2) & 0xffff

    def glyph(self, font, index):
        """Font n's glyph-table entry [index] + the font's base (font record +0x0f table, +0x0a base)."""
        m = self.mem
        f = (m.rw(self.font_table, 6 * font + 4), m.rw(self.font_table, 6 * font + 2))
        return (m.rw(f[0], f[1] + 0x0f + 2 * index) + m.rw(f[0], f[1] + 0x0a)) & 0xffff

    def SCR_GET_FONT_PTR(self):
        """(&out, font): a far pointer to font n's record, from the font table (6 bytes a font: +1 0xFF when it is
        loaded, +2 the record), as SCR_MISC_MOD 0002; 0xfee7 for a font above 16 or not loaded. DLS's WAVE display
        asks for it."""
        out, n = self.p(0), self.w(2) & 0xff
        m = self.mem
        if n > 0x10 or m.rb(self.font_table, 6 * n + 1) != 0xff:
            return 0xfee7
        self.put_ptr(out, m.rw(self.font_table, 6 * n + 4), m.rw(self.font_table, 6 * n + 2))
        return OK

    def SCR_WRITE_AREA(self):
        """(area, attribute, row, column), DRAW_AREA 0000: area = [font byte][width][height][cells]; each cell's
        top three bits are kept, its low 13 bits index the font's glyph table, and the attribute's top three bits
        are OR'd in."""
        m = self.mem
        a, attr, row, col = self.p(0), self.w(2) & 0xe000, self.w(3), self.w(4)
        font = m.rb(a[0], a[1])
        width, height = m.rw(a[0], a[1] + 1), m.rw(a[0], a[1] + 3)
        src = a[1] + 5
        for y in range(height):
            for x in range(width):
                c = m.rw(a[0], src)
                src += 2
                v = (c & 0xe000) | self.glyph(font, c & 0x1fff)
                m.ww(*self.cell(row + y, col + x), v | attr)
        return OK

    def SCR_FILL_AREA(self):
        """(&{width, height}, glyph index, font, row, column), FILL_AREA 0000: every cell of the rectangle gets the
        font's glyph [index], with no attribute bits."""
        m = self.mem
        size, index, font, row, col = self.p(0), self.w(2), self.w(3) & 0xff, self.w(4), self.w(5)
        width, height = m.rw(size[0], size[1]), m.rw(size[0], size[1] + 2)
        v = self.glyph(font, index)
        for y in range(height):
            for x in range(width):
                m.ww(*self.cell(row + y, col + x), v)
        return OK

    def hide_cursor(self, r):
        """SCR_LINE_EDIT 00ce: put back the cell saved under window record r's cursor (+0x0f)."""
        m = self.mem
        if m.rb(r[0], r[1] + 0x15) & 2:
            m.ww(*self.cell(m.rw(r[0], r[1] + 0x0d), m.rw(r[0], r[1] + 0x0b)), m.rw(r[0], r[1] + 0x0f))

    def show_cursor(self, r):
        """SCR_LINE_EDIT 0114: save the cell under the cursor in +0x0f and replace its attribute bits by the cursor
        attribute +0x11 (without blink when the cell already blinks)."""
        m = self.mem
        if m.rb(r[0], r[1] + 0x15) & 2:
            at = self.cell(m.rw(r[0], r[1] + 0x0d), m.rw(r[0], r[1] + 0x0b))
            c = m.rw(*at)
            m.ww(r[0], r[1] + 0x0f, c)
            attr = m.rw(r[0], r[1] + 0x11)
            if c & 0x4000:
                attr &= 0xbfff
            m.ww(*at, (c & 0x1fff) | attr)

    def window_record(self, unit, win):
        """Unit record +0x17 is a far pointer to the unit's window records, 0x25 bytes each."""
        u = unit * 0x2d
        return self.mem.rw(self.unit_table, u + 0x19), self.mem.rw(self.unit_table, u + 0x17) + 0x25 * win

    def SCR_HIDE_CURSOR(self):
        """(&window record)."""
        self.hide_cursor(self.p(0))
        return OK

    def SCR_SHOW_CURSOR(self):
        """(&window record)."""
        self.show_cursor(self.p(0))
        return OK

    def SCR_MOVE_CURSOR(self):
        """(row, column, &window record), SCR_LINE_EDIT 01c8: hide, store the column (+0x0b) and row (+0x0d), show."""
        r = self.p(2)
        self.hide_cursor(r)
        self.mem.ww(r[0], r[1] + 0x0b, self.w(1))
        self.mem.ww(r[0], r[1] + 0x0d, self.w(0))
        self.show_cursor(r)
        return OK

    def save_restore(self, msg, save):
        """SCR_SCREEN 06f2 (save) / 062b (restore), also requests 0x14/0x15: msg +0x1a unit, +0x1b window, +0x1c far
        pointer to a buffer B. With B[0] bit 0 set the rectangle's corner is B+1/B+3 (relative to the window);
        otherwise it is the cursor, and B+1/B+3 get it. The cursor is hidden, the cells are copied between the
        screen and B+5 ({width, height, cells}; DRAW_AREA 00c8/014f), and the cursor is shown again."""
        m = self.mem
        r = self.window_record(m.rb(msg[0], msg[1] + 0x1a), m.rb(msg[0], msg[1] + 0x1b))
        b = self.msg_ptr(msg, 0x1c)
        if m.rb(*b) & 1:
            col = m.rw(b[0], b[1] + 1) + m.rw(r[0], r[1])
            row = m.rw(b[0], b[1] + 3) + m.rw(r[0], r[1] + 2)
        else:
            col, row = m.rw(r[0], r[1] + 0x0b), m.rw(r[0], r[1] + 0x0d)
            m.ww(b[0], b[1] + 1, (col - m.rw(r[0], r[1])) & 0xffff)
            m.ww(b[0], b[1] + 3, (row - m.rw(r[0], r[1] + 2)) & 0xffff)
        self.hide_cursor(r)
        w, h = m.rw(b[0], b[1] + 5), m.rw(b[0], b[1] + 7)
        at = b[1] + 9
        for y in range(h):
            for x in range(w):
                c = self.cell(row + y, col + x)
                if save:
                    m.ww(b[0], at, m.rw(*c))
                else:
                    m.ww(*c, m.rw(b[0], at))
                at += 2
        self.show_cursor(r)
        return OK

    def SCR_SAVE_AREA(self):
        """(&message block): save the cells under an overlay (DSHOVR_0387)."""
        return self.save_restore(self.p(0), True)

    def SCR_RESTORE_AREA(self):
        """(&message block): put them back (DSHOVR_056b)."""
        return self.save_restore(self.p(0), False)

    def scr_14(self, msg):
        return self.save_restore(msg, True)

    def scr_15(self, msg):
        return self.save_restore(msg, False)

    def SCR_DISPLAY_ONOFF(self):
        """(flag, unit), SCR_SCREEN 00ce: 0 sets status bit 0x02 (display on), 1 clears it, 2 toggles it."""
        m = self.mem
        flag, unit = self.w(0) & 0xff, self.w(1) & 0xff
        s = m.rb(self.unit_table, unit * 0x2d + 0x0d)
        s = s | 2 if flag == 0 else s & ~2 if flag == 1 else s ^ 2 if flag == 2 else s
        m.wb(self.unit_table, unit * 0x2d + 0x0d, s & 0xff)
        return OK

    def SCR_LOAD_SCROLL(self):
        """(unit), SCR_SCREEN 0038: the hardware scroll registers take the unit's pan position (+0x21 x, +0x23 y)."""
        m = self.mem
        unit = self.w(0) & 0xff
        u = unit * 0x2d
        self.scroll = getattr(self, 'scroll', {})
        self.scroll[unit] = (m.rw(self.unit_table, u + 0x21), m.rw(self.unit_table, u + 0x23))
        return OK

    def SCR_GET_GLOBAL(self, ):
        """(&ptr, item): a far pointer to one of the screen manager's global structures (make_screen_globals)."""
        ptr, item = self.p(0), self.w(2)
        if item not in self.globals:
            return 0xffff
        sel, off = self.globals[item]
        self.put_ptr(ptr, sel, off)
        return OK

    # ==== CMDL (AH 4): the command context ========================================================================
    def port_desc(self, port, ctx):
        return self.mem.rw(ctx[0], ctx[1] + self.PORT_FIELDS[port] + 2), \
            self.mem.rw(ctx[0], ctx[1] + self.PORT_FIELDS[port])

    def CMD_GET_PORT(self):
        """(&out, port, context): the port's descriptor."""
        out, port, ctx = self.p(0), self.w(2) & 0xff, self.p(3)
        self.put_ptr(out, *self.port_desc(port, ctx))
        return OK

    def CMD_GET_OPTION_COUNT(self):
        """(): the number of options the command was given (CMD_ACCESS 015a: the count byte of the option list at
        job context + 0x44), in AX."""
        ctx = self.get_job_context()
        opts = (self.mem.rw(ctx, 0x46), self.mem.rw(ctx, 0x44))
        return self.mem.rb(*opts)

    def CMD_GET_OPTION_STRING(self):
        """(&out, n): a far pointer to the command's option n (from 1) in the option list at job context + 0x44:
        list + 5 + (n - 1) * 0x14, the option's length byte and text (CMD_ACCESS 019a). 0xfeab if there are fewer
        than n options. SPARC reads its file name and switches this way."""
        out, n = self.p(0), self.w(2)
        ctx = self.get_job_context()
        opts = (self.mem.rw(ctx, 0x46), self.mem.rw(ctx, 0x44))
        if self.mem.rb(*opts) < n or n == 0:
            return 0xfeab
        self.put_ptr(out, opts[0], opts[1] + 5 + (n - 1) * 0x14)
        return OK

    def CMD_MATCH_OPTION_STRING(self, prefix=False):
        """(string): the number (from 1) of the command's option equal to the length-prefixed string, 0 if none
        (CMD_ACCESS 0206: compares each 20-byte option entry, length byte and text). TIN_DEMO asks for "E"."""
        s = self.p(0)
        n = self.mem.rb(*s)
        want = bytes(self.mem.read(s[0], s[1] + 1, n))
        ctx = self.get_job_context()
        opts = (self.mem.rw(ctx, 0x46), self.mem.rw(ctx, 0x44))
        for k in range(1, self.mem.rb(*opts) + 1):
            e = (opts[0], opts[1] + 5 + (k - 1) * 0x14)
            ln = self.mem.rb(*e)
            text = bytes(self.mem.read(e[0], e[1] + 1, ln))
            if (text.startswith(want) and n <= ln) if prefix else text == want:
                return k
        return 0

    def CMD_MATCH_OPTION_PREFIX(self):
        """(string): the number of the first option that starts with the string, 0 if none (CMD_ACCESS 02a4: the
        string no longer than the option, its characters equal to the option's first ones)."""
        return self.CMD_MATCH_OPTION_STRING(prefix=True)

    def CMD_GET_PORT_INFO(self):
        """(&name, &type, &byte1, port): about a port of the job's own context (CMD_ACCESS 0079): its descriptor's
        type byte (+0) into *type, its byte +1 into *byte1, and a far pointer to its path (+4) into *name; null
        pointers are skipped. 0xfef8 for a port above 0x1e. DRINK asks for it."""
        name, kind, b1, port = self.p(0), self.p(2), self.p(4), self.w(6) & 0xff
        if port > 0x1e:
            return 0xfef8
        ctx = self.get_job_context()
        m = self.mem
        if port < len(self.PORT_FIELDS):
            d = self.port_desc(port, (ctx, 0))
        else:
            d = (self.alloc(0x80), 0)           # a port the context does not have: an empty descriptor
        if b1 != (0, 0):
            m.wb(b1[0], b1[1], m.rb(d[0], d[1] + 1))
        if kind != (0, 0):
            m.wb(kind[0], kind[1], m.rb(*d))
        if name != (0, 0):
            self.put_ptr(name, d[0], d[1] + 4)
        return OK

    def CMD_GET_PORT_PTR(self):
        """(&out, port): the port's descriptor in the job's own context (CMD_ACCESS 0110: the task's parameter object,
        then CMD_MESSAGE_INTERFACE 0002, as CMD_GET_PORT). DRINK asks for it. 0xfef8 for a port above 0x1e."""
        out, port = self.p(0), self.w(2) & 0xff
        if port > 0x1e:
            return 0xfef8
        ctx = self.get_job_context()
        if port >= len(self.PORT_FIELDS):
            self.put_ptr(out, 0, 0)
            return OK
        self.put_ptr(out, *self.port_desc(port, (ctx, 0)))
        return OK

    def CMD_GET_PATH_NAME(self):
        """(&out, port, context): the port's name, descriptor + 4."""
        out, port, ctx = self.p(0), self.w(2) & 0xff, self.p(3)
        sel, off = self.port_desc(port, ctx)
        self.put_ptr(out, sel, off + 4)
        return OK

    def CMD_CHECK_PORT_TYPE(self):
        """(type, port, context): 0xFF if the port's descriptor has that type."""
        kind, port, ctx = self.w(0) & 0xff, self.w(1) & 0xff, self.p(2)
        return 0xff if self.mem.rb(*self.port_desc(port, ctx)) == kind else 0

    def CMD_OPEN_STANDARD_PORT(self):
        """(&out2, &out3, &out1, translate options (6 words), &out0, context): open the job's standard ports, as
        Maestro CMD_MESSAGE_INTERFACE 0171 does: for each handle pointer that is not null, the context's port 2 or 3
        plainly (GIO_OPEN) and port 1 or 0 as a translate stream (GIO_TRANSLATE). DED asks only for port 0
        (DEINIT 1211 stores the handle at state + 0x66 and later installs its key translation on it); SIFT for
        ports 2 (its messages), 3 and 0."""
        ctx = self.p(14)
        for port, at in ((2, 0), (3, 2)):
            out = self.p(at)
            if out != (0, 0):
                desc = self.port_desc(port, ctx)
                name = self.path_text((desc[0], desc[1] + 4))
                self.put_ptr(out, self.new_port(self.mem.rb(*desc), name), 0)
        for port, at in ((1, 4), (0, 12)):
            out = self.p(at)
            if out == (0, 0):
                continue
            sel = self.new_port(self.PORT_DEVICE, ':CONSOLE')
            # Both translate streams are the one console screen: DLS reads its commands on one and writes its prompt
            # and the rest of a completed command name on the other, so they share the line being built
            first = getattr(self, 'console_stream', None)
            if first is not None and first in self.ports:
                self.ports[sel]['out'] = self.ports[first]['out']
            else:
                self.console_stream = sel
            # A translate-stream descriptor, as Maestro's GIO_TRANSLATE and MENU entries check it: type byte 7 and,
            # at +0x0b, a far pointer to the stream's control block (the menu hangs off control block +0x28, its
            # argument block pointer is at +0x20; MENU 0002, ../OS_CALLS.md "MENUL").
            self.mem.wb(sel, 0, 7)
            cb = self.alloc(0x100)
            self.put_ptr((sel, 0x0b), cb, 0)
            self.console_cb = cb
            self.put_ptr(out, sel, 0)
        return OK

    USER_NAME = 'DAISY'

    def CMD_GET_USER_NAME_PTR(self):
        """(): a far pointer, in ES:BX, to the length-prefixed user name (Maestro: job context + 0x2a)."""
        if not hasattr(self, 'user_name'):
            self.user_name = self.alloc(0x20)
            b = self.USER_NAME.encode()
            self.mem.wb(self.user_name, 0, len(b))
            self.mem.write(self.user_name, 1, b)
        return (self.user_name, 0)

    def CMD_GET_OPTION_PTR(self):
        """(&out, job context): the far pointer at job context + 0x44, the command's options (CMD_MESSAGE_INTERFACE
        0388; DANCE asks for it)."""
        out, ctx = self.p(0), self.p(2)
        self.put_ptr(out, self.mem.rw(ctx[0], ctx[1] + 0x46), self.mem.rw(ctx[0], ctx[1] + 0x44))
        return OK

    def CMD_GET_CONTEXT_PTR(self):
        """(&out, job context): the job's directory context (job context + 0x3c)."""
        out, ctx = self.p(0), self.p(2)
        self.put_ptr(out, self.mem.rw(ctx[0], ctx[1] + 0x3e), self.mem.rw(ctx[0], ctx[1] + 0x3c))
        return OK

    def CMD_BUILD_PORT_DSC(self):
        """(&descriptor, text length, text, access): build a port descriptor from a name: the type (1 a file, 8 a
        device), the access (1 read, 2 write, 3 append), 0, FF for a device, then the path structure (Maestro
        CMD_ACCESS 0779). HELP opens its files through this and looks at the access."""
        out, n, text, access = self.p(0), self.w(2), self.p(3), self.w(5) & 0xff
        name = self.mem.read(text[0], text[1], n).decode('latin-1')
        # A device name (":SCREEN") ends at the first blank, a path ("/USER DAISY DED_KEY.KEY", blanks between the
        # levels) at the first control character. TIN_DEMO passes ":SCREEN" with a length running far past it, into
        # its control file's text.
        import re
        name = re.match(r'[!-~]*' if name.startswith(':') else r'[ -~]*', name).group(0)
        sel = self.alloc(0x200)
        device = name.lstrip('/ ').startswith(':')
        self.mem.write(sel, 0, bytes([self.PORT_DEFAULT if device else self.PORT_FILE, access, 0, 0xff * device]))
        self.mem.write(sel, 4, self.path_bytes(name))
        if not name.startswith(('/', ':')) and hasattr(self, 'dir_ctx'):
            # a bare file name ('1.INFO' from INFORM) is in the current directory: give the path its open handle
            self.mem.write(sel, 5, bytes(self.mem.read(self.dir_ctx, 0x41, 4)))
        self.put_ptr(out, sel, 0)
        self.log(f'          port descriptor {name!r} access {access}')
        return OK

    def CMD_CLOSE_STANDARD_PORT(self):
        return OK

    # ==== GIOL (AH 0): ports =======================================================================================
    # A GIO handle is a far pointer to a small port block; the Python side keeps the port's state by selector.
    TO_END = 3                                  # a port descriptor's byte +1: 1 read, 2 write (TO), 3 APPEND

    def new_port(self, kind, name):
        sel = self.alloc(0x10)
        if not hasattr(self, 'ports'):
            self.ports = {}
        self.ports[sel] = {'kind': kind, 'name': name, 'out': []}
        if not name.lstrip('/').startswith(':'):
            # A port on a file: it reads the file as it is on disk; the first write truncates it (unless the port
            # was opened to append: GIO_OPEN sets p['append']), and each write
            # is saved at once (VALIDATE's report, INFORM's n.INFO, which the menu's scroller then reads back
            # through GIO_READ_DIRECT on a port of its own).
            host = self.host_path(name)
            if not self.inside_root(host):
                raise CPUError(f'port on a file outside the root: {name!r}')
            p = self.ports[sel]
            p['host'], p['written'] = host, False
            p['data'] = bytearray(open(host, 'rb').read()) if os.path.isfile(host) else bytearray()
        self.log(f'          open port {name!r} (type {kind}) -> {sel:#x}')
        return sel

    def GIO_READ(self):
        """(buffer, &actual, length, port): read from a port. A file port (GIO_READ_WRITE 0002) gives one line: the
        bytes up to and including the next CR, or length bytes if no CR comes first; at the end of the file what is
        left, or 0x101 (and 0 bytes) when nothing is. DLS reads its configuration file this way."""
        buf, act, n, port = self.p(0), self.p(2), self.w(4), self.p(5)
        if port == (0, 0):                      # GIO_READ_WRITE 0297: a null port reads as the end of a file (DLS's
            self.mem.ww(*act, 0)                # VLAVRP reads its +0x152 port, never opened, and takes 0x101 as
            return 0x101                        # "no file")
        p = getattr(self, 'ports', {}).get(port[0])
        if p is not None and self.mem.rb(*port) == 7:
            # a translate stream, the console (GIO_READ_WRITE 02b4): the line editor, as GIO_READ_TRANSLATE with no
            # preload and no table of its own. DTA reads its answers and commands this way.
            return self.GIO_READ_TRANSLATE((buf, act, n, 0, 0, (0, 0), port))
        if p is None or 'data' not in p:
            raise CPUError(f'GIO_READ from a port that is not a file: {port} {p and p["name"]!r}')
        pos = p.get('pos', 0)
        data = bytes(p['data'][pos:pos + n])
        cr = data.find(b'\r')
        if cr >= 0:
            data = data[:cr + 1]
        p['pos'] = pos + len(data)
        self.mem.write(buf[0], buf[1], data)
        self.mem.ww(*act, len(data))
        return OK if data else 0x101

    def GIO_READ_DIRECT(self):
        """(buffer, &position, &actual, length, port): read from a port at a 32-bit position, as Maestro GIO_DIRECT
        01e9 does through FILE_READ (argument order from its call there); 0x101 at the end of the data. Called by
        MUH_SCROLL_WINDOW (0dcb) to show a listing file, such as INFORM's, in the menu area."""
        buf, posp, act, n, port = self.p(0), self.p(2), self.p(4), self.w(6), self.p(7)
        p = getattr(self, 'ports', {}).get(port[0])
        if p is None or 'data' not in p:
            raise CPUError(f'GIO_READ_DIRECT from a port that is not a file: {port}')
        pos = self.mem.rw(*posp) | (self.mem.rw(posp[0], posp[1] + 2) << 16)
        data = bytes(p['data'][pos:pos + n])
        self.mem.write(buf[0], buf[1], data)
        self.mem.ww(*act, len(data))
        pos += len(data)
        self.mem.ww(*posp, pos & 0xffff)
        self.mem.ww(posp[0], posp[1] + 2, pos >> 16)
        return OK if data else 0x101

    def GIO_OPEN_DIRECT(self):
        """(&handle, port descriptor): open a file for reading and writing at positions (GIO_DIRECT 0002; only file
        descriptors, type 1, else 0xfef3). DLS keeps its trace file in /TEMP this way."""
        out, desc = self.p(0), self.p(2)
        if self.mem.rb(*desc) != self.PORT_FILE:
            return 0xfef3
        name = self.path_text((desc[0], desc[1] + 4))
        sel = self.new_port(self.PORT_FILE, name)
        self.ports[sel]['direct'] = True
        self.put_ptr(out, sel, 0)
        return OK

    def GIO_WRITE_DIRECT(self):
        """(buffer, &position, &actual, length, port): write at a 32-bit position (GIO_DIRECT 026d, FILE_WRITE),
        which moves on by the bytes written; the file is saved at once."""
        buf, posp, act, n, port = self.p(0), self.p(2), self.p(4), self.w(6), self.p(7)
        p = getattr(self, 'ports', {}).get(port[0])
        if p is None or 'data' not in p:
            raise CPUError(f'GIO_WRITE_DIRECT to a port that is not a file: {port}')
        pos = self.mem.rw(*posp) | (self.mem.rw(posp[0], posp[1] + 2) << 16)
        data = bytes(self.mem.read(buf[0], buf[1], n))
        if len(p['data']) < pos:
            p['data'] += bytes(pos - len(p['data']))
        p['data'][pos:pos + n] = data
        with open(p['host'], 'wb') as f:
            f.write(p['data'])
        self.mem.ww(*act, n)
        pos += n
        self.mem.ww(*posp, pos & 0xffff)
        self.mem.ww(posp[0], posp[1] + 2, pos >> 16)
        return OK

    def GIO_CLOSE_DIRECT(self):
        return OK

    def GIO_OPEN(self):
        """(&handle, port descriptor)."""
        out, desc = self.p(0), self.p(2)
        kind = self.mem.rb(*desc)
        name = self.path_text((desc[0], desc[1] + 4))
        if kind == self.PORT_DEFAULT and name.lstrip('/ ').startswith(':'):
            kind = self.PORT_DEVICE
        sel = self.new_port(kind, name)
        self.ports[sel]['append'] = self.mem.rb(desc[0], desc[1] + 1) == self.TO_END
        self.put_ptr(out, sel, 0)
        return OK

    def GIO_CLOSE(self):
        """(port). A window stream's message and block are freed (GIO_OPEN_CLOSE 05a7)."""
        port = self.p(0)
        if port[0] not in getattr(self, 'ports', {}) and port != (0, 0) and self.mem.rb(*port) == self.PORT_WINDOW:
            self.free(self.mem.rw(port[0], port[1] + 0x0d))
            self.free(port[0])
        return OK

    PORT_WINDOW = 3

    def write_window(self, port, buf, n):
        """Write text to a window of the screen: the 15-byte stream HELP makes itself (HELPRT, DESCR2_0002). As
        GIO_READ_WRITE 05b0 and 0477: each piece goes to the screen manager in the stream's own message (its pointer
        at +0x0b): +0x1f 0 to stay on the line, 2 to end it, +0x20 the column, +0x24 the length, +0x26 the text. The
        column is kept at the stream's +9; a line is cut at 110 characters and goes on in the next."""
        msg = self.mem.rw(port[0], port[1] + 0x0d), self.mem.rw(port[0], port[1] + 0x0b)
        col_at = port[0], port[1] + 9

        def send(off, k, end):
            m, (seg, base) = self.mem, msg
            m.wb(seg, base + 0x1f, end)
            m.ww(seg, base + 0x20, m.rw(*col_at))
            m.ww(seg, base + 0x24, k)
            self.put_ptr((seg, base + 0x26), buf[0], off)
            status = self.serve_scr_request_mbox(msg, m.rw(seg, base + 0x10))
            m.ww(seg, base + 0x18, OK if status is None else status)
            m.ww(*col_at, 0 if end else m.rw(*col_at) + k)

        data = bytes(self.mem.read(buf[0], buf[1], n))
        self.log(f'          [window] {data.decode("latin-1")!r}')
        off = buf[1]
        pieces = data.split(b'\r')
        for i, piece in enumerate(pieces):
            last = i == len(pieces) - 1
            if last and not piece:
                break
            k = len(piece)
            while self.mem.rw(*col_at) + k >= 110:
                part = 110 - self.mem.rw(*col_at)
                send(off, part, 2)
                off, k = off + part, k - part
            send(off, k, 0 if last else 2)
            off += k + 1
        return OK

    def GIO_WRITE(self):
        """(buffer, &actual, length, port): write text to a port. Console text is collected into lines (CR ends a
        line) and logged."""
        buf, act, n, port = self.p(0), self.p(2), self.w(4), self.p(5)
        data = self.mem.read(buf[0], buf[1], n)
        self.mem.ww(*act, n)
        p = getattr(self, 'ports', {}).get(port[0])
        if p is None and port != (0, 0) and self.mem.rb(*port) == self.PORT_WINDOW:
            return self.write_window(port, buf, n)
        if p is None:
            raise CPUError(f'GIO_WRITE to unknown port {port}')
        if p['name'].upper().endswith(':NULL'):         # the null device: written and gone
            return OK
        if 'data' in p:
            if not p['written']:
                p['data'], p['written'] = bytearray(), True
                if p.get('append') and os.path.isfile(p['host']):
                    with open(p['host'], 'rb') as f:
                        p['data'] += f.read()
                self.log(f'          writing {p["name"]!r} to {p["host"]}')
            p['data'] += data
            os.makedirs(os.path.dirname(p['host']), exist_ok=True)
            with open(p['host'], 'wb') as f:
                f.write(p['data'])
        console = p['kind'] == self.PORT_DEVICE
        if console and p['name'].endswith(':CI'):
            self.console_port = p               # where the line editor's echo goes (echo_port); not '/:CO', the
                                                # message port ("Block too small"), which would take the echo away
        self.collect(p, data, console)
        return OK

    def collect(self, p, data, console):
        """Text written to a port, gathered into lines; the console's are shown on the screen's console rows."""
        for ch in data.decode('latin-1'):
            if ch == '\n':
                continue
            if ch == '\r':
                line = ''.join(p['out'])
                self.log(f'          [{p["name"]}] {line}')
                if console:
                    self.console_text(line)
                del p['out'][:]                 # in place: the console's two streams share the list
            else:
                p['out'].append(ch)
        if console:
            self.console_text(None, ''.join(p['out']))

    # ---- keyboard input -------------------------------------------------------------------------------------------
    # DED reads keys only through GIO_READ_TRANSLATE (DEKBDR 004d:0977). Arguments, from w0: buffer (far), &actual
    # (far), the space left in the buffer, two words from DEKBDR's caller, a mode word (DED passes 0xFFFE), a far
    # pointer from its keyboard block (+0x16), and the translate port (editor state + 0x66; Maestro wants its type
    # byte to be 7). It returns 2 with the count in *actual; 0x101, or a count of 0, is end of input, which DED
    # reports as "Unexpected input stream eof reached". DEKBDR then walks the bytes it got (0x93 is special to it).
    #
    # Keys come from self.keys (bytes, filled by run.py from --keys or a key file). When it is empty, self.key_source
    # is called (the terminal in interactive mode); if that is None or returns None the run stops with WaitingForKeys.
    # One read hands over the queue up to and including the first terminator key, at most the buffer's space.
    # self.keys is a list of key bytes (ints) and cursor movements (tuples, see move_cursor).
    # The buttons (DED_SOFT.SRC's $CURSORn$ keys, DEDEVI's table, and DED's echo of each): 0x93 SNAP (DEKBDR calls
    # DEMENU_0dcd: the menus), 0x94 EXTRACT, 0x95 SELECT, 0x96 MARK, 0x97 PLACE (the point buttons: DED then asks
    # where the cursor is, request 0x21), 0xb3 MACRO, RETURN = EXECUTE.
    #
    # Preloaded text: w5 is the number of characters already in the buffer, w6 the cursor position in them. DEKBDR
    # (0766 → 08fb) passes a line DED has prepared, such as DEFINE's fetched text ('ENVGEN' for a block name, built
    # by DEACC1 06fc/066a), for the console's line editor to show and edit. The read returns the whole edited line.
    # Here typed keys are inserted at the cursor and BACKSPACE (0x08) deletes the character before it.
    #
    # The console's line editor echoes what is typed: printable keys (and the text a menu pick types) are added to
    # the console's pending line, BACKSPACE takes one back. DED's own output then follows on the same line
    # (">>", "(MARK)", "(EXECUTE) !!"), as the workstation shows "DED> WIRE >> (MARK)". Buttons and RETURN are not
    # echoed here; DED writes their bracketed names itself.
    # The echo goes on the line of the console port DED last wrote to (its prompt "DED> "), not on the translate
    # port the keys are read from, so that prompt, typed text and DED's replies form one line.
    def echo_port(self):
        p = getattr(self, 'console_port', None)
        return p if p is not None else getattr(self, 'ports', {}).get(self._read_port[0])

    def typed(self, text):
        """Text the line editor has echoed on the screen; shell.py shows it in its terminal too."""

    def echo(self, p):
        """Show the port's pending line on the console."""
        self.console_text(None, ''.join(p['out']))

    def echo_line(self, line, shown):
        """Show a line being typed; shown is the text of it that is already on the console. Gives the new text."""
        p = self.echo_port()
        text = ''.join(chr(b) for b in line if 0x20 <= b < 0x7f)
        if p is None or self._quiet or text == shown:
            return text
        same = 0
        while same < min(len(text), len(shown)) and text[same] == shown[same]:
            same += 1
        del p['out'][len(p['out']) - len(shown) + same:]
        p['out'].extend(text[same:])
        self.typed('\b \b' * (len(shown) - same) + text[same:])
        self.echo(p)
        return text

    def GIO_READ_TRANSLATE(self, args=None):
        """(buffer, &actual, space, preload length, cursor, mode, translation table, port). GIO_READ on a translate
        stream comes here too, with args (GIO_READ_WRITE 02b4: no preload, no table of its own).

        The read ends at a key flagged 0x81 or when the buffer is full. DED and CED collect shorter reads themselves,
        so they get the keys as they come (mode 0xfffe). DLS (which brings its own table) and DTA (mode 0, and GIO_READ)
        take what they get as the whole line, so for them the read goes on until it ends, however slowly the keys are typed."""
        whole = args is not None
        if args is None:
            args = (self.p(0), self.p(2), self.w(4), self.w(5), self.w(6), self.p(8), self.p(10))
            # the mode: bit 3 echoes what is typed (0 stands for the usual mode). TEC clears it for keys typed into
            # the text, which it draws itself; DED passes 0xfffe.
            self._quiet = self.w(7) != 0 and not self.w(7) & 8
            whole = self.w(7) == 0
        else:
            self._quiet = False
        buf, act, space, pre, cur, alt, port = args
        whole = whole or alt != (0, 0)
        self._read_port = port
        if pre and not getattr(self, '_preload_shown', False):
            text = self.mem.read(buf[0], buf[1], pre)
            self.log(f'          line editor preloaded with {text!r}')
            self._preload_shown = True
            p = self.echo_port()
            if p is not None:                   # the editor shows the text on the console
                self._preload_at = len(p['out'])
                p['out'].extend(text.decode('latin-1'))
                self.echo(p)
        if not getattr(self, 'keys', b''):
            more = self.key_source() if getattr(self, 'key_source', None) else None
            if more is None:
                raise WaitingForKeys('DED is waiting for keyboard input')
            self.keys = more
        # Each key goes through the port's translation table (DEDEVI builds it: per raw key, the code delivered, a
        # flag, a count); the read ends after a key whose flag is 0x81, a terminator: RETURN, LF, ESC, the cursor
        # buttons 0x93-0x97, the soft-key enders 0x94/0xb3, zoom 0xd9 ...
        # Until a program installs a table, the stream has Maestro's default one (default_xlat).
        xl = getattr(self, 'xlat', None) or self.default_xlat()
        # Argument 8 (GIO_TRANSLATE 06e4), when not null, is a translation table for this read only: CI_MAIN 0141
        # puts it in the stream's table slot. DLS's command line (SEPARS 0060) passes one in which RETURN ends the
        # line with 2, "parse the command"; the stream's own table (SET_XLAT) gives 6, a menu pick.
        if alt != (0, 0):
            xl = bytes(self.mem.read(alt[0], alt[1], 3 * 256))
        out = bytearray()
        right = 0                               # characters of the line to the right of the cursor
        q = self.keys
        i = 0
        ended = False
        shown = ''
        while len(out) < space:
            if i >= len(q):
                if out and (not whole or pre):      # with only cursor movements so far, keep waiting for a key
                    break
                shown = self.echo_line(out, shown)
                self.keys = []
                more = self.key_source() if getattr(self, 'key_source', None) else None
                if more is None:
                    raise WaitingForKeys('the program is waiting for keyboard input')
                q, i = more, 0
                continue
            k = q[i]
            i += 1
            raw = isinstance(k, tuple) and k[0] == 'raw'
            if isinstance(k, tuple) and k[0] == 'console':
                self.menu_console_key(k[1])     # a console key: taken by the console's menu handling
                continue
            if isinstance(k, tuple) and not raw:  # a cursor movement (the tablet/puck acting on the screen manager)
                self.move_cursor(*k)
                continue
            if raw:
                k = k[1]
            elif self.driver_key(k):
                continue
            elif k in getattr(self, 'macros', {}):   # a macro key types its string (not expanded again)
                q = [('raw', b) for b in self.macros[k]] + list(q[i:])
                i = 0
                continue
            code, flag = (xl[3 * k], xl[3 * k + 1]) if len(xl) >= 3 * k + 3 else (k, 0x81 if k == 13 else 0)
            if raw:
                code = k
            else:
                # only a key that gives a character can pick: the arrows give 0, which DED's list of pick keys,
                # 95 00 00 00, would match
                picked = self.menu_pick(code) if flag <= 0x81 and flag != 0x80 else None
                if picked is not None:          # a menu pick: its text (and the key) replace the key
                    q = [('raw', b) for b in picked] + list(q[i:])
                    i = 0
                    continue
                # The key's function (CI_UTLS 1570-1a4b). The PC's BACKSPACE (0x08) stands for the Logician's, 0x7f.
                if k == 0x08 or flag == 0x85:
                    code, flag = 0x08, 0x85
                elif flag == 0x89:              # CTRL Z: ends a command file's input; there is none here, so it
                    code = k                    # is handed over
                elif flag == 0x86 or flag == 0x87 or flag == 0x88 or flag == 0x82:
                    if not whole or pre:
                        self.log(f'          line editing key {k:#x} not emulated here')
                        continue
                elif flag >= 0x80 and flag != 0x81:
                    self.console_key(k, flag)
                    continue
                if whole and not pre and flag in (0x82, 0x85, 0x86, 0x87, 0x88):
                    right = self.edit_line(out, right, flag)
                    if right is not None:
                        continue
                    right, code = 0, 0x20       # cursor right at the end of the line types a space (17fa)
            if flag == 0x81:
                right = 0
            if right:                           # in the middle of the line a character replaces the one there
                out[-right] = code
                right -= 1
            else:
                out.append(code)
            if flag == 0x81:
                ended = True
                break
        self.keys = q[i:]
        self._preload_shown = False
        p = self.echo_port()
        if pre:
            line = bytearray(self.mem.read(buf[0], buf[1], pre))
            cur = min(cur, len(line))
            for b in out:
                if b == 0x08:
                    if cur:
                        del line[cur - 1]
                        cur -= 1
                else:
                    line.insert(cur, b)
                    cur += 1
            out = line[:space]
            if p is not None:                   # the edited line replaces the preloaded text on the console
                at = getattr(self, '_preload_at', len(p['out']))
                p['out'][at:] = [chr(b) for b in out if 0x20 <= b < 0x7f]
                self.echo(p)
        elif whole:
            self.echo_line(out[:-1] if ended else out, shown)
        elif p is not None and not self._quiet:
            # the key that ended the read is not echoed: DLS's space after a command name, which DLS answers by
            # writing the rest of the name ("VI" + "EW >> ")
            for b in (out[:-1] if ended else out):
                if 0x20 <= b < 0x7f:
                    p['out'].append(chr(b))
                    self.typed(chr(b))
                elif b == 0x08 and p['out']:
                    p['out'].pop()
                    self.typed('\b \b')
            self.echo(p)
        self.mem.write(buf[0], buf[1], bytes(out))
        self.mem.ww(*act, len(out))
        self.log(f'          keys {bytes(out)!r}')
        return OK

    # ---- the keys' functions -----------------------------------------------------------------------------------------
    # A raw key code passes three stages:
    #   1. the keyboard driver (KEYBOARD_DRIVER 0c44-0cf7) takes a few codes for itself, whatever the program: driver_key;
    #   2. macros (SET_MACRO), then the stream's translation table: 3 bytes per code, the character, the function and
    #      flags for its echo. Maestro's default table is CI_MAIN_DATA (segment 167, 0x300 bytes). Programs ask for it
    #      (GET_XLAT), change some entries and install the result;
    #   3. the console (CI_UTLS 1570-1a4b) acts on the function: below 0x80 an ordinary character, 0x80 a dead key
    #      (bell), 0x81 the character ends the read, 0x82-0x8d and 0x9a-0x9c line editing and earlier lines, 0x90-0x97
    #      cursor, 0xa0-0xa7 pan, 0xa8/0xa9/0xb0/0xb1 the menu, 0x8e zoom.
    # Directions run clockwise from north: 0 N (d7, ed), 1 NE (d8, ec), 2 E (dc, fe), 3 SE (f0, fb), 4 S (df, fc),
    # 5 SW (de, fd), 6 W (da, eb), 7 NW (d6, ee). The first code of each is the arrow, the second PAN/CTRL + arrow.
    # FAST has no code in the table; Daisy's help says it speeds the arrows up.
    def default_xlat(self):
        return bytes(self.image.maestro_bytes[167][:0x300])

    def driver_key(self, k):
        """The keys the keyboard driver takes before any program sees them. True if k is one."""
        if k == 0x92:                           # video/GRID (KEYBOARD_DRIVER 0240)
            self.unit_request(0x17)
        elif k == 0xef:                         # CTRL video/GRID (01c1)
            self.unit_request(0x07, 5)
        elif k == 0x80:                         # SHIFT OUTPUT CONTROL, the soft abort: also drops the keys typed ahead
            self.break_requested = True
        elif k == 0x90:                         # OUTPUT CONTROL holds and resumes the output (040f)
            self.log('          OUTPUT CONTROL: output is not held in the emulator')
        elif k != 0x88:                         # taken and dropped
            return False
        return True

    def unit_request(self, code, what=0):
        """Send the screen manager a request for DED's unit and window (1, 0)."""
        msg = self.__dict__.setdefault('_unit_msg', self.alloc(0x30))
        self.mem.write(msg, 0, bytes(0x30))
        self.mem.ww(msg, 0x10, code)
        self.mem.wb(msg, 0x1a, 1)
        self.mem.wb(msg, 0x1c, what)
        return self.serve_scr_request_mbox((msg, 0), code)

    def console_key(self, k, fn):
        """Do a key's console function (CI_UTLS 18be-1a2c)."""
        if 0x90 <= fn <= 0x97:
            self.cursor_key(fn - 0x90)
        elif 0xa0 <= fn <= 0xa7:
            self.pan_key(fn - 0xa0)
        elif fn in (0xa8, 0xa9, 0xb0, 0xb1):
            self.menu_console_key(fn)
        elif fn == 0x8e:
            self.unit_request(0x06)
        elif fn == 0x80:
            self.SYS_BELL()
        else:
            self.log(f'          key {k:#x}: console function {fn:#x} is not emulated')

    def edit_line(self, out, right, fn):
        """A line-editing function on the typed line out, with right characters after the cursor (CI_UTLS 1632-17fa).
        Returns the new right, or None for the cursor-right key at the end of the line."""
        if fn == 0x82:                          # CANCEL: the whole line
            del out[:]
            return 0
        if fn == 0x88:
            return right - 1 if right else None
        if fn == 0x87 and right:                # delete from the cursor to the end
            del out[-right:]
            return 0
        if fn == 0x85 and not right and out:    # delete the last character; inside the line the key only moves left
            del out[-1]
            return 0
        if fn != 0x87 and right < len(out):
            return right + 1
        self.SYS_BELL()
        return right

    CURSOR_STEP, PAN_STEP = 1, 4                # cells per key: CI_UTLS 18d2 and 193b

    def direction_request(self, code, direction, amount):
        """Request 0x22 (cursor) or 0x23 (pan) with a direction, for the window that has the cursor (SCR_MGR 03f2)."""
        m = self.mem
        msg = self.__dict__.setdefault('_dir_msg', self.alloc(0x30))
        m.write(msg, 0, bytes(0x30))
        m.ww(msg, 0x10, code)
        m.wb(msg, 0x1a, self.cursor_owner[0])
        m.wb(msg, 0x1b, self.cursor_owner[1])
        m.wb(msg, 0x1c, 3)
        m.wb(msg, 0x1d, direction)
        m.ww(msg, 0x1e, amount)
        if code == 0x23 and self.cursor_owner[0] != 1:      # only DED's own window has its pan handler
            seg, off = self.SCR_NATIVE[code]
            return self.call_far((self.mseg(seg), off), [msg, 0])
        return self.serve_scr_request_mbox((msg, 0), code)

    def cursor_key(self, direction):
        """An arrow key: request 0x22, run as Maestro's own code (SCR_DISP_UTILITIES 0448, 0e86). At the edge of the
        visible part of the window the cursor does not pan: it goes on into the window beyond that edge, such as from
        the bottom of DED's window into the menu and back, or stays where it is and the bell sounds."""
        if not getattr(self, 'cursor_owner', None):
            return
        status = self.direction_request(0x22, direction, self.CURSOR_STEP)
        cb = self.cursor_at
        self.cursor_owner = (self.mem.rb(*cb), self.mem.rb(cb[0], cb[1] + 1))
        self.log(f'          cursor key, direction {direction}: status {status:#06x}, window {self.cursor_owner}')

    def pan_key(self, direction):
        """PAN/CTRL and an arrow: request 0x23 by 4 cells. If the window cannot be panned, the cursor is in a menu
        area, and its list is scrolled (CI_UTLS 13eb, MUACT 06b7)."""
        if not getattr(self, 'cursor_owner', None):
            return
        status = self.direction_request(0x23, direction, self.PAN_STEP)
        cb = getattr(self, 'console_cb', None)
        if status != OK and cb is not None and self.mem.rw(cb, 0x2a):
            self.call_far((self.MUACT, 0x6b7), [cb, 0, *self.cursor_owner, direction, 1])
        self.log(f'          pan key, direction {direction}: status {status:#06x}')

    # ---- menu picks (Maestro's console: CI_UTLS 0b94 → 0aa9) ---------------------------------------------------------
    # For each key the console asks MUACT 098c whether it is one of the built and shown menu's pick keys (menu +0x0b,
    # +0x0a long; DED's is 0x95, SELECT). If it is, MUACT 0a3f finds the area and item under the cursor (the cursor
    # must be in the menu's sub-window on unit 0) and returns the item's text from the area's symbol table; the
    # console pushes that text onto the input, followed by the key itself only for an area whose mode byte (+0x48,
    # MUACT 0a12) is 0. DED's areas have mode 1, so a pick types just the item: command words end with a space
    # ("REDRAW "), and sub-menu names end with DED's menu key 0xb1 ("GENERAL-INFORMATION±", which DEKBDR hands
    # to DEMENU_0b33). With the cursor off the menu items nothing is inserted, and the key is not a pick: CI_UTLS
    # 0aa9 returns 0, 0b94 turns that into 0 ("not handled"), and the console delivers the key itself. So SELECT
    # with the cursor in DED's window reaches DED while a menu is shown (INFORM shows one and asks for SELECTs).
    @property
    def MUACT(self):
        return self.mseg(172)

    def menu_pick(self, key):
        """The bytes a pick key inserts, or None if the key is not a pick."""
        cb = getattr(self, 'console_cb', None)
        if cb is None or not self.mem.rw(cb, 0x2a):
            return None
        scratch = self.__dict__.setdefault('_pick_scratch', self.alloc(0x20))
        m = self.mem
        if self.call_far((self.MUACT, 0x98c), [cb, 0, key, scratch, 0]) & 0xff != 0xff:
            return None
        m.write(scratch, 0, bytes(0x20))
        # (&length, &text, &area, control block)
        self.call_far((self.MUACT, 0xa3f), [cb, 0, scratch, 0x10, scratch, 8, scratch, 0])
        n = m.rw(scratch, 0)
        text = (m.rw(scratch, 0x0a), m.rw(scratch, 8))
        if not n or text == (0, 0):
            self.log('          menu pick: the cursor is not on a menu item; the key goes through')
            return None
        out = bytes(m.read(text[0], text[1], n))
        area = (m.rw(scratch, 0x12), m.rw(scratch, 0x10))
        if self.call_far((self.MUACT, 0xa12), [area[0], area[1]]) & 0xff != 0xff:       # CI_UTLS 0b26: NOT al; RCR; JAE skips the key when 0a12 says so
            out += bytes([key])
        self.log(f'          menu pick: {out!r}')
        return out

    def menu_console_key(self, code):
        """The console's own menu keys (CI_UTLS 18f1-1a0e), run as Maestro's code while a menu is built:
        These are function codes of the console's own key records, not DED key codes (DED's 0xb1 is its menu key,
        which reaches DED). 0xb1: step on from the current area (MUACT 0446 → 03b1);
        0xa8 / 0xa9: step to the previous / next menu area (MUACT 0905: from the area under the cursor, through
        03b1, to MUSCR 0284, which sends the menu's message moving the cursor into that area's window, or back to
        unit 1 past the last area); 0xb0: show or hide the menu (MUACT 0312). Returns True if the key was taken.
        The menu has no other highlighting: the item under the cursor is marked only by the cursor cell itself,
        drawn with the cursor attribute 0x6000 (highlight colour, blink)."""
        cb = getattr(self, 'console_cb', None)
        if cb is None or not self.mem.rw(cb, 0x2a) or code not in (0xa8, 0xa9, 0xb0, 0xb1):
            return False
        if code == 0xb0:
            self.call_far((self.MUACT, 0x312), [cb, 0])
        elif code == 0xb1:
            self.call_far((self.MUACT, 0x446), [cb, 0])
        else:
            self.call_far((self.MUACT, 0x905), [cb, 0, code - 0xa8, 1])
        self.log(f'          console menu key {code:#x}')
        return True

    def set_cursor(self, unit, win, col, row):
        """Give the cursor to a window and put it at an absolute cell, as request 0x24 does."""
        m = self.mem
        cb = self.cursor_at
        if getattr(self, 'cursor_owner', None):
            old = self.window_record(*self.cursor_owner)
            self.hide_cursor(old)
            m.wb(old[0], old[1] + 0x15, m.rb(old[0], old[1] + 0x15) & ~2 & 0xff)
        m.wb(cb[0], cb[1], unit)
        m.wb(cb[0], cb[1] + 1, win)
        self.cursor_owner = (unit, win)
        r = self.window_record(unit, win)
        m.wb(r[0], r[1] + 0x15, m.rb(r[0], r[1] + 0x15) | 2)
        m.ww(r[0], r[1] + 0x0b, col)
        m.ww(r[0], r[1] + 0x0d, row)
        self.show_cursor(r)

    def unit_windows(self, unit):
        """(number, x, y, width, height) of each window record of a unit (count at unit record +0x0e)."""
        m, u = self.mem, unit * 0x2d
        out = []
        for k in range(m.rb(self.unit_table, u + 0x0e)):
            r = self.window_record(unit, k)
            out.append((k,) + tuple(m.rw(r[0], r[1] + o) for o in (0, 2, 4, 6)))
        return out

    def menu_at(self, col, row):
        """Put the cursor on unit 0 at cell (col, row), in the smallest of its windows that holds that cell."""
        hits = [w for w in self.unit_windows(0) if w[1] <= col < w[1] + w[3] and w[2] <= row < w[2] + w[4]]
        if not hits:
            self.log(f'          no menu window at ({col}, {row})')
            return
        k = min(hits, key=lambda w: w[3] * w[4])[0]
        self.set_cursor(0, k, col, row)
        self.log(f'          cursor on the menu at ({col}, {row}), unit 0 window {k}')

    def screen_text(self, row):
        """Read a row of font-0 cells back as text."""
        rec = self.fonts.get(0)
        if not rec:
            return ''
        rev = {}
        for c in range(32, 128):
            rev.setdefault(self.glyph(0, c), chr(c))
        return ''.join(rev.get(self.mem.rw(*self.cell(row, x)), ' ') for x in range(256))

    def pick_name(self, name):
        """Put the cursor on the menu item showing name (searching unit 0's rows)."""
        rows = max((w[2] + w[4] for w in self.unit_windows(0)), default=0)
        for y in range(rows):
            line = self.screen_text(y)
            for x in range(len(line)):
                if line.startswith(name, x) and (x == 0 or not line[x - 1].isalnum()) and \
                        not line[x + len(name):x + len(name) + 1].isalnum():
                    return self.menu_at(x, y)
        self.log(f'          no menu item {name!r} on the screen')

    # ---- panning (request 0x23: the screen manager's pan, which PAN/CTRL and an arrow send: pan_key) -----------------
    # DED registers DSHPAN_122c for 0x13 and 0x23. With +0x1c = 0 it steps the view in direction +0x1d by +0x1e
    # (times the view's step, context +0x18): 0 up, 1 up-right, 2 right, 3 down-right, 4 down, 5 down-left, 6 left,
    # 7 up-left (DSHPAN 016d). It then moves the cells it can keep and redraws the rest (DSHPAN 0f1a).
    PAN_DIRS = {'up': 0, 'upright': 1, 'right': 2, 'downright': 3, 'down': 4, 'downleft': 5, 'left': 6, 'upleft': 7}

    def pan(self, direction, amount):
        m = self.mem
        msg = self.__dict__.setdefault('_pan_msg', self.alloc(0x30))
        m.write(msg, 0, bytes(0x30))
        m.ww(msg, 0x10, 0x23)
        m.wb(msg, 0x1a, 1)                      # DED's unit and window (editor state + 0x58/+0x59)
        m.wb(msg, 0x1b, 0)
        m.wb(msg, 0x1c, 0)
        m.wb(msg, 0x1d, self.PAN_DIRS[direction])
        m.ww(msg, 0x1e, amount)
        status = self.serve_scr_request_mbox((msg, 0), 0x23)
        self.log(f'          pan {direction} {amount}: status {status:#06x}')

    def move_cursor(self, how, a=0, b=0):
        """Move the cursor of the window that has it, as the tablet does through the screen manager: ('at', col,
        row) relative to the window, or ('by', dcol, drow). It stays inside the window (record +4 width, +6
        height). DED learns the position only when it asks (request 0x21) after a point button."""
        m = self.mem
        if how == 'pan':
            return self.pan(a, b)
        if how == 'pick':
            return self.pick_name(a)
        if how == 'menuat':
            return self.menu_at(a, b)
        if how == 'screen':                     # live.py's full screen; (0, 0) is the Logician's own size
            self.screen_cells = (a, b) if a and b else self.LOGICIAN_CELLS
            return self.fit_screen()
        if not getattr(self, 'cursor_owner', None):
            return
        if how == 'at' and self.cursor_owner != (1, 0):
            # {at col,row} is always DED's own window (unit 1, window 0): bring the cursor back from the menu
            r = self.window_record(1, 0)
            self.set_cursor(1, 0, m.rw(r[0], r[1]), m.rw(r[0], r[1] + 2))
        r = self.window_record(*self.cursor_owner)
        x0, y0, w, h = (m.rw(r[0], r[1] + o) for o in (0, 2, 4, 6))
        col, row = m.rw(r[0], r[1] + 0x0b) - x0, m.rw(r[0], r[1] + 0x0d) - y0
        col, row = (a, b) if how == 'at' else (col + a, row + b)
        pans = []
        if how == 'at':
            col, row = max(0, min(w - 1, col)), max(0, min(h - 1, row))
        else:
            # The cursor stays on the visible part of the window (the unit's scroll position +0x21/+0x23 and visible
            # size +0x09/+0x0b, not the window's 256 x 237 cells). Pushed past an edge it stops there and the view
            # pans by the rest (request 0x23). That is a convenience for scripts and for the film (tools/video.py): on
            # the workstation the arrows do not pan (cursor_key). The pan moves the cursor with the view, so it stays
            # at the edge of the screen.
            unit = self.cursor_owner[0]
            T, u = self.unit_table, unit * 0x2d
            vc, vr = m.rw(T, u + 0x09), m.rw(T, u + 0x0b)
            c_lo = m.rw(T, u + 0x21) - x0
            r_hi = m.rw(T, u + 0x23) - y0
            c_hi, r_lo = c_lo + vc - 1, r_hi - vr + 1
            cc, rr = max(c_lo, min(c_hi, col)), max(r_lo, min(r_hi, row))
            if unit == 1:
                if col != cc:
                    pans.append(('right' if col > cc else 'left', abs(col - cc)))
                if row != rr:
                    pans.append(('up' if row > rr else 'down', abs(row - rr)))
            col, row = cc, rr
        self.hide_cursor(r)
        m.ww(r[0], r[1] + 0x0b, x0 + col)
        m.ww(r[0], r[1] + 0x0d, y0 + row)
        self.show_cursor(r)
        self.log(f'          cursor moved to ({col}, {row}) in the window')
        for d, n in pans:
            self.pan(d, n)

    def pending_output(self):
        """Console text written since the last CR (a prompt), per port."""
        return {p['name']: ''.join(p['out']) for p in getattr(self, 'ports', {}).values() if p['out']}

    # The keyboard translation table (see "the keys' functions"): DEDEVI writes the character it wants, a function such
    # as 0x81 or 0x80, and flags. A stream starts with Maestro's default table.
    def GIO_TRANSLATE_GET_XLAT(self):
        """(size, buffer)."""
        size, buf = self.w(0), self.p(1)
        if not hasattr(self, 'xlat'):
            self.xlat = bytearray(self.default_xlat())
        self.mem.write(buf[0], buf[1], bytes(self.xlat[:size]))
        return OK

    def GIO_TRANSLATE_SET_XLAT(self):
        """(size, buffer, port): install a translation table on a port."""
        size, buf = self.w(0), self.p(1)
        self.xlat = bytearray(self.mem.read(buf[0], buf[1], size))
        return OK

    def GIO_TRANSLATE_SET_MACRO(self):
        """(size, buffer, port): install key macros, a raw key typing a string. DESOFT passes a compiled soft-key
        file (.SFK, from DED_SOFT.SRC) as read: a count n, n raw key codes, n offsets (from the start), and at each
        offset a length word and the string. GIO_READ_TRANSLATE expands them."""
        size, buf = self.w(0), self.p(1)
        self.install_macros(bytes(self.mem.read(buf[0], buf[1], size)))
        return OK

    def install_macros(self, blob):
        import struct
        n = struct.unpack_from('<H', blob, 0)[0]
        keys = blob[2:2 + n]
        macros = {}
        for i, k in enumerate(keys):
            off = struct.unpack_from('<H', blob, 2 + n + 2 * i)[0]
            ln = struct.unpack_from('<H', blob, off)[0]
            macros[k] = bytes(blob[off + 2:off + 2 + ln])
        self.macros = macros
        self.log(f'          key macros installed for {len(macros)} keys')

    def install_softkeys(self, daisy_path):
        """Install a compiled soft-key file from the root (e.g. '/PROJECT DED_SOFT.SFK') as key macros, as DESOFT
        would. The archive does not show what loads DED's soft keys at boot; the live front end does this."""
        host = self.host_path(daisy_path)
        if os.path.isfile(host):
            self.install_macros(open(host, 'rb').read())
            return True
        return False

    # ---- paths ----------------------------------------------------------------------------------------------------
    # Maestro's path structure (Maestro PRO 009a, CMD_CREATE_PATH_NAME): a component count, 4 bytes (zero in
    # Maestro's own default /PROJECT PROFILE), then one 20-byte record per component: a length byte and the name,
    # padded to 19. In text a Daisy path is "/PROJECT GRAPHIC.FONT": directories then the file, separated by spaces.
    # It maps to root/PROJECT/GRAPHIC.FONT on the host, matched without regard to case.
    # A port descriptor is 4 header bytes (the port type first) followed by a path structure.
    def path_bytes(self, text):
        parts = text.replace('/', ' ').split()
        b = bytearray([len(parts), 0, 0, 0, 0])
        for p in parts:
            name = p.encode('latin-1')[:19]
            b += bytes([len(name)]) + name.ljust(19, b' ')
        return bytes(b)

    def make_path(self, text):
        sel = self.alloc(0x100)
        self.mem.write(sel, 0, self.path_bytes(text))
        return sel, 0

    def path_text(self, ptr):
        """A path structure -> '/A B NAME': count, a far pointer, then 20-byte names (length, 19 bytes). The far
        pointer, when set, is an open directory the names are relative to (see make_job_context)."""
        n = self.mem.rb(*ptr)
        parts = []
        for i in range(n):
            off = ptr[1] + 5 + 20 * i
            ln = self.mem.rb(ptr[0], off)
            parts.append(self.mem.read(ptr[0], off + 1, ln).decode('latin-1'))
        dsel = self.mem.rw(ptr[0], ptr[1] + 3)
        if dsel:
            d = getattr(self, 'files', {}).get(dsel)
            if d is None or not d.get('dir'):
                raise CPUError(f'path {parts} relative to {dsel:#x}, which is not an open directory')
            # A path built from a whole directory context (CMD_CREATE_PATH_NAME: the context's names, then the
            # file) carries the context's handle too, but its names already start with the directory's own. Only a
            # path whose leading names were skipped (DBXUTL 00f9: the file name alone) is relative to the handle.
            dparts = d['path'].replace('/', ' ').split()
            if [p.upper() for p in parts[:len(dparts)]] != [p.upper() for p in dparts]:
                parts = dparts + parts
        return '/' + ' '.join(parts)

    def open_directory(self, path, mode):
        """Open a directory as Maestro does (a directory is a file): an empty handle remembering its path."""
        sel = self.alloc(0x10)
        self.__dict__.setdefault('files', {})[sel] = {'path': path, 'host': self.host_path(path), 'data': bytearray(),
                                                      'mode': mode, 'dirty': False, 'dir': True}
        return sel, 0

    def host_path(self, daisy):
        parts = daisy.replace('/', ' ').split()
        path = self.root
        for part in parts:
            want = part.upper()
            found = None
            if os.path.isdir(path):
                for e in os.listdir(path):
                    if e.upper() == want:
                        found = e
                        break
            path = os.path.join(path, found or part)
        return path

    # ==== FILEL (AH 5): files =====================================================================================
    # FILE_INITIATE hands out a file-system context (a far pointer DED passes back on every call). A file handle is
    # a far pointer to a small block; the Python side keeps the file's bytes by the block's selector and writes them
    # back to the host on FILE_CLOSE. A status block has the 32-bit size at +0x0c (DELOAD, DEPR01).
    NOT_FOUND = 0xfed6       # DED accepts FED6, FED5 and FEDB from FILE_ERASE/FILE_RENAME as "not there"

    def FILE_INITIATE(self):
        """(&context)."""
        self.put_ptr(self.p(0), self.alloc(0x10), 0)
        return OK

    def FILE_TERMINATE(self):
        return OK

    def write_status(self, out, size):
        self.mem.write(out[0], out[1], bytes(0x10))
        self.mem.ww(out[0], out[1] + 0xc, size & 0xffff)
        self.mem.ww(out[0], out[1] + 0xe, size >> 16)

    def FILE_NAME_STATUS(self):
        """(&status, path, context): the status of a file by name."""
        out, path = self.p(0), self.path_text(self.p(2))
        host = self.host_path(path)
        if not os.path.exists(host):
            self.log(f'          no file {path!r}')
            return self.NOT_FOUND
        if os.path.isdir(host):
            # status +2 bit 0x8000 marks a directory (DEBLKU 00d1: a block's directory that exists without it is
            # "Directory name is already used"); its size (+0x0c) is its number of entries (0 = empty, 0xfe84)
            self.write_status(out, len(os.listdir(host)))
            self.mem.ww(out[0], out[1] + 2, self.mem.rw(out[0], out[1] + 2) | 0x8000)
        else:
            self.write_status(out, os.path.getsize(host))
        return OK

    PROTECTED = 0xfef6

    def changing(self, handle):
        """May the open file be written? Here always; shell.py knows read-only floppies."""
        return True

    def put_dword(self, at, v):
        self.mem.ww(*at, v & 0xffff)
        self.mem.ww(at[0], at[1] + 2, v >> 16)

    # Reads and writes that run while the program goes on: FILE_INTERFACE4. One START, then POLLs until it is done.
    # Here a START does it all, and the first POLL says so. Each context has one transfer at most (its +0x1a: 1 and 3
    # a read, 2 and 4 a write): another START gives 0xfecd, and a POLL with none of its kind waiting 0xfecc or 0xfecb,
    # leaving the caller's length and position as they were (01a4, 0386).
    def start_transfer(self, kind, *result):
        self.transfers[self.p(7)] = (kind, *result)
        return OK

    def transfer_running(self):
        if not hasattr(self, 'transfers'):
            self.transfers = {}
        return self.p(7) in self.transfers

    def end_transfer(self, context, kind):
        t = getattr(self, 'transfers', {})
        return t.pop(context)[1:] if t.get(context, ' ')[0] == kind else None

    def FILE_START_READ(self):
        """(length, buffer, position low, high, handle, context)."""
        if self.transfer_running():
            return 0xfecd
        n, buf, pos, f = self.w(0), self.p(1), self.w(3) | self.w(4) << 16, self.file(self.p(5))
        data = bytes(f['data'][pos:pos + n])
        self.mem.write(*buf, data)
        return self.start_transfer('r', pos + len(data), len(data), 0xff if len(data) < n else 0)

    def FILE_POLL_READ(self):
        """(&end of file, &length, &position, wait, context): 0 is "still reading" (01df); the end of the file is
        the flag, not a code (01ee)."""
        done = self.end_transfer(self.p(7), 'r')
        if done is None:
            return 0xfecc
        pos, n, eof = done
        self.mem.wb(*self.p(0), eof)
        self.mem.ww(*self.p(2), n)
        self.put_dword(self.p(4), pos)
        return OK

    def FILE_START_WRITE(self):
        """(length, buffer, position low, high, handle, context)."""
        if self.transfer_running():
            return 0xfecd
        n, buf, pos, h = self.w(0), self.p(1), self.w(3) | self.w(4) << 16, self.p(5)
        if not self.changing(h):
            return self.PROTECTED
        f = self.file(h)
        if len(f['data']) < pos:
            f['data'] += bytes(pos - len(f['data']))
        f['data'][pos:pos + n] = self.mem.read(*buf, n)
        f['dirty'] = True
        return self.start_transfer('w', pos + n, n)

    def FILE_POLL_WRITE(self):
        """(&length, &position, wait, context)."""
        done = self.end_transfer(self.p(5), 'w')
        if done is None:
            return 0xfecb
        pos, n = done
        self.mem.ww(*self.p(0), n)
        self.put_dword(self.p(2), pos)
        return OK

    def FILE_FIND(self):
        """(flag, &count, names or null, path, context): the files in the path's folder that match its last name. The
        arguments and the 22-byte entries are described in shell.py, whose version knows the sandbox disk. SED asks
        for its input file this way."""
        cnt, names, path = self.p(1), self.p(3), self.p(5)
        *folder, pattern = self.path_text(path).replace('/', ' ').split() or ['']
        host = self.host_path(' '.join(folder))
        if not pattern or not os.path.isdir(host) or not self.inside_root(host):
            return 0xfed6                           # no such directory
        found = sorted(n.upper() for n in os.listdir(host) if matches(pattern, n.upper()))
        if not found:
            return 0xfedb
        found = found[:max(self.mem.rw(*cnt), 1)]
        self.mem.ww(*cnt, len(found))
        if names != (0, 0):
            for i, n in enumerate(found):
                b = n.encode('latin-1', 'replace')[:19]
                self.mem.write(names[0], names[1] + 22 * i, struct.pack('<HB', i + 1, len(b)) + b.ljust(19, b' '))
        return OK

    def FILE_OPEN(self):
        """(&handle, mode, path, context)."""
        out, mode, path = self.p(0), self.w(2), self.path_text(self.p(3))
        host = self.host_path(path)
        if os.path.isdir(host) and self.inside_root(host):
            # A directory is a file to Maestro. The database layer keeps the directory it works in open as its
            # context: DBX_POP_CONTEXT reopens the previous one (e.g. '/USER DAISY', directory /USER/DAISY) after
            # GROUP has written its group file under /TEMP. Its contents are not read here: an empty handle.
            sel, _ = self.open_directory(path, mode)
            self.put_ptr(out, sel, 0)
            self.log(f'          open directory {path!r} mode {mode:#x} -> {sel:#x}')
            return OK
        if not os.path.isfile(host):
            self.log(f'          cannot open {path!r}')
            return self.NOT_FOUND
        sel = self.alloc(0x10)
        if not hasattr(self, 'files'):
            self.files = {}
        self.files[sel] = {'path': path, 'host': host, 'data': bytearray(open(host, 'rb').read()), 'mode': mode,
                           'dirty': False}
        self.put_ptr(out, sel, 0)
        self.log(f'          open {path!r} mode {mode:#x} -> {sel:#x} ({len(self.files[sel]["data"])} bytes)')
        return OK

    def file(self, handle):
        f = getattr(self, 'files', {}).get(handle[0])
        if f is None:
            raise CPUError(f'bad file handle {handle}')
        return f

    def FILE_STATUS(self):
        """(&status, handle, context)."""
        self.write_status(self.p(0), len(self.file(self.p(2))['data']))
        return OK

    def FILE_READ(self):
        """(&flag, &length, buffer, &position, handle, context): read length bytes at position into the buffer;
        the length is updated to what was read."""
        flag, lenp, buf, posp, f = self.p(0), self.p(2), self.p(4), self.p(6), self.file(self.p(8))
        n = self.mem.rw(*lenp)
        pos = self.mem.rw(*posp) | (self.mem.rw(posp[0], posp[1] + 2) << 16)
        data = f['data'][pos:pos + n]
        self.mem.write(buf[0], buf[1], data)
        self.mem.ww(*lenp, len(data))
        pos += len(data)
        self.mem.ww(*posp, pos & 0xffff)
        self.mem.ww(posp[0], posp[1] + 2, pos >> 16)
        # The flag is end-of-file met: the read came back short. Reaching the end exactly is not end-of-file: DED
        # saves a page as a 512-byte header and whole 6144-byte blocks, reads it back in exactly those pieces, and
        # reports "Encountered end-of-file while reading file" (0xfee4) if the flag is set after the last one.
        self.mem.wb(*flag, 0xff if len(data) < n else 0)
        if not data and n:
            return 0x101
        return OK

    # The volume the emulator reports: the host directory has no allocation map, so FILE_VOLUME and FILE_BIT_MAP
    # describe an empty disk whose map has BITMAP_WORDS words (16 blocks each), every block free.
    BITMAP_WORDS = 2560

    def FILE_VOLUME(self):
        """(buffer, unit, context): the volume's information record (file system request 0x17, FILE_INTERFACE2 07aa).
        DLS's UTDSPC (free space for its trace file) reads one field of the 0x4a-byte record: +0x43, the size of the
        allocation map in words; the rest is left 0."""
        buf = self.p(0)
        self.mem.write(buf[0], buf[1], bytes(0x4a))
        self.mem.ww(buf[0], buf[1] + 0x43, self.BITMAP_WORDS)
        return OK

    def FILE_BIT_MAP(self):
        """(buffer, unit, context): the volume's allocation map (request 0x18, FILE_INTERFACE2 0801), one bit per
        block, set for a free one (UTDSPC 017d counts runs of set bits from the top bit down). All free here."""
        buf = self.p(0)
        self.mem.write(buf[0], buf[1], b'\xff' * (2 * self.BITMAP_WORDS))
        return OK

    def FILE_FLUSH(self):
        """(position or flag dword, handle): write the file's buffered data out (FILE_INTERFACE2 018d). SPARC calls it
        on its output. Here a changed file is written to the host now; the dword (which Maestro stores in the file
        control block when its high byte is set) is not needed."""
        f = getattr(self, 'files', {}).get(self.p(2)[0])
        if f and f['dirty']:
            open(f['host'], 'wb').write(f['data'])
        return OK

    def FILE_CLOSE(self):
        """(handle, context)."""
        f = getattr(self, 'files', {}).pop(self.p(0)[0], None)
        if f and f['dirty']:
            open(f['host'], 'wb').write(f['data'])
        return OK

    def MTOS_GET_DATE_TIME(self):
        """(&status, buffer, 0): the date and time as text, 'DD-MMM-YYYY HH:MM'. Maestro's UTTIME (segment 271) is
        the caller: it parses the day at +0, the month name at +3 (against JAN..DEC), the year at +7, the hour at
        +0x0c and the minute at +0x0f, the layout of its template '01-JAN-1900 00:00', and fails when the status
        word has bits 0xc0 set.

        The third word is a mode. UTTIME passes 0 (the text, into a 0x14-byte buffer). Maestro's CMD_GET_TEMP_NAME
        (CMD_UTILITY 0ad4, which CED's PLOT calls) passes 1 with a buffer of three words: it takes each word's
        absolute value and writes their decimal digits into a 19-character temporary name, so mode 1 is the time
        as three binary words. Their layout is not traced (the call goes through TAB 0228 into the MTOS kernel,
        which is not in the archive); here they are the day of the year, the minute of the day and the second x
        1000 + milliseconds, which keeps the name unique. Writing the text into the three-word buffer overran it
        and wrecked CMD_GET_TEMP_NAME's return address."""
        import time
        status, buf, mode = self.p(0), self.p(2), self.w(4)
        if mode == 1:
            t = time.time()
            now = time.localtime(t)
            words = (now.tm_yday, now.tm_hour * 60 + now.tm_min, now.tm_sec * 1000 + int(t * 1000) % 1000)
            for i, v in enumerate(words):
                self.mem.ww(buf[0], buf[1] + 2 * i, v)
            self.mem.ww(*status, 0)
            self.log(f'          time as words {words}')
            return OK
        text = time.strftime('%d-%b-%Y %H:%M').upper().encode('ascii')
        self.mem.write(buf[0], buf[1], text)
        self.mem.ww(*status, 0)
        self.log(f'          date and time {text.decode()}')
        return OK

    def inside_root(self, host):
        return os.path.abspath(host).startswith(os.path.abspath(self.root))

    def FILE_ERASE(self):
        """(path, context): erase a file, or a directory with nothing in it (DELETE on a named block erases the
        block's)."""
        path = self.path_text(self.p(0))
        host = self.host_path(path)
        if not os.path.exists(host) or not self.inside_root(host):
            return self.NOT_FOUND
        if os.path.isdir(host):
            if os.listdir(host):
                return 0xfed1
            os.rmdir(host)
        else:
            os.remove(host)
        self.log(f'          erased {path!r}')
        return OK

    def FILE_FILCR(self):
        """(w0, w1, w2, path, context): create an empty file (DEINIT 1019 creates the keystroke file this way)."""
        path = self.path_text(self.p(3))
        host = self.host_path(path)
        if not self.inside_root(host):
            return 0xfee0
        os.makedirs(os.path.dirname(host), exist_ok=True)
        open(host, 'wb').close()
        self.log(f'          created {path!r}')
        return OK

    def FILE_DIRCR(self):
        """(w0, path, context): create a directory."""
        path = self.path_text(self.p(1))
        host = self.host_path(path)
        if os.path.exists(host):
            return 0xfee1
        os.makedirs(host)
        return OK

    def FILE_RENAME(self):
        """(new name, path, context): rename the file or directory at path to the new name, in the same directory.
        The new name is a length-prefixed string, not a path: DEINIT renames the keystroke file with
        0b "DED_KEY.BAK", Maestro's save renames n.DRAW to n.BAK, and DEBLKU 03d5 renames a block's directory
        with the name part of the new block's path (+5). The new name must not exist yet."""
        nm = self.p(0)
        new_name = self.mem.read(nm[0], nm[1] + 1, self.mem.rb(*nm)).decode('latin-1')
        path = self.path_text(self.p(2))
        old = self.host_path(path)
        if not os.path.exists(old) or not self.inside_root(old):
            return self.NOT_FOUND
        new = os.path.join(os.path.dirname(old), new_name)
        if os.path.exists(new):
            return 0xfee1
        os.rename(old, new)
        self.log(f'          renamed {path!r} to {new_name!r}')
        return OK

    def FILE_WRITE(self):
        """(&length, buffer, &position, handle, context): write at the position, which advances."""
        lenp, buf, posp, f = self.p(0), self.p(2), self.p(4), self.file(self.p(6))
        n = self.mem.rw(*lenp)
        pos = self.mem.rw(*posp) | (self.mem.rw(posp[0], posp[1] + 2) << 16)
        data = self.mem.read(buf[0], buf[1], n)
        d = f['data']
        if len(d) < pos:
            d += bytes(pos - len(d))
        d[pos:pos + n] = data
        f['dirty'] = True
        pos += n
        self.mem.ww(*posp, pos & 0xffff)
        self.mem.ww(posp[0], posp[1] + 2, pos >> 16)
        return OK

    def FILE_TRUNCATE(self):
        """(size low, size high, handle, context)."""
        size = self.w(0) | (self.w(1) << 16)
        f = self.file(self.p(2))
        del f['data'][size:]
        f['dirty'] = True
        return OK

    def FILE_EXPAND(self):
        """(size low, size high, handle, context): make the file at least size bytes long (DBX_OPEN_RELATIVE
        pre-allocates its scratch files, 1.SHAD at 0x1c00). The new bytes are zero."""
        size = self.w(0) | (self.w(1) << 16)
        f = self.file(self.p(2))
        if len(f['data']) < size:
            f['data'].extend(bytes(size - len(f['data'])))
            f['dirty'] = True
        return OK

    def FILE_SYNC(self):
        """(file-system context): flush the context's files (FILEL_0012 takes one far pointer, and DEKSTR passes the
        context from FILE_INITIATE after each keystroke-file write). Every dirty file is written back to the host."""
        for f in getattr(self, 'files', {}).values():
            if f['dirty']:
                open(f['host'], 'wb').write(f['data'])
                f['dirty'] = False
        return OK

    # ==== PROL (AH 6): the PROFILE ================================================================================
    # The PROFILE is a text file of "$NAME$" lines, each followed by value lines up to "$END$" (Maestro PRO 01f2).
    # Values are paths; PRO_FETCH_SP returns them as an array of far pointers to path structures.
    def PRO_INITIATE(self):
        """(name path or null, &handle, context): open the PROFILE; the default is /PROJECT PROFILE."""
        name, out = self.p(0), self.p(2)
        path = self.path_text(name) if name != (0, 0) else '/PROJECT PROFILE'
        host = self.host_path(path)
        if not os.path.isfile(host):
            self.log(f'          PROFILE {path!r} not found ({host})')
            return 0xfeff
        entries, cur = {}, None
        for line in open(host, 'rb').read().decode('latin-1').replace('\r\n', '\r').replace('\n', '\r').split('\r'):
            s = line.strip()
            if cur is None:
                if s.startswith('$') and s.endswith('$') and s != '$END$':
                    cur = s
                    entries[cur] = []
            elif s == '$END$':
                cur = None
            elif s:
                entries[cur].append(s)
        sel = self.alloc(0x4d)
        if not hasattr(self, 'profiles'):
            self.profiles = {}
        self.profiles[sel] = entries
        self.put_ptr(out, sel, 0)
        self.log(f'          PROFILE {path!r}: {len(entries)} entries')
        return OK

    def PRO_FETCH_SP(self):
        """(name length, name, &count, &array, handle): the values of $NAME$, as path structures. As Maestro PRO_CODE
        0241 does, only the first n characters of each entry's line are compared, so the first entry starting with
        the name is taken (SIFT asks for $SIFT_COMPONENT_LIB_REF$ with n = 14, "$SIFT_COMPONEN")."""
        n, name, count, out, handle = self.w(0) & 0xff, self.p(1), self.p(3), self.p(5), self.p(7)
        key = self.mem.read(name[0], name[1], n).decode('latin-1')
        entries = self.profiles.get(handle[0], {})
        values = entries.get(key)
        if values is None:
            values = next((v for k, v in entries.items() if k[:n] == key), None)
        if values is None:
            self.log(f'          PROFILE has no {key}')
            return 0xfefc
        self.mem.wb(*count, len(values))
        arr = self.alloc(0x40)
        for i, v in enumerate(values[:16]):
            psel, poff = self.make_path(v)
            self.mem.ww(arr, 4 * i, poff)
            self.mem.ww(arr, 4 * i + 2, psel)
        self.put_ptr(out, arr, 0)
        self.log(f'          PROFILE {key} = {values}')
        return OK

    def PRO_TERMINATE(self):
        return OK

    # ==== DBXL (AH 7): the drawing database ========================================================================
    # The DBX context, as Maestro DBXMAI 0002 builds it (0x2a bytes): +0x0a the file-system context, +0x10 the job's
    # directory context (DED passes it back to DBX_GET_PATH_NAME), +0x14 a 0x8c7-byte buffer (size at +0x18),
    # +0x1a/+0x1c and +0x24/+0x26 the limits 1000 and 32000.
    def DBX_INITIATE(self):
        """(&context, port number, job context)."""
        out, ctx = self.p(0), self.p(3)
        sel = self.alloc(0x2a)
        m = self.mem
        m.ww(sel, 0x0a, 0)
        m.ww(sel, 0x0c, self.alloc(0x10))
        m.ww(sel, 0x10, m.rw(ctx[0], ctx[1] + 0x3c))
        m.ww(sel, 0x12, m.rw(ctx[0], ctx[1] + 0x3e))
        d = (m.rw(ctx[0], ctx[1] + 0x3e), m.rw(ctx[0], ctx[1] + 0x3c))
        m.wb(d[0], d[1] + 2, 0)           # no current file name or extension (DBXMAI 005f)
        m.wb(d[0], d[1] + 0x16, 0)
        # DBXMAI 0096-00c4: if the port is a file port (CMD_CHECK_PORT_TYPE 1), the context is set to its file
        # (DBXUTL 01d7): its last name becomes the current file name. DANCE passes port 4, "1" in "DANCE 1".
        # Only a relative name (one level) is handled here.
        port = self.w(2) & 0xff
        if port < 8:
            desc = self.port_desc(port, ctx)
            if m.rb(*desc) == self.PORT_FILE:
                n = m.rb(desc[0], desc[1] + 4)
                if n:
                    raw = bytes(m.read(desc[0], desc[1] + 4 + 5 + 20 * (n - 1), 20))
                    name = raw[1:1 + raw[0]] if raw[0] < 20 else raw.rstrip(b'\0 ')
                    m.wb(d[0], d[1] + 2, len(name))
                    m.write(d[0], d[1] + 3, name)
                    self.log(f'          database context file {name.decode("latin-1")!r} (port {port})')
        m.ww(sel, 0x14, 0)
        m.ww(sel, 0x16, self.alloc(0x8c7))
        m.ww(sel, 0x18, 0x8c7)
        m.ww(sel, 0x1a, 1000)
        m.ww(sel, 0x1c, 32000)
        m.ww(sel, 0x24, 1000)
        m.ww(sel, 0x26, 32000)
        self.put_ptr(out, sel, 0)
        return OK

    def DBX_TERMINATE(self):
        return OK

    # ==== MENUL (AH 9): menus =======================================================================================
    # Placeholders for the start-up milestone: Maestro's menu system (MUINIT, MUACT; see ../OS_CALLS.md, MENUL) is
    # not modelled yet. The calls succeed and are logged; MENU_SHOW records whether the menu is up.
    def MENU_INITIATE(self):
        self.log('          menu: initiate')
        return OK

    def MENU_TERMINATE(self):
        return OK

    def MENU_BUILD(self):
        self.log(f'          menu: build (mode {self.w(2) & 0xff})')
        return OK

    def MENU_SET_AREA(self):
        return OK

    def MENU_SET_SCROLL_AREA(self):
        return OK

    def MENU_LOAD_MACROS(self):
        return OK

    def MENU_SHOW(self):
        self.menu_shown = bool(self.w(0) & 1)
        self.log(f'          menu: {"show" if self.menu_shown else "hide"}')
        return OK

    def MENU_SET_ITEM_FLAGS(self):
        return OK

    # ==== EXECL (AH 3) =============================================================================================
    def EXEC_BREAK_TEST(self):
        """Has the soft-abort button been pressed (SHIFT OUTPUT CONTROL)? DED treats 2 as "yes". The live front end
        sets break_requested. As Maestro EXINFC 0708: 2 if the break flag is set, else 1."""
        return 2 if getattr(self, 'break_requested', False) else 1

    def EXEC_BREAK_CLEAR(self):
        """Clear the break flag and say whether it was set (EXINFC 0727): 2 if it was, else 1. The Pascal runtime
        (SPARC) calls it between statements and stops with "PROGRAM ABORTED BY USER." on a 2."""
        was = getattr(self, 'break_requested', False)
        self.break_requested = False
        return 2 if was else 1

    def EXEC_TERMINATE_JOB(self):
        raise Exit(f'EXEC_TERMINATE_JOB({self.w(0):#x})')
