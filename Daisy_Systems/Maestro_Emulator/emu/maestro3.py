"""maestro3.py: the routines of Maestro 3.0 that the 1983 timing verifier calls.

DTV V3.4 (1983, floppies daisy_dtv_1) does not ask the system for anything with INT 0xD0. It was linked with Maestro
3.0 itself, and its file holds 112 far calls to fixed addresses inside that system, 42 routines in all, with no
fixups. (It carries the text "MAESTRO V3.0" for address 0:BFFE, where the program must have checked for it.) Maestro 3.0
is on none of the disks. So what each routine does is worked out from DTV: what it passes, what it does with the
result, and which of its own error messages follows a failure. Nearly all of them turn out to take the same arguments
in the same order as a service of Maestro 4.05, and the same method of maestro.py answers them.

image.py points each of those calls at a small stub (find_calls); install() puts a trap on each stub.
The status convention is the later one: -1 or less is an error, and the routine removes its own arguments.
"""
import json
import os
import struct
import time

from ucpu import AX, CX, DX, DI, SP, CS, SS

OK = 2
LABEL = b'MAESTRO V3.0'

# (segment, offset): (method here or in maestro.py, bytes of arguments)
ROUTINES = {
    (0x0800, 0x002a): ('get_configuration', 6),
    (0x087b, 0x0818): ('SYS_GET_PARAMETER_OBJECT_PTR', 6),
    (0x0cd8, 0x03ed): ('create_segment', 8),
    (0x0cd8, 0x0acc): ('SYS_DELETE_SEGMENT', 4),
    (0x2082, 0x0c10): ('create_path', 14),
    (0x2212, 0x000a): ('CMD_GET_PORT', 10),
    (0x2212, 0x009a): ('CMD_GET_PATH_NAME', 10),
    (0x2212, 0x034e): ('CMD_GET_CONTEXT_PTR', 8),
    (0x2212, 0x036f): ('CMD_GET_OPTION_PTR', 8),
    (0x23d7, 0x0477): ('EXEC_TERMINATE_JOB', 4),
    (0x354c, 0x03d6): ('GIO_OPEN', 8),
    (0x354c, 0x0857): ('GIO_CLOSE', 4),
    (0x35e3, 0x0448): ('open_keyboard', 20),
    (0x35e3, 0x049b): ('read_key', 24),
    (0x35e3, 0x04f1): ('GIO_CLOSE', 4),
    (0x3633, 0x01d4): ('GIO_READ', 14),
    (0x3633, 0x03d3): ('GIO_WRITE', 14),
    (0x368f, 0x0070): ('FILE_INITIATE', 4),
    (0x368f, 0x0282): ('FILE_TERMINATE', 4),
    (0x36f4, 0x00bf): ('FILE_CLOSE', 8),
    (0x36f4, 0x0167): ('FILE_READ', 24),
    (0x36f4, 0x0228): ('FILE_WRITE', 20),
    (0x36f4, 0x03cc): ('FILE_EXPAND', 12),
    (0x378e, 0x0166): ('FILE_OPEN', 14),
    (0x378e, 0x04b8): ('file_exists', 12),
    (0x381a, 0x0309): ('path_to_port', 14),
    (0x3966, 0x0012): ('add_to_pointer', 6),
    (0x3966, 0x01fb): ('text_to_number', 10),
    (0x3966, 0x0262): ('number_to_text', 10),
    (0x3966, 0x039f): ('number_in_field', 12),
    (0x39a9, 0x0767): ('show_status', 6),
    (0x3a21, 0x017f): ('get_date', 4),
    (0x3a99, 0x0246): ('path_to_text', 12),
    (0x3b6d, 0x014d): ('create_work_files', 14),
    (0x3b6d, 0x0256): ('delete_work_files', 14),
    # the PROFILE: only on a machine that is not of configuration 5 (get_configuration)
    (0x3bd5, 0x0034): ('PRO_TERMINATE', 4),
    (0x3bd5, 0x018f): ('PRO_INITIATE', 12),
    (0x3bd5, 0x03f5): ('PRO_FETCH_SP', 18),
    (0x3ceb, 0x0202): ('report_error', 16),
    (0x3ef9, 0x0000): ('multiply', 0),
    (0x3ef9, 0x0020): ('divide', 0),
    (0x44ea, 0x0203): ('get_clock', 10),
}


def find_calls(path, img, fixups):
    """The calls of a program linked with Maestro 3.0: [(segment, offset of the call's address, routine)]. An empty
    list for every other program. path is its file; img and fixups are image._image's."""
    if not path:
        return []
    with open(path, 'rb') as f:
        if LABEL not in f.read():
            return []
    fixed = {(f['rec']['seg'], f['rec']['off'] + f['at']) for f in fixups}
    calls = []
    for n, b in img.items():
        at = b.find(b'\x9a')
        while at >= 0 and at + 5 <= len(b):
            off, seg = struct.unpack_from('<HH', b, at + 1)
            if (seg, off) in ROUTINES and (n, at + 3) not in fixed:
                calls.append((n, at + 1, (seg, off)))
            at = b.find(b'\x9a', at + 1)
    return calls


