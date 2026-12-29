FUNC 51E3  size=74
51E3:  50                   push ax
51E4:  1e                   push ds
51E5:  53                   push bx
51E6:  51                   push cx
51E7:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
51EA:  8ed8                 mov ds, ax
51EC:  8b1e1cae             mov bx, word ptr [0xae1c]
51F0:  8b0e10ae             mov cx, word ptr [0xae10]
51F4:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
51F7:  8ed8                 mov ds, ax
51F9:  83fb00               cmp bx, 0
51FC:  742a                 je L0x5228
51FE:  ff068ef6             inc word ptr [0xf68e]
5202:  8b1650f6             mov dx, word ptr [0xf650]
5206:  83ea14               sub dx, 0x14
5209:  3bca                 cmp cx, dx
520B:  770e                 ja L0x521b
520D:  833e50f62f           cmp word ptr [0xf650], 0x2f
5212:  7214                 jb L0x5228
5214:  832e50f607           sub word ptr [0xf650], 7
5219:  eb0d                 jmp L0x5228
521B:  813e50f60401         cmp word ptr [0xf650], 0x104
5221:  7705                 ja L0x5228
5223:  830650f607           add word ptr [0xf650], 7
5228:  59                   pop cx
5229:  5b                   pop bx
522A:  1f                   pop ds
522B:  58                   pop ax
522C:  cb                   retf 
