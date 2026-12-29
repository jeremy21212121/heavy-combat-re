FUNC 3884  size=134
3884:  50                   push ax
3885:  1e                   push ds
3886:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3889:  8ed8                 mov ds, ax
388B:  833e16ae00           cmp word ptr [0xae16], 0
3890:  750e                 jne L0x38a0
3892:  a170ad               mov ax, word ptr [0xad70]
3895:  a3ecad               mov word ptr [0xadec], ax
3898:  a120ae               mov ax, word ptr [0xae20]
389B:  a3eead               mov word ptr [0xadee], ax
389E:  eb67                 jmp L0x3907
38A0:  833e16ae01           cmp word ptr [0xae16], 1
38A5:  750e                 jne L0x38b5
38A7:  a172ad               mov ax, word ptr [0xad72]
38AA:  a3ecad               mov word ptr [0xadec], ax
38AD:  a122ae               mov ax, word ptr [0xae22]
38B0:  a3eead               mov word ptr [0xadee], ax
38B3:  eb52                 jmp L0x3907
38B5:  833e16ae02           cmp word ptr [0xae16], 2
38BA:  750e                 jne L0x38ca
38BC:  a174ad               mov ax, word ptr [0xad74]
38BF:  a3ecad               mov word ptr [0xadec], ax
38C2:  a124ae               mov ax, word ptr [0xae24]
38C5:  a3eead               mov word ptr [0xadee], ax
38C8:  eb3d                 jmp L0x3907
38CA:  833e16ae03           cmp word ptr [0xae16], 3
38CF:  750e                 jne L0x38df
38D1:  a184ad               mov ax, word ptr [0xad84]
38D4:  a3ecad               mov word ptr [0xadec], ax
38D7:  a126ae               mov ax, word ptr [0xae26]
38DA:  a3eead               mov word ptr [0xadee], ax
38DD:  eb28                 jmp L0x3907
38DF:  833e16ae04           cmp word ptr [0xae16], 4
38E4:  750e                 jne L0x38f4
38E6:  a190ad               mov ax, word ptr [0xad90]
38E9:  a3ecad               mov word ptr [0xadec], ax
38EC:  a128ae               mov ax, word ptr [0xae28]
38EF:  a3eead               mov word ptr [0xadee], ax
38F2:  eb13                 jmp L0x3907
38F4:  833e16ae05           cmp word ptr [0xae16], 5
38F9:  750c                 jne L0x3907
38FB:  a180ad               mov ax, word ptr [0xad80]
38FE:  a3ecad               mov word ptr [0xadec], ax
3901:  b80100               mov ax, 1
3904:  a3eead               mov word ptr [0xadee], ax
3907:  1f                   pop ds
3908:  58                   pop ax
3909:  cb                   retf 
