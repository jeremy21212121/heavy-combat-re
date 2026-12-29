FUNC 25B6  size=31
25B6:  50                   push ax
25B7:  1e                   push ds
25B8:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
25BB:  8ed8                 mov ds, ax
25BD:  a189f5               mov ax, word ptr [0xf589]
25C0:  8b1e8bf5             mov bx, word ptr [0xf58b]
25C4:  83fb00               cmp bx, 0
25C7:  7406                 je L0x25cf
25C9:  054001               add ax, 0x140
25CC:  4b                   dec bx
25CD:  ebf5                 jmp L0x25c4
25CF:  a387f5               mov word ptr [0xf587], ax
25D2:  1f                   pop ds
25D3:  58                   pop ax
25D4:  cb                   retf 
