FUNC 2A86  size=67
2A86:  50                   push ax
2A87:  53                   push bx
2A88:  52                   push dx
2A89:  51                   push cx
2A8A:  1e                   push ds
2A8B:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2A8E:  8ed8                 mov ds, ax
2A90:  833e39f500           cmp word ptr [0xf539], 0
2A95:  752c                 jne L0x2ac3
2A97:  8b1e37f5             mov bx, word ptr [0xf537]
2A9B:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
2A9E:  8ed8                 mov ds, ax
2AA0:  83eb1e               sub bx, 0x1e
2AA3:  b96e00               mov cx, 0x6e
2AA6:  8b16ccad             mov dx, word ptr [0xadcc]
2AAA:  81fa4001             cmp dx, 0x140
2AAE:  7206                 jb L0x2ab6
2AB0:  81ea4001             sub dx, 0x140
2AB4:  ebf4                 jmp L0x2aaa
2AB6:  3bda                 cmp bx, dx
2AB8:  7405                 je L0x2abf
2ABA:  43                   inc bx
2ABB:  e2f9                 loop L0x2ab6
2ABD:  eb04                 jmp L0x2ac3
2ABF:  0e                   push cs
2AC0:  e84900               call L0x2b0c
2AC3:  1f                   pop ds
2AC4:  59                   pop cx
2AC5:  5a                   pop dx
2AC6:  5b                   pop bx
2AC7:  58                   pop ax
2AC8:  cb                   retf 
