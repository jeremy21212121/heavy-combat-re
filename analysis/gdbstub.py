#!/usr/bin/env python3
"""Minimal GDB remote-serial-protocol client for QEMU's gdbstub (real-mode debugging).

  gdbstub.py regs                 print registers (16-bit real-mode view)
  gdbstub.py mem <linear> <len>   dump memory at a linear address
  gdbstub.py bp <linear>          set a hardware breakpoint
  gdbstub.py rmbp <linear>        remove it
  gdbstub.py cont                 continue until the next stop
  gdbstub.py detach

The VM must have been started with  -gdb tcp:127.0.0.1:1234  (see vm.py start ...).
"""
import socket
import struct
import sys
import time

HOST, PORT = '127.0.0.1', 1234


class Stub:
    def __init__(self):
        self.s = socket.create_connection((HOST, PORT), timeout=5)
        self.s.settimeout(2)
        self.buf = b''
        # QEMU reports the initial stop (SIGINT) as soon as gdb connects
        try:
            self.wait_stop(1.0)
        except Exception:
            pass

    def pkt(self, data, timeout=3.0):
        self.s.sendall(b'$' + data.encode() + b'#' + ('%02x' % (sum(data.encode()) & 0xff)).encode())
        self.s.settimeout(timeout)
        # skip acks
        while True:
            c = self.s.recv(1)
            if c in (b'+', b'-'):
                continue
            if c == b'$':
                break
        out = b''
        while True:
            c = self.s.recv(1)
            if c == b'#':
                self.s.recv(2)
                break
            out += c
        self.s.sendall(b'+')
        return out.decode()

    def regs(self):
        r = self.pkt('g')
        b = bytes.fromhex(r)
        names64 = ['rax', 'rbx', 'rcx', 'rdx', 'rsi', 'rdi', 'rbp', 'rsp',
                   'r8', 'r9', 'r10', 'r11', 'r12', 'r13', 'r14', 'r15', 'rip']
        d = dict(zip(names64, struct.unpack_from('<17Q', b, 0)))
        eflags, cs, ss, ds, es, fs, gs = struct.unpack_from('<7I', b, 17 * 8)
        d.update(eflags=eflags, cs=cs, ss=ss, ds=ds, es=es, fs=fs, gs=gs)
        return d

    def mem(self, linear, n):
        r = self.pkt('m%x,%x' % (linear, n))
        if r.startswith('E'):
            raise RuntimeError('read error ' + r)
        return bytes.fromhex(r)

    def send_nowait(self, data):
        """Send a packet (e.g. 'c') without waiting for its reply."""
        self.s.sendall(b'$' + data.encode() + b'#' + ('%02x' % (sum(data.encode()) & 0xff)).encode())

    def wait_stop(self, timeout=30):
        """Block until the stub reports a stop (breakpoint hit)."""
        self.s.settimeout(timeout)
        out = None
        t0 = time.time()
        while time.time() - t0 < timeout:
            try:
                c = self.s.recv(1)
            except socket.timeout:
                break
            if c == b'$':
                out = b''
                while True:
                    c = self.s.recv(1)
                    if c == b'#':
                        self.s.recv(2)
                        break
                    out += c
                self.s.sendall(b'+')
                break
        return out.decode() if out else None

    def step(self, timeout=5):
        return self.pkt('s', timeout)

    def cont(self, timeout=60):
        return self.pkt('c', timeout)

    def bp(self, linear, kind=1, hw=True):
        return self.pkt('Z%d,%x,%x' % (1 if hw else 0, linear, kind))

    def rmbp(self, linear, kind=1, hw=True):
        return self.pkt('z%d,%x,%x' % (1 if hw else 0, linear, kind))


def show(st):
    r = st.regs()
    for k in ('rax', 'rbx', 'rcx', 'rdx', 'rsi', 'rdi', 'rbp', 'rsp'):
        print('%-4s=%04x' % (k, r[k] & 0xffff), end='  ')
    print('\nip=%04x cs=%04x ds=%04x es=%04x ss=%04x sp=%04x' % (r['rip'] & 0xffff, r['cs'], r['ds'], r['es'], r['ss'], r['rsp'] & 0xffff))
    print('linear ip=%x' % r['rip'])
    return r


if __name__ == '__main__':
    st = Stub()
    cmd = sys.argv[1]
    if cmd == 'regs':
        show(st)
    elif cmd == 'mem':
        a, n = int(sys.argv[2], 16), int(sys.argv[3], 16)
        d = st.mem(a, n)
        for i in range(0, n, 16):
            print('%08x: %s' % (a + i, d[i:i + 16].hex(' ')))
    elif cmd == 'bp':
        print(st.bp(int(sys.argv[2], 16)))
    elif cmd == 'rmbp':
        print(st.rmbp(int(sys.argv[2], 16)))
    elif cmd == 'cont':
        print(st.cont(float(sys.argv[2]) if len(sys.argv) > 2 else 60))
        show(st)
    elif cmd == 'detach':
        print(st.pkt('D'))
