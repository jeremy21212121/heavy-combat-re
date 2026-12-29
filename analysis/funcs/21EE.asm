FUNC 21EE  size=136
21EE:  50                   push ax
21EF:  56                   push si
21F0:  57                   push di
21F1:  53                   push bx
21F2:  1e                   push ds
21F3:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
21F6:  8ed8                 mov ds, ax
21F8:  0e                   push cs
21F9:  e87a00               call L0x2276
21FC:  833ea9f500           cmp word ptr [0xf5a9], 0
2201:  7412                 je L0x2215
2203:  ff0ea9f5             dec word ptr [0xf5a9]
2207:  8b36adf5             mov si, word ptr [0xf5ad]
220B:  8b3ea3f5             mov di, word ptr [0xf5a3]
220F:  0e                   push cs
2210:  e83b02               call L0x244e
2213:  eb5b                 jmp L0x2270
2215:  a1abf5               mov ax, word ptr [0xf5ab]
2218:  a3a9f5               mov word ptr [0xf5a9], ax
221B:  8b36adf5             mov si, word ptr [0xf5ad]
221F:  8b3ea3f5             mov di, word ptr [0xf5a3]
2223:  0e                   push cs
2224:  e82702               call L0x244e
2227:  8936adf5             mov word ptr [0xf5ad], si
222B:  ff0ea5f5             dec word ptr [0xf5a5]
222F:  833ea5f503           cmp word ptr [0xf5a5], 3
2234:  7409                 je L0x223f
2236:  833ea5f501           cmp word ptr [0xf5a5], 1
223B:  7402                 je L0x223f
223D:  eb0b                 jmp L0x224a
223F:  833e9ff501           cmp word ptr [0xf59f], 1
2244:  7504                 jne L0x224a
2246:  0e                   push cs
2247:  e8e825               call L0x4832
224A:  833ea5f500           cmp word ptr [0xf5a5], 0
224F:  751f                 jne L0x2270
2251:  833e9ff503           cmp word ptr [0xf59f], 3
2256:  750c                 jne L0x2264
2258:  c7069ff50000         mov word ptr [0xf59f], 0
225E:  0e                   push cs
225F:  e8e6fd               call L0x2048
2262:  eb0c                 jmp L0x2270
2264:  a1a7f5               mov ax, word ptr [0xf5a7]
2267:  a3a5f5               mov word ptr [0xf5a5], ax
226A:  a1aff5               mov ax, word ptr [0xf5af]
226D:  a3adf5               mov word ptr [0xf5ad], ax
2270:  1f                   pop ds
2271:  5b                   pop bx
2272:  5f                   pop di
2273:  5e                   pop si
2274:  58                   pop ax
2275:  cb                   retf 
