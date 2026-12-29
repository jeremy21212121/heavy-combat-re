FUNC 2B56  size=65
2B56:  50                   push ax
2B57:  53                   push bx
2B58:  51                   push cx
2B59:  1e                   push ds
2B5A:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2B5D:  8ed8                 mov ds, ax
2B5F:  833e39f500           cmp word ptr [0xf539], 0
2B64:  752c                 jne L0x2b92
2B66:  8b1e37f5             mov bx, word ptr [0xf537]
2B6A:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
2B6D:  8ed8                 mov ds, ax
2B6F:  83c31b               add bx, 0x1b
2B72:  b91600               mov cx, 0x16
2B75:  8b16dcad             mov dx, word ptr [0xaddc]
2B79:  81fa4001             cmp dx, 0x140
2B7D:  7206                 jb L0x2b85
2B7F:  81ea4001             sub dx, 0x140
2B83:  ebf4                 jmp L0x2b79
2B85:  3bda                 cmp bx, dx
2B87:  7405                 je L0x2b8e
2B89:  43                   inc bx
2B8A:  e2f9                 loop L0x2b85
2B8C:  eb04                 jmp L0x2b92
2B8E:  0e                   push cs
2B8F:  e80500               call L0x2b97
2B92:  1f                   pop ds
2B93:  59                   pop cx
2B94:  5b                   pop bx
2B95:  58                   pop ax
2B96:  cb                   retf 
