FUNC 085F  size=107
085F:  50                   push ax
0860:  06                   push es
0861:  1e                   push ds
0862:  56                   push si
0863:  57                   push di
0864:  52                   push dx
0865:  55                   push bp
0866:  51                   push cx
0867:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
086A:  8ed8                 mov ds, ax
086C:  b800a0               mov ax, 0xa000
086F:  8ec0                 mov es, ax
0871:  bfdb61               mov di, 0x61db
0874:  b400                 mov ah, 0
0876:  be0000               mov si, 0
0879:  b91700               mov cx, 0x17
087C:  bd0000               mov bp, 0
087F:  8a8492f9             mov al, byte ptr [si - 0x66e]
0883:  46                   inc si
0884:  3c00                 cmp al, 0
0886:  7416                 je L0x89e
0888:  fec8                 dec al
088A:  3e8b9661fa           mov dx, word ptr ds:[bp - 0x59f]
088F:  3c00                 cmp al, 0
0891:  7407                 je L0x89a
0893:  83c502               add bp, 2
0896:  fec8                 dec al
0898:  ebf0                 jmp L0x88a
089A:  0e                   push cs
089B:  e834ff               call L0x7d2
089E:  83c706               add di, 6
08A1:  e2d9                 loop L0x87c
08A3:  fec4                 inc ah
08A5:  80fc04               cmp ah, 4
08A8:  7417                 je L0x8c1
08AA:  8acc                 mov cl, ah
08AC:  bfdb61               mov di, 0x61db
08AF:  80f900               cmp cl, 0
08B2:  7408                 je L0x8bc
08B4:  81c74015             add di, 0x1540
08B8:  fec9                 dec cl
08BA:  ebf3                 jmp L0x8af
08BC:  b91700               mov cx, 0x17
08BF:  ebbb                 jmp L0x87c
08C1:  59                   pop cx
08C2:  5d                   pop bp
08C3:  5a                   pop dx
08C4:  5f                   pop di
08C5:  5e                   pop si
08C6:  1f                   pop ds
08C7:  07                   pop es
08C8:  58                   pop ax
08C9:  cb                   retf 
