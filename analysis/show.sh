#!/bin/bash
# usage: show.sh <lin_start_hex> <lin_end_hex>  -- print linear disassembly lines in range
awk -v a="$1" -v b="$2" '{ split($1,p,":"); lin = strtonum("0x" p[1] p[2]); if (lin>=strtonum("0x" a) && lin<strtonum("0x" b)) print }' "$(dirname "$0")/disasm_linear.txt"
