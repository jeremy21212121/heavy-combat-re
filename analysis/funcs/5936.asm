FUNC 5936  size=275
5936:  50                   push ax
5937:  56                   push si
5938:  53                   push bx
5939:  1e                   push ds
593A:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
593D:  8ed8                 mov ds, ax
593F:  833e2cf603           cmp word ptr [0xf62c], 3
5944:  7207                 jb L0x594d
5946:  ff0e2cf6             dec word ptr [0xf62c]
594A:  e9f700               jmp L0x5a44
594D:  833e20f600           cmp word ptr [0xf620], 0
5952:  7406                 je L0x595a
5954:  ff0e20f6             dec word ptr [0xf620]
5958:  eb2f                 jmp L0x5989
595A:  a122f6               mov ax, word ptr [0xf622]
595D:  a320f6               mov word ptr [0xf620], ax
5960:  8b3624f6             mov si, word ptr [0xf624]
5964:  8b3e28f6             mov di, word ptr [0xf628]
5968:  0e                   push cs
5969:  e82401               call L0x5a90
596C:  893624f6             mov word ptr [0xf624], si
5970:  ff0e1cf6             dec word ptr [0xf61c]
5974:  833e1cf600           cmp word ptr [0xf61c], 0
5979:  751a                 jne L0x5995
597B:  a11ef6               mov ax, word ptr [0xf61e]
597E:  a31cf6               mov word ptr [0xf61c], ax
5981:  a126f6               mov ax, word ptr [0xf626]
5984:  a324f6               mov word ptr [0xf624], ax
5987:  eb0c                 jmp L0x5995
5989:  8b3624f6             mov si, word ptr [0xf624]
598D:  8b3e28f6             mov di, word ptr [0xf628]
5991:  0e                   push cs
5992:  e8fb00               call L0x5a90
5995:  833e2cf601           cmp word ptr [0xf62c], 1
599A:  7567                 jne L0x5a03
599C:  813e28f64001         cmp word ptr [0xf628], 0x140
59A2:  763c                 jbe L0x59e0
59A4:  812e28f64001         sub word ptr [0xf628], 0x140
59AA:  813e28f64001         cmp word ptr [0xf628], 0x140
59B0:  0f869000             jbe L0x5a44
59B4:  812e28f64001         sub word ptr [0xf628], 0x140
59BA:  813e28f64001         cmp word ptr [0xf628], 0x140
59C0:  0f868000             jbe L0x5a44
59C4:  812e28f64001         sub word ptr [0xf628], 0x140
59CA:  813e28f64001         cmp word ptr [0xf628], 0x140
59D0:  7672                 jbe L0x5a44
59D2:  812e28f64001         sub word ptr [0xf628], 0x140
59D8:  813e28f64001         cmp word ptr [0xf628], 0x140
59DE:  7664                 jbe L0x5a44
59E0:  83062af604           add word ptr [0xf62a], 4
59E5:  833e2af630           cmp word ptr [0xf62a], 0x30
59EA:  7258                 jb L0x5a44
59EC:  c7062cf61e00         mov word ptr [0xf62c], 0x1e
59F2:  a11af6               mov ax, word ptr [0xf61a]
59F5:  a324f6               mov word ptr [0xf624], ax
59F8:  a326f6               mov word ptr [0xf626], ax
59FB:  c7062af63000         mov word ptr [0xf62a], 0x30
5A01:  eb41                 jmp L0x5a44
5A03:  833e2af600           cmp word ptr [0xf62a], 0
5A08:  7535                 jne L0x5a3f
5A0A:  813e28f6c0a8         cmp word ptr [0xf628], 0xa8c0
5A10:  7708                 ja L0x5a1a
5A12:  810628f60005         add word ptr [0xf628], 0x500
5A18:  eb2a                 jmp L0x5a44
5A1A:  c7062cf60000         mov word ptr [0xf62c], 0
5A20:  0e                   push cs
5A21:  e8a7ea               call L0x44cb
5A24:  0e                   push cs
5A25:  e8b204               call L0x5eda
5A28:  0e                   push cs
5A29:  e888f4               call L0x4eb4
5A2C:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
5A2F:  8ed8                 mov ds, ax
5A31:  c70647fa1900         mov word ptr [0xfa47], 0x19
5A37:  c7064bfa0a00         mov word ptr [0xfa4b], 0xa
5A3D:  eb05                 jmp L0x5a44
5A3F:  832e2af604           sub word ptr [0xf62a], 4
5A44:  1f                   pop ds
5A45:  5b                   pop bx
5A46:  5e                   pop si
5A47:  58                   pop ax
5A48:  cb                   retf 
