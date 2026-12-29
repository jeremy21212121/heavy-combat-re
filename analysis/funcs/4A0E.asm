FUNC 4A0E  size=33
4A0E:  50                   push ax
4A0F:  1e                   push ds
4A10:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4A13:  8ed8                 mov ds, ax
4A15:  a1dcad               mov ax, word ptr [0xaddc]
4A18:  3d4001               cmp ax, 0x140
4A1B:  7205                 jb L0x4a22
4A1D:  2d4001               sub ax, 0x140
4A20:  ebf6                 jmp L0x4a18
4A22:  83f814               cmp ax, 0x14
4A25:  7205                 jb L0x4a2c
4A27:  832edcad04           sub word ptr [0xaddc], 4
4A2C:  1f                   pop ds
4A2D:  58                   pop ax
4A2E:  cb                   retf 
