FUNC 657A  size=73
657A:  06                   push es
657B:  57                   push di
657C:  56                   push si
657D:  50                   push ax
657E:  1e                   push ds
657F:  51                   push cx
6580:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6583:  8ed8                 mov ds, ax
6585:  b8c535               mov ax, 0x35c5  ; RELOC (seg += load_seg)
6588:  8ec0                 mov es, ax
658A:  be8000               mov si, 0x80
658D:  33ff                 xor di, di
658F:  8a840000             mov al, byte ptr [si]
6593:  3cbf                 cmp al, 0xbf
6595:  761a                 jbe L0x65b1
6597:  1cc0                 sbb al, 0xc0
6599:  b400                 mov ah, 0
659B:  8bc8                 mov cx, ax
659D:  46                   inc si
659E:  8a840000             mov al, byte ptr [si]
65A2:  268805               mov byte ptr es:[di], al
65A5:  47                   inc di
65A6:  e2fa                 loop L0x65a2
65A8:  46                   inc si
65A9:  81ff00fa             cmp di, 0xfa00
65AD:  730d                 jae L0x65bc
65AF:  ebde                 jmp L0x658f
65B1:  268805               mov byte ptr es:[di], al
65B4:  46                   inc si
65B5:  47                   inc di
65B6:  81ff00fa             cmp di, 0xfa00
65BA:  72d3                 jb L0x658f
65BC:  59                   pop cx
65BD:  1f                   pop ds
65BE:  58                   pop ax
65BF:  5e                   pop si
65C0:  5f                   pop di
65C1:  07                   pop es
65C2:  cb                   retf 
