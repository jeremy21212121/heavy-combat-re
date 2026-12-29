FUNC 64D0  size=23
64D0:  50                   push ax
64D1:  53                   push bx
64D2:  51                   push cx
64D3:  52                   push dx
64D4:  33c0                 xor ax, ax
64D6:  33c9                 xor cx, cx
64D8:  b618                 mov dh, 0x18
64DA:  b24f                 mov dl, 0x4f
64DC:  b707                 mov bh, 7
64DE:  b406                 mov ah, 6
64E0:  cd10                 int 0x10
64E2:  5a                   pop dx
64E3:  59                   pop cx
64E4:  5b                   pop bx
64E5:  58                   pop ax
64E6:  cb                   retf 
