FUNC 64E7  size=56
64E7:  50                   push ax
64E8:  53                   push bx
64E9:  51                   push cx
64EA:  57                   push di
64EB:  52                   push dx
64EC:  56                   push si
64ED:  b8003d               mov ax, 0x3d00
64F0:  cd21                 int 0x21
64F2:  50                   push ax
64F3:  8bd8                 mov bx, ax
64F5:  33c9                 xor cx, cx
64F7:  33d2                 xor dx, dx
64F9:  b80242               mov ax, 0x4202
64FC:  cd21                 int 0x21
64FE:  8be8                 mov bp, ax
6500:  33c9                 xor cx, cx
6502:  8bd6                 mov dx, si
6504:  b80042               mov ax, 0x4200
6507:  cd21                 int 0x21
6509:  8bd7                 mov dx, di
650B:  8bcd                 mov cx, bp
650D:  b43f                 mov ah, 0x3f
650F:  cd21                 int 0x21
6511:  58                   pop ax
6512:  93                   xchg bx, ax
6513:  b8003e               mov ax, 0x3e00
6516:  cd21                 int 0x21
6518:  5e                   pop si
6519:  5a                   pop dx
651A:  5f                   pop di
651B:  59                   pop cx
651C:  5b                   pop bx
651D:  58                   pop ax
651E:  cb                   retf 
