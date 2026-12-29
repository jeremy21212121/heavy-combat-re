FUNC 07D2  size=141
07D2:  50                   push ax
07D3:  51                   push cx
07D4:  57                   push di
07D5:  06                   push es
07D6:  55                   push bp
07D7:  52                   push dx
07D8:  56                   push si
07D9:  53                   push bx
07DA:  1e                   push ds
07DB:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
07DE:  8ed8                 mov ds, ax
07E0:  b800a0               mov ax, 0xa000
07E3:  8ec0                 mov es, ax
07E5:  8bf2                 mov si, dx
07E7:  33c9                 xor cx, cx
07E9:  bdf401               mov bp, 0x1f4
07EC:  b232                 mov dl, 0x32
07EE:  8a8430f2             mov al, byte ptr [si - 0xdd0]
07F2:  46                   inc si
07F3:  3cfe                 cmp al, 0xfe
07F5:  7526                 jne L0x81d
07F7:  8a8c30f2             mov cl, byte ptr [si - 0xdd0]
07FB:  46                   inc si
07FC:  8a8430f2             mov al, byte ptr [si - 0xdd0]
0800:  46                   inc si
0801:  3cff                 cmp al, 0xff
0803:  7535                 jne L0x83a
0805:  47                   inc di
0806:  4d                   dec bp
0807:  feca                 dec dl
0809:  80fa00               cmp dl, 0
080C:  7506                 jne L0x814
080E:  b232                 mov dl, 0x32
0810:  81c70e01             add di, 0x10e
0814:  83fd00               cmp bp, 0
0817:  743c                 je L0x855
0819:  e2ea                 loop L0x805
081B:  ebd1                 jmp L0x7ee
081D:  3cff                 cmp al, 0xff
081F:  7403                 je L0x824
0821:  268805               mov byte ptr es:[di], al
0824:  47                   inc di
0825:  4d                   dec bp
0826:  feca                 dec dl
0828:  80fa00               cmp dl, 0
082B:  7506                 jne L0x833
082D:  b232                 mov dl, 0x32
082F:  81c70e01             add di, 0x10e
0833:  83fd00               cmp bp, 0
0836:  75b6                 jne L0x7ee
0838:  eb1b                 jmp L0x855
083A:  268805               mov byte ptr es:[di], al
083D:  47                   inc di
083E:  4d                   dec bp
083F:  feca                 dec dl
0841:  80fa00               cmp dl, 0
0844:  7506                 jne L0x84c
0846:  b232                 mov dl, 0x32
0848:  81c70e01             add di, 0x10e
084C:  83fd00               cmp bp, 0
084F:  7404                 je L0x855
0851:  e2e7                 loop L0x83a
0853:  eb99                 jmp L0x7ee
0855:  1f                   pop ds
0856:  5b                   pop bx
0857:  5e                   pop si
0858:  5a                   pop dx
0859:  5d                   pop bp
085A:  07                   pop es
085B:  5f                   pop di
085C:  59                   pop cx
085D:  58                   pop ax
085E:  cb                   retf 
