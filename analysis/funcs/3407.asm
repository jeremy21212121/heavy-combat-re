FUNC 3407  size=38
3407:  50                   push ax
3408:  1e                   push ds
3409:  53                   push bx
340A:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
340D:  8ed8                 mov ds, ax
340F:  bb0000               mov bx, 0
3412:  a1f1f5               mov ax, word ptr [0xf5f1]
3415:  83f800               cmp ax, 0
3418:  7407                 je L0x3421
341A:  81c34001             add bx, 0x140
341E:  48                   dec ax
341F:  ebf4                 jmp L0x3415
3421:  031eeff5             add bx, word ptr [0xf5ef]
3425:  891ef3f5             mov word ptr [0xf5f3], bx
3429:  5b                   pop bx
342A:  1f                   pop ds
342B:  58                   pop ax
342C:  cb                   retf 
