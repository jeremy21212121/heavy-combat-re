FUNC 6492  size=27
6492:  50                   push ax
6493:  57                   push di
6494:  06                   push es
6495:  b800a0               mov ax, 0xa000
6498:  8ec0                 mov es, ax
649A:  33ff                 xor di, di
649C:  33c0                 xor ax, ax
649E:  268905               mov word ptr es:[di], ax
64A1:  47                   inc di
64A2:  47                   inc di
64A3:  81ff00fa             cmp di, 0xfa00
64A7:  76f5                 jbe L0x649e
64A9:  07                   pop es
64AA:  5f                   pop di
64AB:  58                   pop ax
64AC:  cb                   retf 
