"""processes.py: DNIX's processes, ports and pipes, as the shell uses them.

There is one processor here, and no switching between processes: PRM_NEWPROC runs the new process to its end before it returns to the
one that asked for it. So `a | b` runs all of a, keeping what it writes, and then b; and `a &` is done before the shell goes on. A
program that expects two processes to talk to each other in turn does not work.

Each process has its own table of ports, current folder, signal handlers, catalogue and so on (DNIX.fresh), and its own engine
(PCPU.nested), because its parent's is in the middle of a system call. Memory is marked with the process that asked for it and
goes back when the process ends; what the kernel's own screen manager asked for belongs to process 0 and stays.
"""
import os
import struct

from pcpu import OutOfMemory
from program import fastload
from ucpu import CPUError, CS, DS, ES, SP, SS

DONE = 2
END_OF_FILE, BAD_PORT = 0xFEF2, 0xFED5
# PRM_NEWPROC's: no such program, not a program, no memory, a bad argument. The shell runs a file that is not a program as a script
NO_PROGRAM, NOT_A_PROGRAM, NO_ROOM, BAD_ARGUMENT = 0xFEED, 0xFEE4, 0xFEEE, 0xFEF1
NO_CHILDREN, NO_PROCESS = 0xFEFD, 0xFEFA
SLICE = 5_000_000


class Exit(Exception):
    """The program ended. handed: the pointer to a segment it leaves to its parent (offset, selector)."""

    def __init__(self, code, handed=(0, 0)):
        super().__init__(f'the program ended with code {code}')
        self.code, self.handed = code, handed


class NotDone(Exception):
    pass


class Port:
    """An open file, pipe, window or the console. kind: 0 a file, 1 a directory, 4 a device, 5 a window, 6 a pipe (the status
    record's type word). window: the screen manager's port (screen.py); pipe: what was written and not yet read. refs: how many port
    numbers, of all processes, stand for it; they share its position."""

    def __init__(self, name, f, mode, kind=0, window=None, pipe=None, refs=0):
        self.name, self.f, self.mode, self.kind, self.window, self.pipe, self.refs = name, f, mode, kind, window, pipe, refs


def is_program(path):
    with open(path, 'rb') as f:
        d = f.read()
    if fastload.is_fastload(d):
        return True
    n = 3 + int.from_bytes(d[1:3], 'little')                  # an Intel object file: the first record, with its checksum
    return d[:1] in (b'\x6e', b'\x80') and 3 < n <= len(d) and not sum(d[:n]) & 0xff


