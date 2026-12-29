#!/usr/bin/env python3
"""Helpers for the MZ (16-bit DOS) executable: load the image, apply
relocations, and disassemble at seg:off addresses relative to the load segment."""
import os
import struct
import sys

from capstone import Cs, CS_ARCH_X86, CS_MODE_16

EXE = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'HvyCom95', 'HC.EXE')


class MZ:
    def __init__(self, path=EXE):
        raw = open(path, 'rb').read()
        (self.sig, self.cblp, self.cp, self.rlc, self.hdr_para, self.minalloc,
         self.maxalloc, self.ss, self.sp, self.csum, self.ip, self.cs,
         self.reloc_off, self.overlay) = struct.unpack('<2s13H', raw[:28])
        self.hdr_size = self.hdr_para * 16
        self.image = bytearray(raw[self.hdr_size:(self.cp - 1) * 512 + self.cblp])
        self.relocs = [struct.unpack('<HH', raw[30 + i * 4:34 + i * 4])
                       for i in range(self.rlc)]
        self.seg_count = (len(self.image) + 15) >> 4
        # The EXE loader starts the image at a paragraph boundary that is
        # relocatable; we model addresses as seg:off with seg relative to the
        # load segment.  Linear = seg*16 + off.

    def lin(self, seg, off):
        return (seg << 4) + off

    def read(self, seg, off, n):
        l = self.lin(seg, off)
        return bytes(self.image[l:l + n])

    def u8(self, seg, off):
        return self.image[self.lin(seg, off)]

    def u16(self, seg, off):
        l = self.lin(seg, off)
        return struct.unpack('<H', self.image[l:l + 2])[0]

    def u32(self, seg, off):
        l = self.lin(seg, off)
        return struct.unpack('<I', self.image[l:l + 4])[0]


def make_disasm():
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.detail = True
    return md


def disasm(mz, md, seg, off, count=40, stop_at_ret=False):
    """Disassemble up to `count` instructions starting at seg:off."""
    l = mz.lin(seg, off)
    code = bytes(mz.image[l:l + count * 8 + 16])
    out = []
    n = 0
    cur_off = off
    for ins in md.disasm(code, cur_off):
        out.append((seg, ins.address, ins.size, ins.mnemonic, ins.op_str))
        n += 1
        if n >= count:
            break
        if stop_at_ret and ins.mnemonic in ('ret', 'retf', 'jmp', 'iret', 'hlt'):
            break
    return out


def fmt(lines):
    res = []
    for seg, addr, size, mn, ops in lines:
        raw = ''
        res.append('%04X:%04X  %-24s %s %s' % (seg, addr, raw, mn, ops))
    return '\n'.join(res)


if __name__ == '__main__':
    seg = int(sys.argv[1], 16)
    off = int(sys.argv[2], 16)
    count = int(sys.argv[3]) if len(sys.argv) > 3 else 40
    mz = MZ()
    md = make_disasm()
    for seg_, addr, size, mn, ops in disasm(mz, md, seg, off, count):
        l = mz.lin(seg_, addr)
        print('%04X:%04X (file %05X)  %-20s %s %s' % (
            seg_, addr, l + mz.hdr_size,
            mz.image[l:l + size].hex(), mn, ops))
