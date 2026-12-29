#!/usr/bin/env python3
"""Annotated function listing with symbol substitution.
usage: ann.py 17BF [1ABB ...]   |  ann.py -r 17BF 1D00   (range)"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import symbols as S

LINE = re.compile(r'^([0-9A-F]{4}):  ([0-9a-f]+)\s+(\S+)\s*(.*)$')


def load_strings():
    from mz import MZ
    m = MZ()
    d = m.read(0xBAE, 0xF700, 0xE00)
    i = 0
    while i < len(d):
        j = i
        while j < len(d) and 32 <= d[j] < 127:
            j += 1
        if j - i >= 3 and j < len(d) and d[j] == 0:
            S.STRS[(0xBAE, 0xF700 + i)] = d[i:j].decode()
            i = j + 1
        else:
            i += 1


def fname(a):
    return S.FUNCS.get(a, 'sub_%04X' % a)


def annotate(func, show_bytes=False):
    path = 'funcs/%04X.asm' % func
    lines = open(path).read().split('\n')[1:]
    regs = {}
    ds = es = None
    out = []
    for ln in lines:
        m = LINE.match(ln)
        if not m:
            continue
        addr, raw, mn, ops = m.groups()
        note = ''
        if '; RELOC' in ops:
            note = '  ; seg reloc'
            ops = ops.split(';')[0].strip()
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
        # calls
        if mn == 'call':
            t = int(ops.lstrip('L'), 16)
            out.append('%s:  %s %s%s' % (addr, mn, fname(t), note))
            continue
        if mn == 'lcall':
            o = ops.lstrip('L')
            mm = re.match(r'0x([0-9a-f]+), 0x([0-9a-f]+)', o)
            if mm:
                key = (int(mm.group(1), 16), int(mm.group(2), 16))
                nm = S.STK.get(key, 'far_%04X_%04X' % key)
                out.append('%s:  call far %s%s' % (addr, nm, note))
            else:
                out.append('%s:  %s %s' % (addr, mn, ops))
            continue
        # jumps: label targets
        if mn[0] == 'j' or mn == 'loop':
            ops = ops.replace('L', '@', 1) if ops.startswith('L') else ops
        # memory operands
        def rep(mm):
            size, esov, expr = mm.groups()
            seg = es if esov == 'es:' else ds
            expr = expr.strip()
            if re.fullmatch(r'0x[0-9a-f]+', expr):
                off = int(expr, 16)
                nm = S.VARS.get((seg, off))
                if nm is None and seg is not None:
                    st = S.STRS.get((seg, off))
                    if st is not None:
                        return '%s "%s"' % (size, st)
                    nm = '%s:%04X' % (S.SEGS.get(seg, '%04X' % seg), off)
                return '%s[%s]' % (size, nm if nm is not None else expr)
            em = re.fullmatch(r'(ax|bx|cx|dx|si|di|bp)( ([+-]) 0x[0-9a-f]+)?', expr)
            if em:
                r = em.group(1)
                if em.group(2):
                    d = int(em.group(2).strip().split()[1], 16)
                    if r in regs and regs[r] is not None:
                        base = regs[r] + (d if em.group(3) == '+' else -d)
                        nm = S.VARS.get((seg, base))
                        if nm is None and seg is not None:
                            nm = '%s:%04X' % (S.SEGS.get(seg, '%04X' % seg), base)
                        return '%s[%s]' % (size, nm)
                    sign = em.group(3)
                    # base-relative: a negative displacement means [reg + base] where base wraps
                    # (e.g. [si - 0xdd0] = [si + 0xF230]) -> array[reg]; positive = base + offset
                    if seg is not None:
                        b = (-d if sign == '-' else d) & 0xFFFF
                        bnm = S.VARS.get((seg, b))
                        if bnm is None:
                            bnm = S.STRS.get((seg, b)) or ('%s:%04X' % (S.SEGS.get(seg, '%04X' % seg), b))
                        if sign == '-':
                            return '%s[%s[%s]]' % (size, bnm, r)
                        return '%s[%s:%s%s]' % (size, bnm, r, em.group(2))
            return mm.group(0)
        ops = re.sub(r'(byte|word|dword) ptr ([a-z]{2}:)?\[([^\]]+)\]', rep, ops)
        # segment immediates
        if mn == 'mov' and note:
            mm = re.fullmatch(r'(ax|es|ds), 0x([0-9a-f]+)', ops)
            if mm:
                v = int(mm.group(2), 16)
                ops = '%s, %s' % (mm.group(1), S.SEGS.get(v, 'seg_%04X' % v))
        # file-name immediates in DX (mov dx, 0xNNNN)
        mm = re.fullmatch(r'dx, 0x([0-9a-f]+)', ops)
        if mm:
            st = S.STRS.get((ds, int(mm.group(1), 16)))
            if st:
                ops = 'dx, "%s"' % st
        out.append('%s:  %s %s%s' % (addr, mn, ops, note))
    # collapse the copy-pasted inline RLE blit loop into a single summary line
    res = []
    i = 0
    while i < len(out):
        ln = out[i]
        if (ln.endswith('xor cx, cx') and i + 3 < len(out) and
                re.search(r'mov bp, 0x[0-9a-f]+$', out[i + 1]) and
                re.search(r'mov dl, 0x[0-9a-f]+$', out[i + 2]) and
                'mov al, byte[' in out[i + 3]):
            src = re.search(r'mov al, (byte\[.*\])', out[i + 3]).group(1)
            w = int(re.search(r'mov dl, 0x([0-9a-f]+)', out[i + 2]).group(1), 16)
            n = int(re.search(r'mov bp, 0x([0-9a-f]+)', out[i + 1]).group(1), 16)
            # find the end: first pop after the third backward jump
            j = i + 3
            while j < len(out) and not out[j].split(':  ')[1].startswith('pop'):
                j += 1
            addr = ln.split(':')[0]
            # look back for di/dx/si setup lines (already emitted) to annotate destination
            res.append('%s:  ** RLE_BLIT src=%s dst=ES:[DI] width=%d pixels=%d rows=%.1f **' % (
                addr, src, w, n, n / w))
            i = j
            continue
        res.append(ln)
        i += 1
    if os.environ.get('COMPACT'):
        # drop leading register pushes and the trailing pop...pop/retf epilogue
        body = res
        while body and body[0].split(':  ')[1].strip().startswith('push ') and 'push cs' not in body[0]:
            body = body[1:]
        k = len(body)
        while k > 0 and (body[k - 1].split(':  ')[1].startswith('pop ') or body[k - 1].split(':  ')[1].strip() == 'retf'):
            k -= 1
        body = body[:k]
        out2 = []
        i = 0
        while i < len(body):
            if body[i].endswith('push cs') and i + 1 < len(body) and ' call ' in body[i + 1]:
                out2.append(body[i + 1])
                i += 2
                continue
            out2.append(body[i])
            i += 1
        return out2
    return res


if __name__ == '__main__':
    load_strings()
    args = sys.argv[1:]
    rng = False
    if args and args[0] == '-r':
        rng = True
        args = args[1:]
    if rng:
        a, b = int(args[0], 16), int(args[1], 16)
        todo = [f for f in sorted(S.FUNCS_ALL) if a <= f < b] if hasattr(S, 'FUNCS_ALL') else []
    else:
        todo = [int(a, 16) for a in args]
    for f in todo:
        print('==== %s (%04X) ====' % (fname(f), f))
        print('\n'.join(annotate(f)))
        print()
