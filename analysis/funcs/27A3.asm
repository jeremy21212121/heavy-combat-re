FUNC 27A3  size=91
27A3:  50                   push ax
27A4:  53                   push bx
27A5:  52                   push dx
27A6:  51                   push cx
27A7:  1e                   push ds
27A8:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
27AB:  8ed8                 mov ds, ax
27AD:  833e1eae00           cmp word ptr [0xae1e], 0
27B2:  7544                 jne L0x27f8
27B4:  8b1e10ae             mov bx, word ptr [0xae10]
27B8:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
27BB:  8ed8                 mov ds, ax
27BD:  b96400               mov cx, 0x64
27C0:  8b1677f5             mov dx, word ptr [0xf577]
27C4:  81fa4001             cmp dx, 0x140
27C8:  7206                 jb L0x27d0
27CA:  81ea4001             sub dx, 0x140
27CE:  ebf4                 jmp L0x27c4
27D0:  83c25a               add dx, 0x5a
27D3:  3bda                 cmp bx, dx
27D5:  7405                 je L0x27dc
27D7:  43                   inc bx
27D8:  e2f9                 loop L0x27d3
27DA:  eb1c                 jmp L0x27f8
27DC:  0e                   push cs
27DD:  e89127               call L0x4f71
27E0:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
27E3:  8ed8                 mov ds, ax
27E5:  83f932               cmp cx, 0x32
27E8:  7208                 jb L0x27f2
27EA:  c706acad0000         mov word ptr [0xadac], 0
27F0:  eb06                 jmp L0x27f8
27F2:  c706acad0100         mov word ptr [0xadac], 1
27F8:  1f                   pop ds
27F9:  59                   pop cx
27FA:  5a                   pop dx
27FB:  5b                   pop bx
27FC:  58                   pop ax
27FD:  cb                   retf 
