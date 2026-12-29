FUNC 5188  size=91
5188:  50                   push ax
5189:  53                   push bx
518A:  52                   push dx
518B:  51                   push cx
518C:  1e                   push ds
518D:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
5190:  8ed8                 mov ds, ax
5192:  833e38f600           cmp word ptr [0xf638], 0
5197:  7544                 jne L0x51dd
5199:  8b1e46f6             mov bx, word ptr [0xf646]
519D:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
51A0:  8ed8                 mov ds, ax
51A2:  83eb1e               sub bx, 0x1e
51A5:  b96e00               mov cx, 0x6e
51A8:  8b16ccad             mov dx, word ptr [0xadcc]
51AC:  81fa4001             cmp dx, 0x140
51B0:  7206                 jb L0x51b8
51B2:  81ea4001             sub dx, 0x140
51B6:  ebf4                 jmp L0x51ac
51B8:  3bda                 cmp bx, dx
51BA:  7405                 je L0x51c1
51BC:  43                   inc bx
51BD:  e2f9                 loop L0x51b8
51BF:  eb1c                 jmp L0x51dd
51C1:  0e                   push cs
51C2:  e805f0               call L0x41ca
51C5:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
51C8:  8ed8                 mov ds, ax
51CA:  83f937               cmp cx, 0x37
51CD:  7208                 jb L0x51d7
51CF:  c70644f60000         mov word ptr [0xf644], 0
51D5:  eb06                 jmp L0x51dd
51D7:  c70644f60100         mov word ptr [0xf644], 1
51DD:  1f                   pop ds
51DE:  59                   pop cx
51DF:  5a                   pop dx
51E0:  5b                   pop bx
51E1:  58                   pop ax
51E2:  cb                   retf 
