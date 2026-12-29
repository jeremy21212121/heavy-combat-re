FUNC 4F0F  size=98
4F0F:  50                   push ax
4F10:  53                   push bx
4F11:  52                   push dx
4F12:  51                   push cx
4F13:  1e                   push ds
4F14:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4F17:  8ed8                 mov ds, ax
4F19:  833e1eae00           cmp word ptr [0xae1e], 0
4F1E:  754b                 jne L0x4f6b
4F20:  833e1cae00           cmp word ptr [0xae1c], 0
4F25:  7444                 je L0x4f6b
4F27:  8b1e10ae             mov bx, word ptr [0xae10]
4F2B:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
4F2E:  8ed8                 mov ds, ax
4F30:  83eb0c               sub bx, 0xc
4F33:  b93c00               mov cx, 0x3c
4F36:  8b162ef6             mov dx, word ptr [0xf62e]
4F3A:  81fa4001             cmp dx, 0x140
4F3E:  7206                 jb L0x4f46
4F40:  81ea4001             sub dx, 0x140
4F44:  ebf4                 jmp L0x4f3a
4F46:  3bda                 cmp bx, dx
4F48:  7405                 je L0x4f4f
4F4A:  43                   inc bx
4F4B:  e2f9                 loop L0x4f46
4F4D:  eb1c                 jmp L0x4f6b
4F4F:  0e                   push cs
4F50:  e81e00               call L0x4f71
4F53:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4F56:  8ed8                 mov ds, ax
4F58:  83f91e               cmp cx, 0x1e
4F5B:  7208                 jb L0x4f65
4F5D:  c706acad0000         mov word ptr [0xadac], 0
4F63:  eb06                 jmp L0x4f6b
4F65:  c706acad0100         mov word ptr [0xadac], 1
4F6B:  1f                   pop ds
4F6C:  59                   pop cx
4F6D:  5a                   pop dx
4F6E:  5b                   pop bx
4F6F:  58                   pop ax
4F70:  cb                   retf 
