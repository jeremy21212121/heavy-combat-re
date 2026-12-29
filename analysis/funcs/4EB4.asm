FUNC 4EB4  size=91
4EB4:  50                   push ax
4EB5:  53                   push bx
4EB6:  52                   push dx
4EB7:  51                   push cx
4EB8:  1e                   push ds
4EB9:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4EBC:  8ed8                 mov ds, ax
4EBE:  833e1eae00           cmp word ptr [0xae1e], 0
4EC3:  7544                 jne L0x4f09
4EC5:  8b1e10ae             mov bx, word ptr [0xae10]
4EC9:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
4ECC:  8ed8                 mov ds, ax
4ECE:  83eb28               sub bx, 0x28
4ED1:  b96400               mov cx, 0x64
4ED4:  8b1628f6             mov dx, word ptr [0xf628]
4ED8:  81fa4001             cmp dx, 0x140
4EDC:  7206                 jb L0x4ee4
4EDE:  81ea4001             sub dx, 0x140
4EE2:  ebf4                 jmp L0x4ed8
4EE4:  3bda                 cmp bx, dx
4EE6:  7405                 je L0x4eed
4EE8:  43                   inc bx
4EE9:  e2f9                 loop L0x4ee4
4EEB:  eb1c                 jmp L0x4f09
4EED:  0e                   push cs
4EEE:  e88000               call L0x4f71
4EF1:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4EF4:  8ed8                 mov ds, ax
4EF6:  83f91e               cmp cx, 0x1e
4EF9:  7208                 jb L0x4f03
4EFB:  c706acad0000         mov word ptr [0xadac], 0
4F01:  eb06                 jmp L0x4f09
4F03:  c706acad0100         mov word ptr [0xadac], 1
4F09:  1f                   pop ds
4F0A:  59                   pop cx
4F0B:  5a                   pop dx
4F0C:  5b                   pop bx
4F0D:  58                   pop ax
4F0E:  cb                   retf 
