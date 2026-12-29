FUNC 5083  size=72
5083:  50                   push ax
5084:  53                   push bx
5085:  51                   push cx
5086:  1e                   push ds
5087:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
508A:  8ed8                 mov ds, ax
508C:  833e88f600           cmp word ptr [0xf688], 0
5091:  7433                 je L0x50c6
5093:  833e38f600           cmp word ptr [0xf638], 0
5098:  752c                 jne L0x50c6
509A:  8b1e46f6             mov bx, word ptr [0xf646]
509E:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
50A1:  8ed8                 mov ds, ax
50A3:  83c31b               add bx, 0x1b
50A6:  b91600               mov cx, 0x16
50A9:  8b16dcad             mov dx, word ptr [0xaddc]
50AD:  81fa4001             cmp dx, 0x140
50B1:  7206                 jb L0x50b9
50B3:  81ea4001             sub dx, 0x140
50B7:  ebf4                 jmp L0x50ad
50B9:  3bda                 cmp bx, dx
50BB:  7405                 je L0x50c2
50BD:  43                   inc bx
50BE:  e2f9                 loop L0x50b9
50C0:  eb04                 jmp L0x50c6
50C2:  0e                   push cs
50C3:  e8acf0               call L0x4172
50C6:  1f                   pop ds
50C7:  59                   pop cx
50C8:  5b                   pop bx
50C9:  58                   pop ax
50CA:  cb                   retf 
