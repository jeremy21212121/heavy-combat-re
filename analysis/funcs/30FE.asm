FUNC 30FE  size=81
30FE:  50                   push ax
30FF:  53                   push bx
3100:  51                   push cx
3101:  1e                   push ds
3102:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
3105:  8ed8                 mov ds, ax
3107:  833ebff500           cmp word ptr [0xf5bf], 0
310C:  753c                 jne L0x314a
310E:  803ef5f532           cmp byte ptr [0xf5f5], 0x32
3113:  7735                 ja L0x314a
3115:  8b1ecff5             mov bx, word ptr [0xf5cf]
3119:  81fb4001             cmp bx, 0x140
311D:  7206                 jb L0x3125
311F:  81eb4001             sub bx, 0x140
3123:  ebf4                 jmp L0x3119
3125:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3128:  8ed8                 mov ds, ax
312A:  b90f00               mov cx, 0xf
312D:  8b16fead             mov dx, word ptr [0xadfe]
3131:  81fa4001             cmp dx, 0x140
3135:  7206                 jb L0x313d
3137:  81ea4001             sub dx, 0x140
313B:  ebf4                 jmp L0x3131
313D:  3bda                 cmp bx, dx
313F:  7405                 je L0x3146
3141:  43                   inc bx
3142:  e2f9                 loop L0x313d
3144:  eb04                 jmp L0x314a
3146:  0e                   push cs
3147:  e8bf00               call L0x3209
314A:  1f                   pop ds
314B:  59                   pop cx
314C:  5b                   pop bx
314D:  58                   pop ax
314E:  cb                   retf 
