"""cpu.py: a 16-bit x86 (8086/80186/80286 user-level) interpreter for running DED.

Memory is a set of segments addressed by selector, as in the Ghidra layout: selector n is segment n of the linked
module (its fixups already resolve to segment numbers), and the OS layer hands out new selectors for memory it
allocates. Each segment is a 64 KB bytearray; an address is (selector, 16-bit offset). There are no descriptor
tables, privilege levels or paging: DED only ever uses selectors it was given.

Interrupts: INT n calls cpu.int_handler(cpu, n), which the OS layer provides (DED uses INT 0xD0 for every OS call).
"""

AX, CX, DX, BX, SP, BP, SI, DI = range(8)
ES, CS, SS, DS = range(4)

CF, PF, AF, ZF, SF, TF, IF, DF, OF = 0x001, 0x004, 0x010, 0x040, 0x080, 0x100, 0x200, 0x400, 0x800

PARITY = [0] * 256
for _i in range(256):
    PARITY[_i] = PF if bin(_i).count('1') % 2 == 0 else 0

REG_NAMES = ['ax', 'cx', 'dx', 'bx', 'sp', 'bp', 'si', 'di']
SEG_NAMES = ['es', 'cs', 'ss', 'ds']


class CPUError(Exception):
    pass


FLAT_LO = 0x4000          # segment values from here up are real-mode paragraphs in one flat memory


class Memory:
    """Segments by selector. DED's and Maestro's own segments are separate 64 KB arrays (selectors 0-0x1fb and
    0x3000 + n). Segment values FLAT_LO and above are real-mode paragraphs: segment s, offset o is linear address
    s * 16 + o in one flat array, so neighbouring allocations are contiguous and a far pointer can be moved across
    them by paragraph arithmetic, as Maestro's UTARI2 003a does and as DED does with the blocks of a drawing it
    reads into consecutive allocations (DEFI10 walks them as one area). Each such segment value is a 64 KB view
    into the flat array, so aliases between segment values behave as on an 8086."""
    def __init__(self):
        self.segs = {}
        self.flat = bytearray(0x10000 * 16 + 0x10000)

    def add(self, sel, data=b'', size=0x10000):
        b = bytearray(size)
        b[:len(data)] = data
        self.segs[sel] = b
        return b

    def seg(self, sel):
        try:
            return self.segs[sel]
        except KeyError:
            if sel >= FLAT_LO:
                v = memoryview(self.flat)[sel * 16:sel * 16 + 0x10000]
                self.segs[sel] = v
                return v
            raise CPUError(f'invalid selector {sel:#06x}')

    def rb(self, sel, off):
        return self.seg(sel)[off & 0xffff]

    def rw(self, sel, off):
        s = self.seg(sel)
        off &= 0xffff
        if off == 0xffff:
            return s[off] | (s[0] << 8)
        return s[off] | (s[off + 1] << 8)

    def wb(self, sel, off, v):
        self.seg(sel)[off & 0xffff] = v & 0xff

    def ww(self, sel, off, v):
        s = self.seg(sel)
        off &= 0xffff
        s[off] = v & 0xff
        s[(off + 1) & 0xffff] = (v >> 8) & 0xff

    def read(self, sel, off, n):
        s = self.seg(sel)
        off &= 0xffff
        return bytes(s[off:off + n])

    def write(self, sel, off, data):
        s = self.seg(sel)
        off &= 0xffff
        s[off:off + len(data)] = data


