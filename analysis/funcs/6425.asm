FUNC 6425  size=25
6425:  50                   push ax
6426:  52                   push dx
6427:  56                   push si
6428:  9c                   pushf 
6429:  fc                   cld 
642A:  8bf2                 mov si, dx
642C:  ac                   lodsb al, byte ptr [si]
642D:  0ac0                 or al, al
642F:  7408                 je L0x6439
6431:  8ad0                 mov dl, al
6433:  0e                   push cs
6434:  e80700               call L0x643e
6437:  ebf3                 jmp L0x642c
6439:  9d                   popf 
643A:  5e                   pop si
643B:  5a                   pop dx
643C:  58                   pop ax
643D:  cb                   retf 
