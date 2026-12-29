FUNC 4E59  size=91
4E59:  50                   push ax
4E5A:  53                   push bx
4E5B:  52                   push dx
4E5C:  51                   push cx
4E5D:  1e                   push ds
4E5E:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4E61:  8ed8                 mov ds, ax
4E63:  833e1eae00           cmp word ptr [0xae1e], 0
4E68:  7544                 jne L0x4eae
4E6A:  8b1e10ae             mov bx, word ptr [0xae10]
4E6E:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
4E71:  8ed8                 mov ds, ax
4E73:  83eb14               sub bx, 0x14
4E76:  b94300               mov cx, 0x43
4E79:  8b163ef6             mov dx, word ptr [0xf63e]
4E7D:  81fa4001             cmp dx, 0x140
4E81:  7206                 jb L0x4e89
4E83:  81ea4001             sub dx, 0x140
4E87:  ebf4                 jmp L0x4e7d
4E89:  3bda                 cmp bx, dx
4E8B:  7405                 je L0x4e92
4E8D:  43                   inc bx
4E8E:  e2f9                 loop L0x4e89
4E90:  eb1c                 jmp L0x4eae
4E92:  0e                   push cs
4E93:  e8db00               call L0x4f71
4E96:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4E99:  8ed8                 mov ds, ax
4E9B:  83f921               cmp cx, 0x21
4E9E:  7208                 jb L0x4ea8
4EA0:  c706acad0000         mov word ptr [0xadac], 0
4EA6:  eb06                 jmp L0x4eae
4EA8:  c706acad0100         mov word ptr [0xadac], 1
4EAE:  1f                   pop ds
4EAF:  59                   pop cx
4EB0:  5a                   pop dx
4EB1:  5b                   pop bx
4EB2:  58                   pop ax
4EB3:  cb                   retf 
