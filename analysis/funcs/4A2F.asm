FUNC 4A2F  size=33
4A2F:  50                   push ax
4A30:  1e                   push ds
4A31:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4A34:  8ed8                 mov ds, ax
4A36:  a1dcad               mov ax, word ptr [0xaddc]
4A39:  3d4001               cmp ax, 0x140
4A3C:  7205                 jb L0x4a43
4A3E:  2d4001               sub ax, 0x140
4A41:  ebf6                 jmp L0x4a39
4A43:  3d1801               cmp ax, 0x118
4A46:  7705                 ja L0x4a4d
4A48:  8306dcad04           add word ptr [0xaddc], 4
4A4D:  1f                   pop ds
4A4E:  58                   pop ax
4A4F:  cb                   retf 
