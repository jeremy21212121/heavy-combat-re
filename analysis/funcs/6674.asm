FUNC 6674  size=81
6674:  50                   push ax
6675:  51                   push cx
6676:  56                   push si
6677:  57                   push di
6678:  06                   push es
6679:  1e                   push ds
667A:  b800a0               mov ax, 0xa000
667D:  8ec0                 mov es, ax
667F:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6682:  8ed8                 mov ds, ax
6684:  a145fa               mov ax, word ptr [0xfa45]
6687:  83e007               and ax, 7
668A:  83f800               cmp ax, 0
668D:  7407                 je L0x6696
668F:  83f804               cmp ax, 4
6692:  7417                 je L0x66ab
6694:  eb28                 jmp L0x66be
6696:  be8002               mov si, 0x280
6699:  bf0000               mov di, 0
669C:  b92ce2               mov cx, 0xe22c
669F:  268a04               mov al, byte ptr es:[si]
66A2:  268805               mov byte ptr es:[di], al
66A5:  46                   inc si
66A6:  47                   inc di
66A7:  e2f6                 loop L0x669f
66A9:  eb13                 jmp L0x66be
66AB:  be2ce2               mov si, 0xe22c
66AE:  bface4               mov di, 0xe4ac
66B1:  b92ce2               mov cx, 0xe22c
66B4:  268a04               mov al, byte ptr es:[si]
66B7:  268805               mov byte ptr es:[di], al
66BA:  4e                   dec si
66BB:  4f                   dec di
66BC:  e2f6                 loop L0x66b4
66BE:  1f                   pop ds
66BF:  07                   pop es
66C0:  5f                   pop di
66C1:  5e                   pop si
66C2:  59                   pop cx
66C3:  58                   pop ax
66C4:  cb                   retf 
