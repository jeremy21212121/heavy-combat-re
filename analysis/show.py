#!/usr/bin/env python3
"""Print linear-disassembly lines for a linear address range given as seg:off pairs."""
import os
import sys
def lin(a):
    if ':' in a:
        s, o = a.split(':'); return (int(s, 16) << 4) + int(o, 16)
    return int(a, 16)
a, b = lin(sys.argv[1]), lin(sys.argv[2])
for line in open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'disasm_linear.txt')):
    p = line[0:9].split(':')
    l = (int(p[0], 16) << 4) + int(p[1], 16)
    if a <= l < b:
        sys.stdout.write(line)
    elif l >= b:
        break
