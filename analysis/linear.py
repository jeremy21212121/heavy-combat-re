#!/usr/bin/env python3
"""Linear-sweep disassembly of the whole HC.EXE load module with relocation
annotation.  Output: one line per instruction, address as image-relative
seg:off (seg is relative to the load segment)."""
import os
import struct
import sys
from collections import defaultdict

from capstone import Cs, CS_ARCH_X86, CS_MODE_16

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mz import MZ, EXE

mz = MZ()
md = Cs(CS_ARCH_X86, CS_MODE_16)

# Relocation sites: offset (linear) -> target segment value
rel = defaultdict(list)
for off, seg in mz.relocs:
    rel[seg * 16 + off].append(seg)

img = mz.image
n = len(img)
out = []
pos = 0
# skip zero runs and mark them
while pos < n:
    # long runs of zeros / filler are data; summarise them
    run = 0
    while pos + run < n and img[pos + run] == 0:
        run += 1
    if run >= 32:
        out.append('%04X:%04X  ---- %d zero bytes ----' % (pos >> 4, pos & 15, run))
        pos += run
        continue
    seg, off = pos >> 4, pos & 15
    code = bytes(img[pos:pos + 16])
    ins = next(md.disasm(code, pos), None)
    if ins is None:
        out.append('%04X:%04X  %02x           db %02Xh' % (seg, off, img[pos], img[pos]))
        pos += 1
        continue
    raw = bytes(img[pos:pos + ins.size]).hex()
    # annotate relocation sites that fall inside this instruction
    note = ''
    for k in range(ins.size):
        if (pos + k) in rel:
            note += '  ; RELOC seg=%04X' % rel[pos + k][0]
    ops = ins.op_str
    if ins.mnemonic[0] == 'j' or 'call' in ins.mnemonic or ins.mnemonic == 'loop':
        ops = 'L' + ops
    out.append('%04X:%04X  %-18s %s %s%s' % (seg, off, raw, ins.mnemonic, ops, note))
    pos += ins.size

open(sys.argv[1] if len(sys.argv) > 1 else 'disasm_linear.txt', 'w').write('\n'.join(out) + '\n')
print('lines', len(out))
