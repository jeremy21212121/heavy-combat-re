FUNC 2A43  size=67
2A43:  50                   push ax
2A44:  53                   push bx
2A45:  52                   push dx
2A46:  51                   push cx
2A47:  1e                   push ds
2A48:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2A4B:  8ed8                 mov ds, ax
2A4D:  833e39f500           cmp word ptr [0xf539], 0
2A52:  752c                 jne L0x2a80
2A54:  8b1e37f5             mov bx, word ptr [0xf537]
2A58:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
2A5B:  8ed8                 mov ds, ax
2A5D:  83eb05               sub bx, 5
2A60:  b94b00               mov cx, 0x4b
2A63:  8b16b0ad             mov dx, word ptr [0xadb0]
2A67:  81fa4001             cmp dx, 0x140
2A6B:  7206                 jb L0x2a73
2A6D:  81ea4001             sub dx, 0x140
2A71:  ebf4                 jmp L0x2a67
2A73:  3bda                 cmp bx, dx
2A75:  7405                 je L0x2a7c
2A77:  43                   inc bx
2A78:  e2f9                 loop L0x2a73
2A7A:  eb04                 jmp L0x2a80
2A7C:  0e                   push cs
2A7D:  e88c00               call L0x2b0c
2A80:  1f                   pop ds
2A81:  59                   pop cx
2A82:  5a                   pop dx
2A83:  5b                   pop bx
2A84:  58                   pop ax
2A85:  cb                   retf 
