FUNC 65C3  size=73
65C3:  06                   push es
65C4:  57                   push di
65C5:  56                   push si
65C6:  50                   push ax
65C7:  1e                   push ds
65C8:  51                   push cx
65C9:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
65CC:  8ed8                 mov ds, ax
65CE:  b800a0               mov ax, 0xa000
65D1:  8ec0                 mov es, ax
65D3:  be8000               mov si, 0x80
65D6:  33ff                 xor di, di
65D8:  8a840000             mov al, byte ptr [si]
65DC:  3cbf                 cmp al, 0xbf
65DE:  761a                 jbe L0x65fa
65E0:  1cc0                 sbb al, 0xc0
65E2:  b400                 mov ah, 0
65E4:  8bc8                 mov cx, ax
65E6:  46                   inc si
65E7:  8a840000             mov al, byte ptr [si]
65EB:  268805               mov byte ptr es:[di], al
65EE:  47                   inc di
65EF:  e2fa                 loop L0x65eb
65F1:  46                   inc si
65F2:  81ff00fa             cmp di, 0xfa00
65F6:  730d                 jae L0x6605
65F8:  ebde                 jmp L0x65d8
65FA:  268805               mov byte ptr es:[di], al
65FD:  46                   inc si
65FE:  47                   inc di
65FF:  81ff00fa             cmp di, 0xfa00
6603:  72d3                 jb L0x65d8
6605:  59                   pop cx
6606:  1f                   pop ds
6607:  58                   pop ax
6608:  5e                   pop si
6609:  5f                   pop di
660A:  07                   pop es
660B:  cb                   retf 