class CPU:
    def __init__(self, mem):
        self.mem = mem
        self.r = [0] * 8
        self.s = [0] * 4
        self.ip = 0
        self.flags = 0x0002
        self.int_handler = None
        self.traps = {}                # (cs, ip) -> handler(cpu), run instead of the instruction there
        self.ports = {}                # I/O port -> last value written
        self.io_out = None             # optional hooks: io_out(port, value, word), io_in(port, word) -> value
        self.io_in = None
        self.count = 0
        self.halted = False
        # per-instruction decode state
        self.seg_override = None
        self.rep = None

    # ---- registers ------------------------------------------------------------------------------------------------
    def r8(self, i):
        return (self.r[i & 3] >> 8) & 0xff if i & 4 else self.r[i] & 0xff

    def w8(self, i, v):
        if i & 4:
            self.r[i & 3] = (self.r[i & 3] & 0x00ff) | ((v & 0xff) << 8)
        else:
            self.r[i] = (self.r[i] & 0xff00) | (v & 0xff)

    def flag(self, f):
        return 1 if self.flags & f else 0

    def setf(self, f, v):
        if v:
            self.flags |= f
        else:
            self.flags &= ~f

    # ---- fetch ----------------------------------------------------------------------------------------------------
    def fetch8(self):
        v = self.mem.rb(self.s[CS], self.ip)
        self.ip = (self.ip + 1) & 0xffff
        return v

    def fetch16(self):
        v = self.mem.rw(self.s[CS], self.ip)
        self.ip = (self.ip + 2) & 0xffff
        return v

    def fetchs8(self):
        v = self.fetch8()
        return v - 0x100 if v & 0x80 else v

    # ---- stack ----------------------------------------------------------------------------------------------------
    def push(self, v):
        self.r[SP] = (self.r[SP] - 2) & 0xffff
        self.mem.ww(self.s[SS], self.r[SP], v)

    def pop(self):
        v = self.mem.rw(self.s[SS], self.r[SP])
        self.r[SP] = (self.r[SP] + 2) & 0xffff
        return v

    # ---- ModRM ----------------------------------------------------------------------------------------------------
    def modrm(self):
        """Decode a ModRM byte. Returns (mod, reg, rm, seg, off) where seg/off is the memory operand (mod != 3)."""
        b = self.fetch8()
        mod, reg, rm = b >> 6, (b >> 3) & 7, b & 7
        if mod == 3:
            return mod, reg, rm, None, None
        r = self.r
        if rm == 0:
            off, seg = r[BX] + r[SI], DS
        elif rm == 1:
            off, seg = r[BX] + r[DI], DS
        elif rm == 2:
            off, seg = r[BP] + r[SI], SS
        elif rm == 3:
            off, seg = r[BP] + r[DI], SS
        elif rm == 4:
            off, seg = r[SI], DS
        elif rm == 5:
            off, seg = r[DI], DS
        elif rm == 6:
            if mod == 0:
                off, seg = self.fetch16(), DS
            else:
                off, seg = r[BP], SS
        else:
            off, seg = r[BX], DS
        if mod == 1:
            off += self.fetchs8()
        elif mod == 2:
            off += self.fetch16()
        if self.seg_override is not None:
            seg = self.seg_override
        return mod, reg, rm, self.s[seg], off & 0xffff

    def rm_read(self, m, w):
        mod, reg, rm, seg, off = m
        if mod == 3:
            return self.r[rm] if w else self.r8(rm)
        return self.mem.rw(seg, off) if w else self.mem.rb(seg, off)

    def rm_write(self, m, w, v):
        mod, reg, rm, seg, off = m
        if mod == 3:
            if w:
                self.r[rm] = v & 0xffff
            else:
                self.w8(rm, v)
        elif w:
            self.mem.ww(seg, off, v)
        else:
            self.mem.wb(seg, off, v)

    def data_seg(self, default=DS):
        return self.s[self.seg_override if self.seg_override is not None else default]

    # ---- ALU ------------------------------------------------------------------------------------------------------
    def szp(self, v, w):
        mask = 0xffff if w else 0xff
        v &= mask
        f = self.flags & ~(ZF | SF | PF)
        if v == 0:
            f |= ZF
        if v & (0x8000 if w else 0x80):
            f |= SF
        f |= PARITY[v & 0xff]
        self.flags = f
        return v

    def alu(self, op, a, b, w):
        """op: 0 add 1 or 2 adc 3 sbb 4 and 5 sub 6 xor 7 cmp. Returns the result (cmp returns a)."""
        mask, sign = (0xffff, 0x8000) if w else (0xff, 0x80)
        if op in (0, 2):
            c = self.flag(CF) if op == 2 else 0
            r = a + b + c
            self.setf(CF, r > mask)
            self.setf(AF, (a ^ b ^ r) & 0x10)
            self.setf(OF, (~(a ^ b) & (a ^ r)) & sign)
            return self.szp(r, w)
        if op in (3, 5, 7):
            c = self.flag(CF) if op == 3 else 0
            r = a - b - c
            self.setf(CF, r < 0)
            self.setf(AF, (a ^ b ^ r) & 0x10)
            self.setf(OF, ((a ^ b) & (a ^ r)) & sign)
            r = self.szp(r, w)
            return a if op == 7 else r
        if op == 1:
            r = a | b
        elif op == 4:
            r = a & b
        else:
            r = a ^ b
        self.flags &= ~(CF | OF | AF)
        return self.szp(r, w)

    def incdec(self, v, w, dec):
        mask, sign = (0xffff, 0x8000) if w else (0xff, 0x80)
        cf = self.flags & CF
        if dec:
            r = (v - 1) & mask
            self.setf(OF, v == sign)
        else:
            r = (v + 1) & mask
            self.setf(OF, r == sign)
        self.setf(AF, (v ^ r) & 0x10)
        r = self.szp(r, w)
        self.flags = (self.flags & ~CF) | cf
        return r

    def shift(self, op, v, n, w):
        """op: 0 rol 1 ror 2 rcl 3 rcr 4 shl 5 shr 6 sal 7 sar."""
        bits = 16 if w else 8
        mask, sign = (1 << bits) - 1, 1 << (bits - 1)
        n &= 0x1f
        if n == 0:
            return v
        if op == 0:
            for _ in range(n):
                c = (v >> (bits - 1)) & 1
                v = ((v << 1) | c) & mask
            self.setf(CF, v & 1)
            self.setf(OF, ((v >> (bits - 1)) & 1) ^ (v & 1))
        elif op == 1:
            for _ in range(n):
                c = v & 1
                v = (v >> 1) | (c << (bits - 1))
            self.setf(CF, v & sign)
            self.setf(OF, ((v >> (bits - 1)) ^ (v >> (bits - 2))) & 1)
        elif op == 2:
            for _ in range(n):
                c = (v >> (bits - 1)) & 1
                v = ((v << 1) | self.flag(CF)) & mask
                self.setf(CF, c)
            self.setf(OF, ((v >> (bits - 1)) & 1) ^ self.flag(CF))
        elif op == 3:
            for _ in range(n):
                self.setf(OF, ((v >> (bits - 1)) & 1) ^ self.flag(CF))
                c = v & 1
                v = (v >> 1) | (self.flag(CF) << (bits - 1))
                self.setf(CF, c)
        elif op in (4, 6):
            r = v << n
            self.setf(CF, (r >> bits) & 1)
            v = r & mask
            self.setf(OF, ((v >> (bits - 1)) & 1) ^ self.flag(CF))
            self.szp(v, w)
        elif op == 5:
            self.setf(CF, (v >> (n - 1)) & 1)
            self.setf(OF, v & sign if n == 1 else 0)
            v = v >> n
            self.szp(v, w)
        else:
            sv = v - (1 << bits) if v & sign else v
            self.setf(CF, (sv >> (n - 1)) & 1)
            v = (sv >> n) & mask
            self.setf(OF, 0)
            self.szp(v, w)
        return v

    # ---- conditions -----------------------------------------------------------------------------------------------
    def cond(self, c):
        f = self.flags
        if c == 0:
            r = f & OF
        elif c == 1:
            r = not f & OF
        elif c == 2:
            r = f & CF
        elif c == 3:
            r = not f & CF
        elif c == 4:
            r = f & ZF
        elif c == 5:
            r = not f & ZF
        elif c == 6:
            r = f & (CF | ZF)
        elif c == 7:
            r = not f & (CF | ZF)
        elif c == 8:
            r = f & SF
        elif c == 9:
            r = not f & SF
        elif c == 10:
            r = f & PF
        elif c == 11:
            r = not f & PF
        elif c == 12:
            r = bool(f & SF) != bool(f & OF)
        elif c == 13:
            r = bool(f & SF) == bool(f & OF)
        elif c == 14:
            r = (f & ZF) or (bool(f & SF) != bool(f & OF))
        else:
            r = not (f & ZF) and (bool(f & SF) == bool(f & OF))
        return bool(r)

    # ---- string ops -----------------------------------------------------------------------------------------------
    def string_op(self, op):
        w = op & 1
        size = 2 if w else 1
        step = -size if self.flags & DF else size
        base = op & 0xfe
        src_seg = self.data_seg()
        r = self.r
        rep = self.rep
        while True:
            if rep is not None and r[CX] == 0:
                break
            if base == 0xa4:      # movs
                v = self.mem.rw(src_seg, r[SI]) if w else self.mem.rb(src_seg, r[SI])
                (self.mem.ww if w else self.mem.wb)(self.s[ES], r[DI], v)
                r[SI] = (r[SI] + step) & 0xffff
                r[DI] = (r[DI] + step) & 0xffff
            elif base == 0xa6:    # cmps
                a = self.mem.rw(src_seg, r[SI]) if w else self.mem.rb(src_seg, r[SI])
                b = self.mem.rw(self.s[ES], r[DI]) if w else self.mem.rb(self.s[ES], r[DI])
                self.alu(7, a, b, w)
                r[SI] = (r[SI] + step) & 0xffff
                r[DI] = (r[DI] + step) & 0xffff
            elif base == 0xaa:    # stos
                (self.mem.ww if w else self.mem.wb)(self.s[ES], r[DI], r[AX] if w else r[AX] & 0xff)
                r[DI] = (r[DI] + step) & 0xffff
            elif base == 0xac:    # lods
                if w:
                    r[AX] = self.mem.rw(src_seg, r[SI])
                else:
                    self.w8(0, self.mem.rb(src_seg, r[SI]))
                r[SI] = (r[SI] + step) & 0xffff
            elif base == 0xae:    # scas
                b = self.mem.rw(self.s[ES], r[DI]) if w else self.mem.rb(self.s[ES], r[DI])
                self.alu(7, r[AX] if w else r[AX] & 0xff, b, w)
                r[DI] = (r[DI] + step) & 0xffff
            if rep is None:
                break
            r[CX] = (r[CX] - 1) & 0xffff
            if base in (0xa6, 0xae):
                if rep == 0xf3 and not self.flags & ZF:
                    break
                if rep == 0xf2 and self.flags & ZF:
                    break

    # ---- execution ------------------------------------------------------------------------------------------------
    def far_call(self, sel, off):
        self.push(self.s[CS])
        self.push(self.ip)
        self.s[CS] = sel
        self.ip = off

    def step(self):
        if self.traps:
            t = self.traps.get((self.s[CS], self.ip))
            if t:
                # an entry point handled outside the interpreter (Maestro's service handlers reached by a far call
                # from Maestro's own library code): the handler does the work and returns as RETF n would
                t(self)
                return
        self.seg_override = None
        self.rep = None
        self.start_cs, self.start_ip = self.s[CS], self.ip
        while True:
            op = self.fetch8()
            if op in (0x26, 0x2e, 0x36, 0x3e):
                self.seg_override = (op >> 3) & 3
            elif op in (0xf2, 0xf3):
                self.rep = op
            elif op == 0xf0:
                pass
            else:
                break
        self.count += 1
        r = self.r
        mem = self.mem

        if op < 0x40 and (op & 7) < 6:
            # ALU group: 00-3d
            alu_op = op >> 3
            kind = op & 7
            if kind < 4:
                w = kind & 1
                m = self.modrm()
                d = kind & 2
                regv = r[m[1]] if w else self.r8(m[1])
                rmv = self.rm_read(m, w)
                if d:
                    res = self.alu(alu_op, regv, rmv, w)
                    if alu_op != 7:
                        if w:
                            r[m[1]] = res
                        else:
                            self.w8(m[1], res)
                else:
                    res = self.alu(alu_op, rmv, regv, w)
                    if alu_op != 7:
                        self.rm_write(m, w, res)
            elif kind == 4:
                res = self.alu(alu_op, r[AX] & 0xff, self.fetch8(), 0)
                if alu_op != 7:
                    self.w8(0, res)
            else:
                res = self.alu(alu_op, r[AX], self.fetch16(), 1)
                if alu_op != 7:
                    r[AX] = res
            return
        if op in (0x06, 0x0e, 0x16, 0x1e):
            self.push(self.s[op >> 3])
        elif op in (0x07, 0x17, 0x1f):
            self.s[op >> 3] = self.pop()
        elif op == 0x27 or op == 0x2f:
            al = r[AX] & 0xff
            if op == 0x27:
                if (al & 0xf) > 9 or self.flags & AF:
                    al += 6
                    self.flags |= AF
                if al > 0x9f or self.flags & CF:
                    al += 0x60
                    self.flags |= CF
            else:
                if (al & 0xf) > 9 or self.flags & AF:
                    al -= 6
                    self.flags |= AF
                if al > 0x9f or self.flags & CF:
                    al -= 0x60
                    self.flags |= CF
            self.w8(0, self.szp(al, 0))
        elif 0x40 <= op <= 0x47:
            r[op & 7] = self.incdec(r[op & 7], 1, False)
        elif 0x48 <= op <= 0x4f:
            r[op & 7] = self.incdec(r[op & 7], 1, True)
        elif 0x50 <= op <= 0x57:
            v = r[op & 7]
            self.push(v)
        elif 0x58 <= op <= 0x5f:
            r[op & 7] = self.pop()
        elif op == 0x60:
            sp = r[SP]
            for i in range(8):
                self.push(sp if i == SP else r[i])
        elif op == 0x61:
            for i in reversed(range(8)):
                v = self.pop()
                if i != SP:
                    r[i] = v
        elif op == 0x68:
            self.push(self.fetch16())
        elif op == 0x6a:
            self.push(self.fetchs8() & 0xffff)
        elif op in (0x69, 0x6b):
            m = self.modrm()
            a = self.rm_read(m, 1)
            b = self.fetch16() if op == 0x69 else self.fetchs8() & 0xffff
            sa = a - 0x10000 if a & 0x8000 else a
            sb = b - 0x10000 if b & 0x8000 else b
            p = sa * sb
            r[m[1]] = p & 0xffff
            self.setf(CF | OF, not -0x8000 <= p <= 0x7fff)
        elif 0x70 <= op <= 0x7f:
            d = self.fetchs8()
            if self.cond(op & 0xf):
                self.ip = (self.ip + d) & 0xffff
        elif 0x80 <= op <= 0x83:
            w = op & 1
            m = self.modrm()
            a = self.rm_read(m, w)
            if op == 0x81:
                b = self.fetch16()
            elif op == 0x83:
                b = self.fetchs8() & 0xffff
            else:
                b = self.fetch8()
            res = self.alu(m[1], a, b, w)
            if m[1] != 7:
                self.rm_write(m, w, res)
        elif op in (0x84, 0x85):
            w = op & 1
            m = self.modrm()
            self.alu(4, self.rm_read(m, w), r[m[1]] if w else self.r8(m[1]), w)
        elif op in (0x86, 0x87):
            w = op & 1
            m = self.modrm()
            a = self.rm_read(m, w)
            b = r[m[1]] if w else self.r8(m[1])
            self.rm_write(m, w, b)
            if w:
                r[m[1]] = a
            else:
                self.w8(m[1], a)
        elif 0x88 <= op <= 0x8b:
            w = op & 1
            m = self.modrm()
            if op & 2:
                v = self.rm_read(m, w)
                if w:
                    r[m[1]] = v
                else:
                    self.w8(m[1], v)
            else:
                self.rm_write(m, w, r[m[1]] if w else self.r8(m[1]))
        elif op == 0x8c:
            m = self.modrm()
            self.rm_write(m, 1, self.s[m[1] & 3])
        elif op == 0x8d:
            m = self.modrm()
            r[m[1]] = m[4]
        elif op == 0x8e:
            m = self.modrm()
            self.s[m[1] & 3] = self.rm_read(m, 1)
        elif op == 0x8f:
            m = self.modrm()
            self.rm_write(m, 1, self.pop())
        elif 0x90 <= op <= 0x97:
            i = op & 7
            r[AX], r[i] = r[i], r[AX]
        elif op == 0x98:
            al = r[AX] & 0xff
            r[AX] = al | (0xff00 if al & 0x80 else 0)
        elif op == 0x99:
            r[DX] = 0xffff if r[AX] & 0x8000 else 0
        elif op == 0x9a:
            off = self.fetch16()
            sel = self.fetch16()
            self.far_call(sel, off)
        elif op == 0x9b:
            pass
        elif op == 0x9c:
            self.push(self.flags | 0xf002)
        elif op == 0x9d:
            self.flags = (self.pop() & 0x0fd5) | 0x0002
        elif op == 0x9e:
            self.flags = (self.flags & 0xff00) | ((r[AX] >> 8) & 0xd5) | 2
        elif op == 0x9f:
            self.w8(4, self.flags & 0xff)
        elif 0xa0 <= op <= 0xa3:
            off = self.fetch16()
            seg = self.data_seg()
            w = op & 1
            if op < 0xa2:
                if w:
                    r[AX] = mem.rw(seg, off)
                else:
                    self.w8(0, mem.rb(seg, off))
            elif w:
                mem.ww(seg, off, r[AX])
            else:
                mem.wb(seg, off, r[AX])
        elif op in (0xa4, 0xa5, 0xa6, 0xa7, 0xaa, 0xab, 0xac, 0xad, 0xae, 0xaf):
            self.string_op(op)
        elif op == 0xa8:
            self.alu(4, r[AX] & 0xff, self.fetch8(), 0)
        elif op == 0xa9:
            self.alu(4, r[AX], self.fetch16(), 1)
        elif 0xb0 <= op <= 0xb7:
            self.w8(op & 7, self.fetch8())
        elif 0xb8 <= op <= 0xbf:
            r[op & 7] = self.fetch16()
        elif op in (0xc0, 0xc1, 0xd0, 0xd1, 0xd2, 0xd3):
            w = op & 1
            m = self.modrm()
            v = self.rm_read(m, w)
            if op in (0xc0, 0xc1):
                n = self.fetch8()
            elif op in (0xd0, 0xd1):
                n = 1
            else:
                n = r[CX] & 0xff
            self.rm_write(m, w, self.shift(m[1], v, n, w))
        elif op in (0xc2, 0xc3):
            n = self.fetch16() if op == 0xc2 else 0
            self.ip = self.pop()
            r[SP] = (r[SP] + n) & 0xffff
        elif op in (0xc4, 0xc5):
            m = self.modrm()
            r[m[1]] = mem.rw(m[3], m[4])
            self.s[ES if op == 0xc4 else DS] = mem.rw(m[3], m[4] + 2)
        elif op in (0xc6, 0xc7):
            w = op & 1
            m = self.modrm()
            self.rm_write(m, w, self.fetch16() if w else self.fetch8())
        elif op == 0xc8:
            size = self.fetch16()
            level = self.fetch8() & 0x1f
            self.push(r[BP])
            fp = r[SP]
            for i in range(1, level):
                r[BP] = (r[BP] - 2) & 0xffff
                self.push(mem.rw(self.s[SS], r[BP]))
            if level:
                self.push(fp)
            r[BP] = fp
            r[SP] = (r[SP] - size) & 0xffff
        elif op == 0xc9:
            r[SP] = r[BP]
            r[BP] = self.pop()
        elif op in (0xca, 0xcb):
            n = self.fetch16() if op == 0xca else 0
            self.ip = self.pop()
            self.s[CS] = self.pop()
            r[SP] = (r[SP] + n) & 0xffff
        elif op in (0xcc, 0xcd):
            n = 3 if op == 0xcc else self.fetch8()
            if self.int_handler is None:
                raise CPUError(f'INT {n:#x} with no handler')
            self.int_handler(self, n)
        elif op == 0xcf:
            self.ip = self.pop()
            self.s[CS] = self.pop()
            self.flags = (self.pop() & 0x0fd5) | 2
        elif op == 0xd4:
            base = self.fetch8()
            al = r[AX] & 0xff
            r[AX] = ((al // base) << 8) | (al % base)
            self.szp(r[AX] & 0xff, 0)
        elif op == 0xd5:
            base = self.fetch8()
            r[AX] = ((r[AX] & 0xff) + ((r[AX] >> 8) & 0xff) * base) & 0xff
            self.szp(r[AX], 0)
        elif op == 0xd7:
            self.w8(0, mem.rb(self.data_seg(), r[BX] + (r[AX] & 0xff)))
        elif 0xd8 <= op <= 0xdf:
            raise CPUError(f'8087 instruction {op:#04x} at {self.start_cs:#x}:{self.start_ip:#06x}')
        elif op in (0xe0, 0xe1, 0xe2):
            d = self.fetchs8()
            r[CX] = (r[CX] - 1) & 0xffff
            z = self.flags & ZF
            if r[CX] and (op == 0xe2 or (op == 0xe1 and z) or (op == 0xe0 and not z)):
                self.ip = (self.ip + d) & 0xffff
        elif op == 0xe3:
            d = self.fetchs8()
            if r[CX] == 0:
                self.ip = (self.ip + d) & 0xffff
        elif op == 0xe8:
            d = self.fetch16()
            self.push(self.ip)
            self.ip = (self.ip + d) & 0xffff
        elif op == 0xe9:
            d = self.fetch16()
            self.ip = (self.ip + d) & 0xffff
        elif op == 0xea:
            off = self.fetch16()
            sel = self.fetch16()
            self.s[CS], self.ip = sel, off
        elif op == 0xeb:
            d = self.fetchs8()
            self.ip = (self.ip + d) & 0xffff
        elif op in (0xe4, 0xe5, 0xe6, 0xe7, 0xec, 0xed, 0xee, 0xef):
            # I/O: the display registers Maestro's screen code programs (control 0x20/0x28, scroll 0x22/0x24,
            # rows 0x26, font plane select 0x21). Writes are recorded in self.ports; reads give 0.
            port = self.fetch8() if op < 0xe8 else r[DX]
            word = op & 1
            if op & 2:                                         # OUT
                v = r[AX] if word else r[AX] & 0xff
                self.ports[port] = v
                if self.io_out:
                    self.io_out(port, v, word)
            else:                                              # IN
                v = self.io_in(port, word) if self.io_in else 0
                r[AX] = v & 0xffff if word else (r[AX] & 0xff00) | (v & 0xff)
        elif op == 0xf4:
            self.halted = True
        elif op == 0xf5:
            self.flags ^= CF
        elif op in (0xf6, 0xf7):
            w = op & 1
            m = self.modrm()
            sub = m[1]
            v = self.rm_read(m, w)
            if sub in (0, 1):
                self.alu(4, v, self.fetch16() if w else self.fetch8(), w)
            elif sub == 2:
                self.rm_write(m, w, ~v)
            elif sub == 3:
                res = self.alu(5, 0, v, w)
                self.setf(CF, v != 0)
                self.rm_write(m, w, res)
            elif sub == 4:
                if w:
                    p = r[AX] * v
                    r[AX], r[DX] = p & 0xffff, p >> 16
                    self.setf(CF | OF, r[DX] != 0)
                else:
                    p = (r[AX] & 0xff) * v
                    r[AX] = p & 0xffff
                    self.setf(CF | OF, p >> 8 != 0)
            elif sub == 5:
                if w:
                    a = r[AX] - 0x10000 if r[AX] & 0x8000 else r[AX]
                    b = v - 0x10000 if v & 0x8000 else v
                    p = a * b
                    r[AX], r[DX] = p & 0xffff, (p >> 16) & 0xffff
                    self.setf(CF | OF, not -0x8000 <= p <= 0x7fff)
                else:
                    a = (r[AX] & 0xff) - 0x100 if r[AX] & 0x80 else r[AX] & 0xff
                    b = v - 0x100 if v & 0x80 else v
                    p = a * b
                    r[AX] = p & 0xffff
                    self.setf(CF | OF, not -0x80 <= p <= 0x7f)
            elif sub == 6:
                if v == 0:
                    raise CPUError(f'divide by zero at {self.start_cs:#x}:{self.start_ip:#06x}')
                if w:
                    n = (r[DX] << 16) | r[AX]
                    q, rem = divmod(n, v)
                    if q > 0xffff:
                        raise CPUError('divide overflow')
                    r[AX], r[DX] = q, rem
                else:
                    q, rem = divmod(r[AX], v)
                    if q > 0xff:
                        raise CPUError('divide overflow')
                    r[AX] = (rem << 8) | q
            else:
                if v == 0:
                    raise CPUError(f'divide by zero at {self.start_cs:#x}:{self.start_ip:#06x}')
                if w:
                    n = (r[DX] << 16) | r[AX]
                    n = n - (1 << 32) if n & 0x80000000 else n
                    d = v - 0x10000 if v & 0x8000 else v
                    q = abs(n) // abs(d) * (1 if (n < 0) == (d < 0) else -1)
                    rem = n - q * d
                    r[AX], r[DX] = q & 0xffff, rem & 0xffff
                else:
                    n = r[AX] - 0x10000 if r[AX] & 0x8000 else r[AX]
                    d = v - 0x100 if v & 0x80 else v
                    q = abs(n) // abs(d) * (1 if (n < 0) == (d < 0) else -1)
                    rem = n - q * d
                    r[AX] = ((rem & 0xff) << 8) | (q & 0xff)
        elif op == 0xf8:
            self.flags &= ~CF
        elif op == 0xf9:
            self.flags |= CF
        elif op == 0xfa:
            self.flags &= ~IF
        elif op == 0xfb:
            self.flags |= IF
        elif op == 0xfc:
            self.flags &= ~DF
        elif op == 0xfd:
            self.flags |= DF
        elif op == 0xfe:
            m = self.modrm()
            if m[1] > 1:
                raise CPUError(f'bad FE /{m[1]}')
            self.rm_write(m, 0, self.incdec(self.rm_read(m, 0), 0, m[1] == 1))
        elif op == 0xff:
            m = self.modrm()
            sub = m[1]
            if sub in (0, 1):
                self.rm_write(m, 1, self.incdec(self.rm_read(m, 1), 1, sub == 1))
            elif sub == 2:
                t = self.rm_read(m, 1)
                self.push(self.ip)
                self.ip = t
            elif sub == 3:
                off, sel = mem.rw(m[3], m[4]), mem.rw(m[3], m[4] + 2)
                self.far_call(sel, off)
            elif sub == 4:
                self.ip = self.rm_read(m, 1)
            elif sub == 5:
                self.ip, self.s[CS] = mem.rw(m[3], m[4]), mem.rw(m[3], m[4] + 2)
            elif sub == 6:
                self.push(self.rm_read(m, 1))
            else:
                raise CPUError('bad FF /7')
        else:
            raise CPUError(f'unimplemented opcode {op:#04x} at {self.start_cs:#x}:{self.start_ip:#06x}')

    def state(self):
        return (f'{self.s[CS]:04x}:{self.ip:04x} ' + ' '.join(f'{n}={v:04x}' for n, v in zip(REG_NAMES, self.r)) +
                ' ' + ' '.join(f'{n}={v:04x}' for n, v in zip(SEG_NAMES, self.s)) + f' fl={self.flags:04x}')
