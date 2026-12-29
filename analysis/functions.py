#!/usr/bin/env python3
"""Recursive-descent analysis of HC.EXE's main code segment (seg 0) and the
DiamondWare library segments.  Discovers function entries from the far-call
idioms used by the compiler (push cs / call rel16, lcall seg:off) and walks
each function body to its end.  Writes functions.txt (index) and
funcs/<addr>.asm (one file per function, disassembly)."""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from capstone import Cs, CS_ARCH_X86, CS_MODE_16, CS_GRP_JUMP, CS_GRP_CALL
from mz import MZ

mz = MZ()
img = mz.image
md = Cs(CS_ARCH_X86, CS_MODE_16)
md.detail = True

# Map every relocation site (seg:off) to the stored segment value, so we can
# resolve lcall/ljmp operands.
reloc_at = {}
for off, seg in mz.relocs:
    reloc_at[(seg, off)] = mz.u16(seg, off)

visited = set()          # linear starts of decoded instructions
func_start = set()       # linear entry points
func_end = {}            # entry -> last linear byte (exclusive)
FUNC_END_INS = ('retf', 'ret', 'jmp', 'iret', 'hlt')


def decode(lin):
    code = bytes(img[lin:lin + 16])
    for ins in md.disasm(code, lin):
        return ins
    return None


def resolve_far(ins):
    """If instruction is lcall/ljmp ptr16:16, return (seg, off) with reloc applied."""
    if ins.mnemonic not in ('lcall', 'ljmp'):
        return None
    try:
        s, o = ins.op_str.split(':')
        seg, off = int(s, 16), int(o[2:], 16) if o.startswith('0x') else int(o, 16)
    except Exception:
        return None
    return (seg, off)


def walk(entry):
    """Decode from entry following all intra-function jumps; return end."""
    stack = [entry]
    end = entry
    while stack:
        lin = stack.pop()
        while True:
            if lin in visited:
                break
            ins = decode(lin)
            if ins is None:
                break
            visited.add(lin)
            end = max(end, lin + ins.size)
            m = ins.mnemonic
            if m == 'call':                      # near call (push cs; call rel16)
                tgt = int(ins.op_str, 16)
                func_start.add(tgt)
            elif m == 'lcall':
                r = resolve_far(ins)
                if r:
                    seg, off = r
                    seg = reloc_at.get((lin + 1, seg), seg)  # segment word follows opcode
                    if seg == 0 or seg == (lin >> 4):
                        func_start.add(off if seg == 0 else (seg << 4) + off)
            if m in ('retf', 'ret', 'iret', 'hlt'):
                break
            if m[0] == 'j' or m == 'loop':
                if 'ptr' in ins.op_str or 'w' in m:
                    break
                tgt = int(ins.op_str, 16)
                if m == 'jmp':
                    lin = tgt
                    continue
                stack.append(tgt)
            lin += ins.size
    return end


seeds = [0]
func_start.update(seeds)
pending = list(seeds)
while pending:
    e = pending.pop()
    if e in func_end:
        continue
    func_end[e] = walk(e)
    for s in list(func_start):
        if s not in func_end:
            pending.append(s)

starts = sorted(func_end)
os.makedirs('funcs', exist_ok=True)
idx = []
for i, s in enumerate(starts):
    e = func_end[s]
    nxt = starts[i + 1] if i + 1 < len(starts) else len(img)
    # disassemble linearly from s to max(e, next) but stop at next start
    lines = []
    lin = s
    stop = min(max(e, s + 1), nxt) if nxt > s else e
    while lin < stop:
        ins = decode(lin)
        if ins is None:
            lines.append('%04X:  %02x            db %02Xh' % (lin, img[lin], img[lin]))
            lin += 1
            continue
        raw = bytes(img[lin:lin + ins.size]).hex()
        note = ''
        for k in range(ins.size):
            if (0, lin + k) in reloc_at:
                note += '  ; RELOC (seg += load_seg)'
        ops = ins.op_str
        if ins.mnemonic[0] == 'j' or 'call' in ins.mnemonic or ins.mnemonic == 'loop':
            ops = 'L' + ops
        lines.append('%04X:  %-20s %s %s%s' % (lin, raw, ins.mnemonic, ops, note))
        lin += ins.size
    body = '\n'.join(lines)
    open('funcs/%04X.asm' % s, 'w').write('FUNC %04X  size=%d\n%s\n' % (s, stop - s, body))
    idx.append('%04X  size=%5d' % (s, stop - s))

open('functions.txt', 'w').write('\n'.join(idx) + '\n')
print('functions:', len(starts))
print('\n'.join(idx))