def install(os_):
    """Trap the stubs of image.maestro3 for the service layer os_ (maestro.Maestro)."""
    lib = Maestro3(os_)
    for addr, routine in os_.image.maestro3.items():
        nm, n = ROUTINES[routine]
        fn = getattr(lib, nm, None) or getattr(os_, nm)
        os_.cpu.traps[addr] = lambda cpu, fn=fn, nm=nm, n=n: lib.call(cpu, fn, nm, n)
    os_.cpu.apply_traps()


class Maestro3:
    """The routines that maestro.py has no method for. Arguments as there: w(i) and p(i) count from the last pushed."""

    def __init__(self, os_):
        self.os, self.mem = os_, os_.mem
        self.w, self.p = os_.w, os_.p
        self.start = time.time()

    def call(self, cpu, fn, nm, n):
        os_ = self.os
        os_.cpu = cpu
        sp = cpu.r[SP]
        caller = self.mem.rw(cpu.s[SS], sp + 2), self.mem.rw(cpu.s[SS], sp)
        os_.calls += 1
        if nm in ('multiply', 'divide'):        # register arguments and result: run_service would overwrite AX
            fn()
        else:
            os_.run_service(fn, nm, caller)
        cpu.ip = cpu.pop()
        cpu.s[CS] = cpu.pop()
        cpu.r[SP] = (cpu.r[SP] + n) & 0xffff

    # ---- the machine and the job ------------------------------------------------------------------------------------
    def get_configuration(self):
        """(length, buffer): ten bytes about the machine. DTV reads byte 6. If it is not 5, DTV looks for a file
        through the PROFILE's $DTV_CONTROL_REF$ with "URSA MINOR" in it, and without that it stops with "TIMING
        VERIFIER CANNOT RUN ON THIS DISK CONFIGURATION". So 5 is the disk it was sold for."""
        n, buf = self.w(0), self.p(1)
        self.mem.write(buf[0], buf[1], bytes([0, 0, 0, 0, 0, 0, 5, 0, 0, 0])[:n])
        return OK

    def create_segment(self):
        """(flags, size, &pointer): SYS_CREATE_SEGMENT with a 16-bit size."""
        self.os.put_ptr(self.p(2), self.os.alloc(self.w(1) or 0x10000), 0)
        return OK

    def show_status(self):
        """(length, text): the program's name, for the system's status display."""
        n, text = self.w(0), self.p(1)
        self.os.log(f'          status: {bytes(self.mem.read(text[0], text[1], n)).decode("latin-1")!r}')
        return OK

    def get_date(self):
        """(&date): day, month, year (a word), hour, minute."""
        t, out = time.localtime(), self.p(0)
        self.mem.write(out[0], out[1], struct.pack('<BBHBB', t.tm_mday, t.tm_mon, t.tm_year, t.tm_hour, t.tm_min))
        return OK

    def get_clock(self):
        """(&word, &clock, 1): milliseconds in three words, the highest first. DTV takes the time used from it."""
        out = self.p(2)
        ms = int((time.time() - self.start) * 1000)
        self.mem.write(out[0], out[1], struct.pack('<HHH', ms >> 32 & 0xffff, ms >> 16 & 0xffff, ms & 0xffff))
        self.mem.ww(*self.p(0), 0)
        return OK

    def report_error(self):
        """(subsystem, 2, port, 0, 0, message, code): SYS_CHECK_EXCEPTION, which here also writes the message to the
        port. The record in SYSERR/ERR_34 is 0xff00 - code, as in 4.05; the caller's number is one higher."""
        sub, port, code = self.w(0), self.p(2), self.w(7)
        if code < 0x8000:
            return 0
        path = os.path.join(os.path.dirname(os.path.abspath(__file__)), f'err{sub:03d}.json')
        table = json.load(open(path, encoding='utf-8')) if os.path.isfile(path) else {}
        text = table.get(str(0xff00 - code), f'error {code:#06x} of subsystem {sub}')
        self.os.log(f'          *** error {code:#06x}: {text}')
        p = getattr(self.os, 'ports', {}).get(port[0])
        if p is not None:
            data = f'{text}\r'.encode('latin-1')
            if hasattr(self.os, 'write_port'):      # shell.py's console
                self.os.write_port(port, data)
            self.os.collect(p, data, p['kind'] == self.os.PORT_DEVICE)
        return OK

    # ---- paths and files --------------------------------------------------------------------------------------------
    def create_path(self):
        """(&path, context, length, text): the path structure for a file named in the control file, such as
        ' -  DTV.PLOT'. '-' stands for the job's own directory: Daisy's example keeps DTV.PLOT and DTV.CASE next to
        the control file that names them so. A name that starts with '/' is complete."""
        out, ctx, n, text = self.p(0), self.p(2), self.w(4) & 0xff, self.p(5)
        name = bytes(self.mem.read(text[0], text[1], n)).decode('latin-1').strip()
        if not name.startswith('/'):
            name = f'{self.os.path_text((ctx[0], ctx[1] + 0x40))} {name.lstrip("- ")}'
        self.os.put_ptr(out, *self.os.make_path(name))
        self.os.log(f'          path {name!r}')
        return OK

    def path_to_text(self):
        """(&length, buffer, path): the length word holds the buffer's size, then the text's length."""
        lenp, buf, path = self.p(0), self.p(2), self.p(4)
        text = self.os.path_text(path).encode('latin-1')[:self.mem.rw(*lenp)]
        self.mem.write(buf[0], buf[1], text)
        self.mem.ww(*lenp, len(text))
        return OK

    def path_to_port(self):
        """(&descriptor, 0, 1, 1, path): a port descriptor for a file (only for $DTV_CONTROL_REF$)."""
        sel = self.os.alloc(0x200)
        self.mem.write(sel, 0, bytes([self.os.PORT_FILE, 1, 0, 0]))
        path = self.p(5)
        self.mem.write(sel, 4, bytes(self.mem.read(path[0], path[1], 5 + 20 * self.mem.rb(*path))))
        self.os.put_ptr(self.p(0), sel, 0)
        return OK

    def file_exists(self):
        """(&word, path, context): an error if there is no such file."""
        host = self.os.host_path(self.os.path_text(self.p(2)))
        return OK if os.path.isfile(host) and self.os.inside_root(host) else self.os.NOT_FOUND

    def create_work_files(self):
        """(count, handles, table, context): open so many work files. They belong to /TEMP, but are only in
        memory: DTV deletes them before it ends."""
        out = self.p(1)
        files = self.os.__dict__.setdefault('files', {})
        for i in range(self.w(0) & 0xff):
            sel = self.os.alloc(0x10)
            path = f'/TEMP DTV{i}.WORK'
            files[sel] = {'path': path, 'host': self.os.host_path(path), 'data': bytearray(), 'mode': 2, 'dirty': False}
            self.os.put_ptr((out[0], out[1] + 4 * i), sel, 0)
        return OK

    def delete_work_files(self):
        out = self.p(1)
        for i in range(self.w(0) & 0xff):
            self.os.files.pop(self.mem.rw(out[0], out[1] + 4 * i + 2), None)
        return OK

    # ---- the keyboard, for the option WAIT --------------------------------------------------------------------------
    def open_keyboard(self):
        """(0xffff, 0, 0, 0, &handle, descriptor of port 0): the console."""
        self.os.put_ptr(self.p(6), self.os.new_port(self.os.PORT_DEVICE, ':CONSOLE'), 0)
        return OK

    def read_key(self):
        """(buffer, &actual, 1, 0, 0, 0, 0, handle): one key."""
        return self.os.GIO_READ_TRANSLATE((self.p(0), self.p(2), self.w(4), 0, 0, (0, 0), self.p(10)))

    # ---- arithmetic -------------------------------------------------------------------------------------------------
    def add_to_pointer(self):
        """(offset, pointer): the pointer moved on, in ES:BX, with the smallest offset."""
        sel, off = self.p(1)
        at = sel * 16 + off + self.w(0)
        return at >> 4, at & 15

    def text_to_number(self):
        """(&word, text, length): decimal digits to a word."""
        out, text, n = self.p(0), self.p(2), self.w(4) & 0xff
        digits = bytes(self.mem.read(text[0], text[1], n)).strip()
        if not digits.isdigit() or int(digits) > 0xffff:
            return 0xfeff
        self.mem.ww(*out, int(digits))
        return OK

    def number_to_text(self):
        """(buffer, &length byte, value): decimal digits, no blanks."""
        buf, lenp = self.p(0), self.p(2)
        text = str(self.w(4)).encode()
        self.mem.write(buf[0], buf[1], text)
        self.mem.wb(*lenp, len(text))
        return OK

    def number_in_field(self):
        """(buffer, width, fill character, base, value): the number at the right of the field."""
        buf, width, fill, base, v = self.p(0), self.w(2) & 0xff, self.w(3) & 0xff, self.w(4) & 0xff, self.w(5)
        text = b''
        while v or not text:
            v, d = divmod(v, base)
            text = b'0123456789ABCDEF'[d:d + 1] + text
        self.mem.write(buf[0], buf[1], text[-width:].rjust(width, bytes([fill])))
        return OK

    def _operands(self):
        r = self.os.cpu.r
        return r[DX] << 16 | r[AX], r[DI] << 16 | r[CX]

    def _result(self, v):
        r = self.os.cpu.r
        r[AX], r[DX] = v & 0xffff, v >> 16 & 0xffff

    def multiply(self):
        """DX:AX times DI:CX, in DX:AX."""
        a, b = self._operands()
        self._result(a * b)

    def divide(self):
        """DX:AX divided by DI:CX, in DX:AX."""
        a, b = self._operands()
        self._result(a // b if b else 0xffffffff)
