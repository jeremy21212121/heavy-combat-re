FUNC 076C  size=70
076C:  50                   push ax
076D:  1e                   push ds
076E:  06                   push es
076F:  52                   push dx
0770:  56                   push si
0771:  51                   push cx
0772:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0775:  8ed8                 mov ds, ax
0777:  b800a0               mov ax, 0xa000
077A:  8ec0                 mov es, ax
077C:  8b3609fa             mov si, word ptr [0xfa09]
0780:  b90500               mov cx, 5
0783:  8b1607fa             mov dx, word ptr [0xfa07]
0787:  031607fa             add dx, word ptr [0xfa07]
078B:  e2fa                 loop L0x787
078D:  03f2                 add si, dx
078F:  b90500               mov cx, 5
0792:  a00bfa               mov al, byte ptr [0xfa0b]
0795:  268804               mov byte ptr es:[si], al
0798:  46                   inc si
0799:  e2fa                 loop L0x795
079B:  3c0f                 cmp al, 0xf
079D:  7507                 jne L0x7a6
079F:  c6060bfaaf           mov byte ptr [0xfa0b], 0xaf
07A4:  eb05                 jmp L0x7ab
07A6:  c6060bfa0f           mov byte ptr [0xfa0b], 0xf
07AB:  59                   pop cx
07AC:  5e                   pop si
07AD:  5a                   pop dx
07AE:  07                   pop es
07AF:  1f                   pop ds
07B0:  58                   pop ax
07B1:  cb                   retf 
