FUNC 4D81  size=58
4D81:  50                   push ax
4D82:  53                   push bx
4D83:  51                   push cx
4D84:  1e                   push ds
4D85:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
4D88:  8ed8                 mov ds, ax
4D8A:  833e38f600           cmp word ptr [0xf638], 0
4D8F:  7525                 jne L0x4db6
4D91:  833e88f600           cmp word ptr [0xf688], 0
4D96:  741e                 je L0x4db6
4D98:  8b1e46f6             mov bx, word ptr [0xf646]
4D9C:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4D9F:  8ed8                 mov ds, ax
4DA1:  83c314               add bx, 0x14
4DA4:  b91400               mov cx, 0x14
4DA7:  3b1e00ae             cmp bx, word ptr [0xae00]
4DAB:  7405                 je L0x4db2
4DAD:  43                   inc bx
4DAE:  e2f7                 loop L0x4da7
4DB0:  eb04                 jmp L0x4db6
4DB2:  0e                   push cs
4DB3:  e861f3               call L0x4117
4DB6:  1f                   pop ds
4DB7:  59                   pop cx
4DB8:  5b                   pop bx
4DB9:  58                   pop ax
4DBA:  cb                   retf 
