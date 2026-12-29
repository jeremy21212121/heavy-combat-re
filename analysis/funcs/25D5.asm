FUNC 25D5  size=67
25D5:  50                   push ax
25D6:  1e                   push ds
25D7:  51                   push cx
25D8:  53                   push bx
25D9:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
25DC:  8ed8                 mov ds, ax
25DE:  a187f5               mov ax, word ptr [0xf587]
25E1:  3d4001               cmp ax, 0x140
25E4:  7205                 jb L0x25eb
25E6:  2d4001               sub ax, 0x140
25E9:  ebf6                 jmp L0x25e1
25EB:  83f800               cmp ax, 0
25EE:  741d                 je L0x260d
25F0:  b300                 mov bl, 0
25F2:  3daa00               cmp ax, 0xaa
25F5:  720c                 jb L0x2603
25F7:  b94001               mov cx, 0x140
25FA:  2bc8                 sub cx, ax
25FC:  b89600               mov ax, 0x96
25FF:  2bc1                 sub ax, cx
2601:  8ad8                 mov bl, al
2603:  881ef5f5             mov byte ptr [0xf5f5], bl
2607:  0e                   push cs
2608:  e8560f               call L0x3561
260B:  eb06                 jmp L0x2613
260D:  0e                   push cs
260E:  e8920e               call L0x34a3
2611:  eb00                 jmp L0x2613
2613:  5b                   pop bx
2614:  59                   pop cx
2615:  1f                   pop ds
2616:  58                   pop ax
2617:  cb                   retf 
