FUNC 30AA  size=84
30AA:  50                   push ax
30AB:  53                   push bx
30AC:  51                   push cx
30AD:  1e                   push ds
30AE:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
30B1:  8ed8                 mov ds, ax
30B3:  833ebff500           cmp word ptr [0xf5bf], 0
30B8:  753f                 jne L0x30f9
30BA:  803ef5f532           cmp byte ptr [0xf5f5], 0x32
30BF:  7738                 ja L0x30f9
30C1:  8b1ecff5             mov bx, word ptr [0xf5cf]
30C5:  81fb4001             cmp bx, 0x140
30C9:  7206                 jb L0x30d1
30CB:  81eb4001             sub bx, 0x140
30CF:  ebf4                 jmp L0x30c5
30D1:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
30D4:  8ed8                 mov ds, ax
30D6:  83eb0a               sub bx, 0xa
30D9:  b91400               mov cx, 0x14
30DC:  8b16dcad             mov dx, word ptr [0xaddc]
30E0:  81fa4001             cmp dx, 0x140
30E4:  7206                 jb L0x30ec
30E6:  81ea4001             sub dx, 0x140
30EA:  ebf4                 jmp L0x30e0
30EC:  3bda                 cmp bx, dx
30EE:  7405                 je L0x30f5
30F0:  43                   inc bx
30F1:  e2f9                 loop L0x30ec
30F3:  eb04                 jmp L0x30f9
30F5:  0e                   push cs
30F6:  e85c01               call L0x3255
30F9:  1f                   pop ds
30FA:  59                   pop cx
30FB:  5b                   pop bx
30FC:  58                   pop ax
30FD:  cb                   retf 
