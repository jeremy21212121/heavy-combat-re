#!/usr/bin/env python3
"""Scan funcs/*.asm: track DS/ES segment values linearly per function, build a
variable table (seg:off -> accesses, functions) and a call graph."""
import glob
import os
import re
import sys
from collections import defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mz import MZ

mz = MZ()
# reloc'ed segment immediates: values are image-relative segments
LINE = re.compile(r'^([0-9A-F]{4}):  ([0-9a-f]+)\s+(\S+)\s*(.*)$')

var_access = defaultdict(lambda: {'w': set(), 'r': set(), 'f': set(), 'size': set()})
calls = defaultdict(set)       # caller -> callees
callers = defaultdict(set)     # callee -> callers
func_info = {}


def seg_of_ds(tracked):
    return tracked.get('ds')


for path in sorted(glob.glob('funcs/*.asm')):
    fstart = int(os.path.basename(path)[:-4], 16)
    lines = open(path).read().split('\n')[1:]
    regs = {}
    ds = None
    es = None
    segs_used = set()
    for ln in lines:
        m = LINE.match(ln)
        if not m:
            continue
        addr, raw, mn, ops = m.groups()
        ops = ops.split(';')[0].strip()
        # segment tracking
        if mn == 'mov':
            o = ops.split(',', 1)
            if len(o) == 2:
                dst, src = [x.strip() for x in o]
                src_n = int(src, 16) if re.fullmatch(r'0x[0-9a-f]+', src) else None
                if dst == 'ax':
                    regs['ax'] = src_n
                elif dst == 'ds':
                    ds = regs.get('ax') if src == 'ax' else None
                elif dst == 'es':
                    es = regs.get('ax') if src == 'ax' else None
        elif mn == 'pop':
            if ops.startswith('ds'):
                ds = None
            elif ops.startswith('es'):
                es = None
        elif mn == 'push':
            pass
        if mn == 'call':
            t = int(ops.lstrip('L'), 16)
            calls[fstart].add(t)
            callers[t].add(fstart)
            continue
        if mn == 'lcall':
            calls[fstart].add('far:' + ops.replace('L', ''))
            continue
        # memory operands
        for mm in re.finditer(r'(byte|word|dword) ptr (es:)?\[([^\]]+)\]', ops):
            size, esov, expr = mm.groups()
            if esov:
                seg = es
            else:
                seg = ds
            if seg is None:
                seg = '?' if not esov else 'es?'
            # resolve simple forms: 0xNNNN or reg+0xNNNN / reg-0xNNNN (regs other than bx/bp unknown -> skip)
            expr = expr.strip()
            if re.fullmatch(r'0x[0-9a-f]+', expr):
                off = int(expr, 16)
            else:
                em = re.fullmatch(r'(ax|bx|cx|dx|si|di|bp)( ([+-]) 0x[0-9a-f]+)?', expr)
                if em and em.group(1) in regs and regs[em.group(1)] is not None:
                    base = regs[em.group(1)]
                    if em.group(3):
                        d = int(em.group(2).strip().split()[1], 16)
                        base = base + d if em.group(3) == '+' else base - d
                    off = base & 0xFFFF
                else:
                    # base-relative with unknown index: record the displacement as "expr" (array base hint)
                    em2 = re.fullmatch(r'(si|di|bx)( ([+-]) 0x[0-9a-f]+)?', expr)
                    if em2:
                        off = ('idx', em2.group(0))
                    else:
                        continue
            key = (seg, off)
            is_write = (mm.start() == 0)   # destination operand comes first
            var_access[key]['size'].add(size)
            var_access[key]['f'].add(fstart)
            var_access[key]['w' if is_write else 'r'].add(fstart)

with open('vars.txt', 'w') as f:
    f.write('seg   : off     size     W-cnt R-cnt functions (W=write, r=read)\n')
    for key in sorted(var_access, key=lambda k: (str(k[0]), k[1] if isinstance(k[1], int) else -1)):
    # for key in sorted(var_access, key=str):
        v = var_access[key]
        size = '/'.join(sorted(v['size']))
        fl = sorted(v['f'])
        tags = ''.join(('W' if x in v['w'] else '') + ('r' if x in v['r'] else '') for x in fl)
        f.write('%s:%s  %-8s w=%2d r=%2d  %s\n' % (key[0], ('%04X' % key[1]) if isinstance(key[1], int) else key[1], size,
                                                  len(v['w']), len(v['r']), ' '.join('%04X%s' % (a, t) for a, t in zip(fl, tags))))

with open('callgraph.txt', 'w') as f:
    for fn in sorted(calls):
        f.write('%04X -> %s\n' % (fn, ' '.join(('%04X' % c) if isinstance(c, int) else c for c in sorted(calls[fn], key=str))))
    f.write('\n--- callers ---\n')
    for fn in sorted(callers):
        f.write('%04X <- %s\n' % (fn, ' '.join('%04X' % c for c in sorted(callers[fn]))))
print('vars', len(var_access), 'functions with calls', len(calls))
