FUNC 3791  size=71
3791:  50                   push ax
3792:  1e                   push ds
3793:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3796:  8ed8                 mov ds, ax
3798:  833e1cae01           cmp word ptr [0xae1c], 1
379D:  7536                 jne L0x37d5
379F:  a114ae               mov ax, word ptr [0xae14]
37A2:  3d4001               cmp ax, 0x140
37A5:  7205                 jb L0x37ac
37A7:  2d4001               sub ax, 0x140
37AA:  ebf6                 jmp L0x37a2
37AC:  8b1eb8ad             mov bx, word ptr [0xadb8]
37B0:  81fb4001             cmp bx, 0x140
37B4:  7206                 jb L0x37bc
37B6:  81eb4001             sub bx, 0x140
37BA:  ebf4                 jmp L0x37b0
37BC:  83eb26               sub bx, 0x26
37BF:  b92c00               mov cx, 0x2c
37C2:  3bc3                 cmp ax, bx
37C4:  7405                 je L0x37cb
37C6:  43                   inc bx
37C7:  e2f9                 loop L0x37c2
37C9:  eb0a                 jmp L0x37d5
37CB:  0e                   push cs
37CC:  e80900               call L0x37d8
37CF:  c706baad0000         mov word ptr [0xadba], 0
37D5:  1f                   pop ds
37D6:  58                   pop ax
37D7:  cb                   retf 
