FUNC 40BB  size=59
40BB:  50                   push ax
40BC:  1e                   push ds
40BD:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
40C0:  8ed8                 mov ds, ax
40C2:  833e4ef600           cmp word ptr [0xf64e], 0
40C7:  742a                 je L0x40f3
40C9:  833e4ef601           cmp word ptr [0xf64e], 1
40CE:  7512                 jne L0x40e2
40D0:  833e46f61d           cmp word ptr [0xf646], 0x1d
40D5:  721c                 jb L0x40f3
40D7:  832e46f603           sub word ptr [0xf646], 3
40DC:  0e                   push cs
40DD:  e81600               call L0x40f6
40E0:  eb11                 jmp L0x40f3
40E2:  813e46f6af00         cmp word ptr [0xf646], 0xaf
40E8:  7709                 ja L0x40f3
40EA:  830646f603           add word ptr [0xf646], 3
40EF:  0e                   push cs
40F0:  e80300               call L0x40f6
40F3:  1f                   pop ds
40F4:  58                   pop ax
40F5:  cb                   retf 
