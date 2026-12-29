FUNC 4E03  size=86
4E03:  50                   push ax
4E04:  53                   push bx
4E05:  51                   push cx
4E06:  1e                   push ds
4E07:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4E0A:  8ed8                 mov ds, ax
4E0C:  833e1cae00           cmp word ptr [0xae1c], 0
4E11:  7441                 je L0x4e54
4E13:  833e2cae00           cmp word ptr [0xae2c], 0
4E18:  7407                 je L0x4e21
4E1A:  833e04ae05           cmp word ptr [0xae04], 5
4E1F:  7233                 jb L0x4e54
4E21:  833e1eae00           cmp word ptr [0xae1e], 0
4E26:  752c                 jne L0x4e54
4E28:  8b1e10ae             mov bx, word ptr [0xae10]
4E2C:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
4E2F:  8ed8                 mov ds, ax
4E31:  83c314               add bx, 0x14
4E34:  b91400               mov cx, 0x14
4E37:  8b1678f6             mov dx, word ptr [0xf678]
4E3B:  81fa4001             cmp dx, 0x140
4E3F:  7206                 jb L0x4e47
4E41:  81ea4001             sub dx, 0x140
4E45:  ebf4                 jmp L0x4e3b
4E47:  3bda                 cmp bx, dx
4E49:  7405                 je L0x4e50
4E4B:  43                   inc bx
4E4C:  e2f9                 loop L0x4e47
4E4E:  eb04                 jmp L0x4e54
4E50:  0e                   push cs
4E51:  e8c3e8               call L0x3717
4E54:  1f                   pop ds
4E55:  59                   pop cx
4E56:  5b                   pop bx
4E57:  58                   pop ax
4E58:  cb                   retf 
