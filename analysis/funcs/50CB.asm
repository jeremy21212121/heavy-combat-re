FUNC 50CB  size=91
50CB:  50                   push ax
50CC:  53                   push bx
50CD:  52                   push dx
50CE:  51                   push cx
50CF:  1e                   push ds
50D0:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
50D3:  8ed8                 mov ds, ax
50D5:  833e38f600           cmp word ptr [0xf638], 0
50DA:  7544                 jne L0x5120
50DC:  8b1e46f6             mov bx, word ptr [0xf646]
50E0:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
50E3:  8ed8                 mov ds, ax
50E5:  83eb05               sub bx, 5
50E8:  b94300               mov cx, 0x43
50EB:  8b16d2ad             mov dx, word ptr [0xadd2]
50EF:  81fa4001             cmp dx, 0x140
50F3:  7206                 jb L0x50fb
50F5:  81ea4001             sub dx, 0x140
50F9:  ebf4                 jmp L0x50ef
50FB:  3bda                 cmp bx, dx
50FD:  7405                 je L0x5104
50FF:  43                   inc bx
5100:  e2f9                 loop L0x50fb
5102:  eb1c                 jmp L0x5120
5104:  0e                   push cs
5105:  e8c2f0               call L0x41ca
5108:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
510B:  8ed8                 mov ds, ax
510D:  83f91e               cmp cx, 0x1e
5110:  7208                 jb L0x511a
5112:  c70644f60000         mov word ptr [0xf644], 0
5118:  eb06                 jmp L0x5120
511A:  c70644f60100         mov word ptr [0xf644], 1
5120:  1f                   pop ds
5121:  59                   pop cx
5122:  5a                   pop dx
5123:  5b                   pop bx
5124:  58                   pop ax
5125:  cb                   retf 
