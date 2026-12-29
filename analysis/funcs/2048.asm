FUNC 2048  size=207
2048:  50                   push ax
2049:  53                   push bx
204A:  56                   push si
204B:  51                   push cx
204C:  1e                   push ds
204D:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
2050:  8ed8                 mov ds, ax
2052:  8b0e4ffa             mov cx, word ptr [0xfa4f]
2056:  833e14fa00           cmp word ptr [0xfa14], 0
205B:  7505                 jne L0x2062
205D:  b91e00               mov cx, 0x1e
2060:  eb0a                 jmp L0x206c
2062:  803ee0fa00           cmp byte ptr [0xfae0], 0
2067:  7503                 jne L0x206c
2069:  83e10f               and cx, 0xf
206C:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
206F:  8ed8                 mov ds, ax
2071:  b8c800               mov ax, 0xc8
2074:  8b1e90f6             mov bx, word ptr [0xf690]
2078:  83fb00               cmp bx, 0
207B:  7406                 je L0x2083
207D:  4b                   dec bx
207E:  83c064               add ax, 0x64
2081:  ebf5                 jmp L0x2078
2083:  a323f5               mov word ptr [0xf523], ax
2086:  0e                   push cs
2087:  e8ca45               call L0x6654
208A:  83e30f               and bx, 0xf
208D:  b400                 mov ah, 0
208F:  83f91e               cmp cx, 0x1e
2092:  7224                 jb L0x20b8
2094:  8a870ff5             mov al, byte ptr [bx - 0xaf1]
2098:  8bcb                 mov cx, bx
209A:  8bd8                 mov bx, ax
209C:  a11ff5               mov ax, word ptr [0xf51f]
209F:  3bc3                 cmp ax, bx
20A1:  7546                 jne L0x20e9
20A3:  8bd9                 mov bx, cx
20A5:  43                   inc bx
20A6:  83fb0f               cmp bx, 0xf
20A9:  7605                 jbe L0x20b0
20AB:  bb0000               mov bx, 0
20AE:  b400                 mov ah, 0
20B0:  8a870ff5             mov al, byte ptr [bx - 0xaf1]
20B4:  8bd8                 mov bx, ax
20B6:  eb31                 jmp L0x20e9
20B8:  83f914               cmp cx, 0x14
20BB:  7224                 jb L0x20e1
20BD:  8a87fff4             mov al, byte ptr [bx - 0xb01]
20C1:  8bcb                 mov cx, bx
20C3:  8bd8                 mov bx, ax
20C5:  a11ff5               mov ax, word ptr [0xf51f]
20C8:  3bc3                 cmp ax, bx
20CA:  751d                 jne L0x20e9
20CC:  8bd9                 mov bx, cx
20CE:  43                   inc bx
20CF:  83fb0f               cmp bx, 0xf
20D2:  7605                 jbe L0x20d9
20D4:  bb0000               mov bx, 0
20D7:  b400                 mov ah, 0
20D9:  8a87fff4             mov al, byte ptr [bx - 0xb01]
20DD:  8bd8                 mov bx, ax
20DF:  eb08                 jmp L0x20e9
20E1:  8a87eff4             mov al, byte ptr [bx - 0xb11]
20E5:  8bd8                 mov bx, ax
20E7:  eb00                 jmp L0x20e9
20E9:  891e1ff5             mov word ptr [0xf51f], bx
20ED:  891eedf4             mov word ptr [0xf4ed], bx
20F1:  83fb01               cmp bx, 1
20F4:  7708                 ja L0x20fe
20F6:  a123f5               mov ax, word ptr [0xf523]
20F9:  a39df5               mov word ptr [0xf59d], ax
20FC:  eb13                 jmp L0x2111
20FE:  83fb04               cmp bx, 4
2101:  7508                 jne L0x210b
2103:  a123f5               mov ax, word ptr [0xf523]
2106:  a333f5               mov word ptr [0xf533], ax
2109:  eb06                 jmp L0x2111
210B:  a123f5               mov ax, word ptr [0xf523]
210E:  a3edf5               mov word ptr [0xf5ed], ax
2111:  1f                   pop ds
2112:  59                   pop cx
2113:  5e                   pop si
2114:  5b                   pop bx
2115:  58                   pop ax
2116:  cb                   retf 
