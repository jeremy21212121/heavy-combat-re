FUNC 2BE1  size=51
2BE1:  50                   push ax
2BE2:  53                   push bx
2BE3:  51                   push cx
2BE4:  1e                   push ds
2BE5:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2BE8:  8ed8                 mov ds, ax
2BEA:  833e39f500           cmp word ptr [0xf539], 0
2BEF:  751e                 jne L0x2c0f
2BF1:  8b1e37f5             mov bx, word ptr [0xf537]
2BF5:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
2BF8:  8ed8                 mov ds, ax
2BFA:  83c314               add bx, 0x14
2BFD:  b91400               mov cx, 0x14
2C00:  3b1e00ae             cmp bx, word ptr [0xae00]
2C04:  7405                 je L0x2c0b
2C06:  43                   inc bx
2C07:  e2f7                 loop L0x2c00
2C09:  eb04                 jmp L0x2c0f
2C0B:  0e                   push cs
2C0C:  e80500               call L0x2c14
2C0F:  1f                   pop ds
2C10:  59                   pop cx
2C11:  5b                   pop bx
2C12:  58                   pop ax
2C13:  cb                   retf 