class Processes:
    """The part of DNIX (dnix.py) that has to do with processes."""
    # what a process does not share with the others. self.saved holds the same of the processes that wait for it, the first one first
    OWN = ('pid', 'parent', 'name', 'ports', 'cwd', 'folder', 'signals', 'catalogue', 'errors', 'vectors', 'parameters', 'slots', 'mask',
           'error_number', 'reporting', 'ended', 'opened_here', 'priority', 'user', 'group')

    def fresh(self, pid, parent, name):
        """The state of a new process; what it inherits stays as it is."""
        self.pid, self.parent, self.name = pid, parent, name
        self.signals, self.catalogue, self.vectors = {}, {}, {}     # signal -> handler (offset, segment); name -> (type, value)
        self.errors = [[], []]                                # reported errors, newest first: this list and the one before
        self.parameters, self.slots = 0, 0
        self.priority = 0x3C                                  # assumed
        self.ended = []                                       # its children that ended: (process, code, handed-over pointer)
        self.opened_here = set()                              # the file numbers it opened
        self.mem.owner = pid

    def tables(self):
        return [self.ports, *(s['ports'] for s in self.saved)]

    # ---- ports -------------------------------------------------------------------------------------------------------
    def new_port(self, port):
        """Give a port a number: the lowest that is free (REM 1c0f)."""
        n = 0
        while n in self.ports:
            n += 1
        self.ports[n] = port
        port.refs += 1
        return n

    def close_port(self, n):
        port = self.ports.pop(n)
        port.refs -= 1
        if port.refs:
            return DONE
        if port.f:
            port.f.close()
        elif port.window:
            return self.screen.close(port.window)
        return DONE

    def GIO_DUPLICATE(self):
        """port out [0-1], port [2]: another number for the same port."""
        port = self.ports.get(self.arg(2))
        if port is None:
            return BAD_PORT
        self.put(0, self.new_port(port))
        return DONE

    def GIO_CREATE_PIPE(self):
        """port to write to out [0-1], port to read from out [2-3], size, a dword [4-5]. The size does not matter here: the pipe
        holds all that is written, for the writer ends before the reader starts."""
        pipe = bytearray()
        self.put(2, self.new_port(Port('a pipe', None, 1, 6, pipe=pipe)))
        self.put(0, self.new_port(Port('a pipe', None, 2, 6, pipe=pipe)))
        return DONE

    # ---- processes ---------------------------------------------------------------------------------------------------
    def PRM_NEWPROC(self):
        """process out [0-1], ports [2-3], parameter object [4-5], path length [6], path [7-8], kind [9].

        The ports are a count and as many of this process's port numbers: the new one's 0, 1, 2 ...; without a list it gets them all
        under the same numbers. Kind 2 shares this process's table itself. The parameter object (PRM_GET_PARAMETER_OBJECT) is copied."""
        try:
            found = self.find(self.resolve(self.text(6, 7), self.cwd))
        except ValueError:
            return NO_PROGRAM
        if not found:
            return NO_PROGRAM
        if os.path.isdir(found[0]) or not is_program(found[0]):
            return NOT_A_PROGRAM
        parameters = self.parameter_object(*self.ptr(4))
        if parameters is None:
            return BAD_ARGUMENT
        table = self.ports
        if self.arg(9) != 2:
            seg, off = self.ptr(2)
            wanted = {n: n for n in table}
            if seg or off:
                if self.mem.rw(seg, off) > 0x100:             # the shell's own login gives a list that is none (PRMNEW 01fe)
                    return BAD_ARGUMENT
                wanted = {i: self.mem.rw(seg, off + 2 + 2 * i) for i in range(self.mem.rw(seg, off))}
            table = {n: table[p] for n, p in wanted.items() if p in table}
            for p in table.values():
                p.refs += 1
        self.pids += 1
        pid = self.pids
        self.put(0, pid)
        if self.trace:
            self.trace(f'process {pid}: {self.said.strip()} {self.strings(parameters)}')
        return self.run_child(pid, found[0], table, parameters)

    def parameter_object(self, seg, off):
        """The bytes of a parameter object: three counts, of arguments, variables and arguments as they were typed, and the
        strings."""
        if not seg and not off:
            return struct.pack('<3H', 0, 0, 0)
        if self.mem.room(seg, off) < 6:
            return None
        n = sum(struct.unpack('<3H', self.mem.read(seg, off, 6)))
        b = self.mem.read(seg, off, self.mem.room(seg, off))
        end = 6
        for _ in range(n):
            end = b.find(b'\0', end) + 1
            if not end:
                return None
        return b[:end]

    @staticmethod
    def strings(parameters):
        n = struct.unpack_from('<H', parameters)[0]
        return [s.decode('latin-1') for s in parameters[6:].split(b'\0')[:n]]

    def run_child(self, pid, path, ports, parameters):
        """Run a program as a process of its own, to its end."""
        was = {k: getattr(self, k) for k in self.OWN}
        self.saved.append(was)
        parent, cpu = self.cpu, self.cpu.nested()
        code, handed, refused = 0, (0, 0), None
        self.ports = ports
        self.fresh(pid, was['pid'], os.path.basename(path))
        self.cpu = cpu
        for r in range(8):
            cpu.r[r] = 0
        try:
            self.start_program(path, parameters)
            while True:
                cpu.run(SLICE)
                if cpu.root.count > self.limit:
                    raise NotDone(f'stopped after {self.limit} instructions')
        except Exit as e:
            code, handed = e.code, e.handed
        except OutOfMemory:
            refused = NO_ROOM
        except (NotDone, CPUError) as e:                      # this emulator cannot go on with it; the parent can
            code = 0xFFFF
            self.problem(f'{self.name}: {e}' + (f' in {self.where(cpu.s[CS], cpu.ip)}' if isinstance(e, CPUError) else ''))
        self.end_process(was['pid'], handed[1], ports is not was['ports'])
        self.saved.pop()
        for k, v in was.items():
            setattr(self, k, v)
        self.mem.owner, self.cpu = self.pid, parent
        if refused:
            return refused
        if self.trace:
            self.trace(f'process {pid} ended with code {code}')
        self.ended.append((pid, code, handed))
        return DONE

    def end_process(self, parent, handed, own_ports):
        """Close and free what the process leaves behind, but not the segment it hands to its parent."""
        if own_ports:
            for n in list(self.ports):
                self.close_port(n)
        for n in self.opened_here:
            f = self.opened.pop(n, None)
            if f and f.f:
                f.f.close()
        for sel in [s for s, owner in self.mem.owners.items() if owner == self.pid]:
            if sel == handed:
                self.mem.owners[sel] = parent
                continue
            self.mem.release(sel)
            self.sizes.pop(sel, None)
            self.programs.pop(sel, None)
            self.objects.discard(sel)

    def problem(self, text):
        """Say that the emulator, not DNIX, stopped a program: on its own message port, and to whoever runs the emulator."""
        self.problems.append(text)
        text = f'\r[emulator: {text}]\r'.encode('latin-1', 'replace')
        port = self.ports.get(2)
        if port and port.window:
            self.screen.write_bytes(port.window, text)
        elif not (port and port.f):
            self.out(text)

    def PRM_WAIT_CHILD(self):
        """pointer handed over out [0-1], code out [2-3], process out [4-5], 1 to wait or 0 not to [6]: a child that has ended, the first
        one first."""
        if not self.ended:
            return NO_CHILDREN
        pid, code, handed = self.ended.pop(0)
        for i, words in ((0, handed), (2, (code,)), (4, (pid,))):
            if self.arg(i) or self.arg(i + 1):
                self.put(i, *words)
        self.said = f'  process {pid}, code {code}'
        return DONE

    def PRM_TERMINATE(self):
        """pointer to a segment for the parent, or 0 [0-1], code [2]."""
        raise Exit(self.arg(2), (self.arg(0), self.arg(1)))

    def PRM_MY_ID(self):
        """The number of this process, as AX."""
        return self.pid

    def PRM_CHANGE_PRIORITY(self):
        """priority, 14h to 78h [0] (PRMDTCH 00ea). Kept, but programs here take turns whatever it is."""
        if not 0x14 <= self.arg(0) <= 0x78:
            return 0xfef6
        self.priority = self.arg(0)
        return DONE

    def PRM_GET_PRIORITY(self):
        """out [0-1]."""
        self.mem.ww(*self.ptr(0), self.priority)
        return DONE

    def PRM_DETACH(self):
        """process [0]: the parent will not wait for it."""
        n = self.arg(0)
        if n not in [e[0] for e in self.ended]:
            return NO_PROCESS
        self.ended = [e for e in self.ended if e[0] != n]
        return DONE

    def set_word(self, name):
        was = getattr(self, name)
        setattr(self, name, self.arg(0))
        return was

    def PRM_SET_CREATION_MASK(self):
        """mask [0]; AX is the one before. Permissions are not kept here, so it has no effect."""
        return self.set_word('mask')

    def PRM_SET_PROCESS_ERROR_NO(self):
        """number [0]; AX is the one before."""
        return self.set_word('error_number')

    def PRM_SET_ERROR_REPORTING(self):
        """a word [0], only kept."""
        self.set_word('reporting')
        return DONE

    def PRM_GET_PROCESS_TIME(self):
        """out [0-1], 8 words: the time used. Not measured here: all 0."""
        self.put(0, *[0] * 8)
        return DONE

    def PRM_SEND_SIGNAL(self):
        """signal [0], process [1]. Only the processes that wait for this one exist besides it."""
        signal, pid = self.arg(0), self.arg(1)
        if pid not in (self.pid, *(s['pid'] for s in self.saved)):
            return NO_PROCESS
        raise NotDone(f'PRM_SEND_SIGNAL {signal} to process {pid} ({self.name} is {self.pid})')

    def PRM_GET_PROC_INFO(self):
        """pointer out [0-1], process [2]: a new segment of 2Ah bytes about a process."""
        known = {s['pid']: s for s in [*self.saved, {k: getattr(self, k) for k in self.OWN}]}
        p = known.get(self.arg(2))
        if p is None:
            return NO_PROCESS
        b = bytearray(0x2a)
        struct.pack_into('<4H', b, 0, p['pid'], p['parent'], 1, p['pid'])
        b[0x12:0x26] = p['name'].encode('latin-1')[:0x14].ljust(0x14, b'\0')
        struct.pack_into('<HH', b, 0x26, p['mask'], p['error_number'])
        sel = self.mem.alloc(len(b))
        self.sizes[sel] = len(b)
        self.mem.add(sel, bytes(b))
        self.put(0, 0, sel)
        return DONE

    # ---- starting a program --------------------------------------------------------------------------------------------
    def start_program(self, path, parameters):
        """Load a process's program, give it its parameter object and set the processor to its start (PRMLDR 02e0)."""
        _, prog = self.load(path)
        st, cpu = prog.start, self.cpu
        if not st['cs']:
            raise NotDone(f'{os.path.basename(path)} has no start address: it is a library, or the file is damaged')
        if not st['sp']:                                      # it leaves the stack to DNIX, as most of the commands do
            st['ss'], st['sp'] = self.mem.alloc(0x800), 0x800
            prog.stack_size = 0x800
        self.parameters = self.mem.alloc(len(parameters))
        self.sizes[self.parameters] = len(parameters)
        self.mem.add(self.parameters, parameters)
        self.mem.add(st['ss'], b'\x55' * 0x80)                # one byte for each shared library: 55 not loaded, AA loaded
        cpu.s[CS], cpu.ip, cpu.s[SS], cpu.r[SP] = st['cs'], st['ip'], st['ss'], st['sp']
        cpu.s[DS] = st['ds']
        cpu.s[ES] = st['es'] or st['ds']
        return prog
