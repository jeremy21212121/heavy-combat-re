FUNC 08CA  size=966
08CA:  50                   push ax
08CB:  1e                   push ds
08CC:  51                   push cx
08CD:  56                   push si
08CE:  57                   push di
08CF:  06                   push es
08D0:  0fa0                 push fs
08D2:  55                   push bp
08D3:  53                   push bx
08D4:  52                   push dx
08D5:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
08D8:  8ed8                 mov ds, ax
08DA:  0e                   push cs
08DB:  e86dfe               call L0x74b
08DE:  0e                   push cs
08DF:  e82a5d               call L0x660c
08E2:  0e                   push cs
08E3:  e85f5b               call L0x6445
08E6:  be0200               mov si, 2
08E9:  ba3de7               mov dx, 0xe73d
08EC:  bf0000               mov di, 0
08EF:  0e                   push cs
08F0:  e8f45b               call L0x64e7
08F3:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
08F6:  8ed8                 mov ds, ax
08F8:  0e                   push cs
08F9:  e89d0c               call L0x1599
08FC:  0e                   push cs
08FD:  e85fff               call L0x85f
0900:  c7060efaed53         mov word ptr [0xfa0e], 0x53ed
0906:  0e                   push cs
0907:  e8fe0b               call L0x1508
090A:  bb0000               mov bx, 0
090D:  b400                 mov ah, 0
090F:  cd16                 int 0x16
0911:  80fc01               cmp ah, 1
0914:  0f846803             je L0xc80
0918:  80fc48               cmp ah, 0x48
091B:  7531                 jne L0x94e
091D:  0e                   push cs
091E:  e8373c               call L0x4558
0921:  83fb00               cmp bx, 0
0924:  7509                 jne L0x92f
0926:  bb0400               mov bx, 4
0929:  c7060efaeda8         mov word ptr [0xfa0e], 0xa8ed
092F:  812e0efa4015         sub word ptr [0xfa0e], 0x1540
0935:  83eb01               sub bx, 1
0938:  0e                   push cs
0939:  e8d05c               call L0x660c
093C:  0e                   push cs
093D:  e8055b               call L0x6445
0940:  0e                   push cs
0941:  e8550c               call L0x1599
0944:  0e                   push cs
0945:  e817ff               call L0x85f
0948:  0e                   push cs
0949:  e8bc0b               call L0x1508
094C:  ebbf                 jmp L0x90d
094E:  80fc50               cmp ah, 0x50
0951:  7533                 jne L0x986
0953:  0e                   push cs
0954:  e8013c               call L0x4558
0957:  83fb03               cmp bx, 3
095A:  750b                 jne L0x967
095C:  c7060efaed53         mov word ptr [0xfa0e], 0x53ed
0962:  bb0000               mov bx, 0
0965:  eb09                 jmp L0x970
0967:  81060efa4015         add word ptr [0xfa0e], 0x1540
096D:  83c301               add bx, 1
0970:  0e                   push cs
0971:  e8985c               call L0x660c
0974:  0e                   push cs
0975:  e8cd5a               call L0x6445
0978:  0e                   push cs
0979:  e81d0c               call L0x1599
097C:  0e                   push cs
097D:  e8dffe               call L0x85f
0980:  0e                   push cs
0981:  e8840b               call L0x1508
0984:  eb87                 jmp L0x90d
0986:  80fc1c               cmp ah, 0x1c
0989:  7582                 jne L0x90d
098B:  0e                   push cs
098C:  e823fe               call L0x7b2
098F:  891e05fa             mov word ptr [0xfa05], bx
0993:  be0000               mov si, 0
0996:  8bc3                 mov ax, bx
0998:  83f800               cmp ax, 0
099B:  7406                 je L0x9a3
099D:  83c617               add si, 0x17
09A0:  48                   dec ax
09A1:  ebf5                 jmp L0x998
09A3:  8ee6                 mov fs, si
09A5:  8bfe                 mov di, si
09A7:  b91700               mov cx, 0x17
09AA:  bd0000               mov bp, 0
09AD:  8a8592f9             mov al, byte ptr [di - 0x66e]
09B1:  3e8886eef9           mov byte ptr ds:[bp - 0x612], al
09B6:  47                   inc di
09B7:  45                   inc bp
09B8:  e2f3                 loop L0x9ad
09BA:  be1600               mov si, 0x16
09BD:  8a84eef9             mov al, byte ptr [si - 0x612]
09C1:  3c00                 cmp al, 0
09C3:  7508                 jne L0x9cd
09C5:  4e                   dec si
09C6:  83fe00               cmp si, 0
09C9:  75f2                 jne L0x9bd
09CB:  eb08                 jmp L0x9d5
09CD:  83fe16               cmp si, 0x16
09D0:  7403                 je L0x9d5
09D2:  83c601               add si, 1
09D5:  893607fa             mov word ptr [0xfa07], si
09D9:  90                   nop 
09DA:  0e                   push cs
09DB:  e88efd               call L0x76c
09DE:  b401                 mov ah, 1
09E0:  cd16                 int 0x16
09E2:  7508                 jne L0x9ec
09E4:  b2c8                 mov dl, 0xc8
09E6:  0e                   push cs
09E7:  e8525c               call L0x663c
09EA:  ebee                 jmp L0x9da
09EC:  90                   nop 
09ED:  b400                 mov ah, 0
09EF:  cd16                 int 0x16
09F1:  80fc01               cmp ah, 1
09F4:  7518                 jne L0xa0e
09F6:  8ce7                 mov di, fs
09F8:  b91700               mov cx, 0x17
09FB:  bd0000               mov bp, 0
09FE:  3e8a86eef9           mov al, byte ptr ds:[bp - 0x612]
0A03:  888592f9             mov byte ptr [di - 0x66e], al
0A07:  47                   inc di
0A08:  45                   inc bp
0A09:  e2f3                 loop L0x9fe
0A0B:  e97202               jmp L0xc80
0A0E:  80fc0e               cmp ah, 0xe
0A11:  754b                 jne L0xa5e
0A13:  833e07fa00           cmp word ptr [0xfa07], 0
0A18:  74c0                 je L0x9da
0A1A:  833e07fa16           cmp word ptr [0xfa07], 0x16
0A1F:  7516                 jne L0xa37
0A21:  8ce6                 mov si, fs
0A23:  033607fa             add si, word ptr [0xfa07]
0A27:  8a8492f9             mov al, byte ptr [si - 0x66e]
0A2B:  3c00                 cmp al, 0
0A2D:  7408                 je L0xa37
0A2F:  b000                 mov al, 0
0A31:  888492f9             mov byte ptr [si - 0x66e], al
0A35:  eb10                 jmp L0xa47
0A37:  ff0e07fa             dec word ptr [0xfa07]
0A3B:  b000                 mov al, 0
0A3D:  8ce6                 mov si, fs
0A3F:  033607fa             add si, word ptr [0xfa07]
0A43:  888492f9             mov byte ptr [si - 0x66e], al
0A47:  0e                   push cs
0A48:  e8c15b               call L0x660c
0A4B:  0e                   push cs
0A4C:  e8f659               call L0x6445
0A4F:  0e                   push cs
0A50:  e8460b               call L0x1599
0A53:  0e                   push cs
0A54:  e808fe               call L0x85f
0A57:  0e                   push cs
0A58:  e8ad0a               call L0x1508
0A5B:  e97cff               jmp L0x9da
0A5E:  80fc39               cmp ah, 0x39
0A61:  750f                 jne L0xa72
0A63:  833e07fa16           cmp word ptr [0xfa07], 0x16
0A68:  0f846eff             je L0x9da
0A6C:  ff0607fa             inc word ptr [0xfa07]
0A70:  ebd5                 jmp L0xa47
0A72:  be0000               mov si, 0
0A75:  b101                 mov cl, 1
0A77:  8a8478f9             mov al, byte ptr [si - 0x688]
0A7B:  38c4                 cmp ah, al
0A7D:  740a                 je L0xa89
0A7F:  fec1                 inc cl
0A81:  46                   inc si
0A82:  83fe1b               cmp si, 0x1b
0A85:  7419                 je L0xaa0
0A87:  ebee                 jmp L0xa77
0A89:  8ce6                 mov si, fs
0A8B:  033607fa             add si, word ptr [0xfa07]
0A8F:  888c92f9             mov byte ptr [si - 0x66e], cl
0A93:  833e07fa16           cmp word ptr [0xfa07], 0x16
0A98:  74ad                 je L0xa47
0A9A:  ff0607fa             inc word ptr [0xfa07]
0A9E:  eba7                 jmp L0xa47
0AA0:  80fc1c               cmp ah, 0x1c
0AA3:  0f8533ff             jne L0x9da
0AA7:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0AAA:  8ed8                 mov ds, ax
0AAC:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0AAF:  8ec0                 mov es, ax
0AB1:  bf0000               mov di, 0
0AB4:  be0000               mov si, 0
0AB7:  a105fa               mov ax, word ptr [0xfa05]
0ABA:  83f800               cmp ax, 0
0ABD:  7406                 je L0xac5
0ABF:  83c717               add di, 0x17
0AC2:  48                   dec ax
0AC3:  ebf5                 jmp L0xaba
0AC5:  b91700               mov cx, 0x17
0AC8:  8a8592f9             mov al, byte ptr [di - 0x66e]
0ACC:  268804               mov byte ptr es:[si], al
0ACF:  47                   inc di
0AD0:  46                   inc si
0AD1:  e2f5                 loop L0xac8
0AD3:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
0AD6:  8ed8                 mov ds, ax
0AD8:  bf0000               mov di, 0
0ADB:  b94400               mov cx, 0x44
0ADE:  8b85a8ad             mov ax, word ptr [di - 0x5258]
0AE2:  268904               mov word ptr es:[si], ax
0AE5:  83c602               add si, 2
0AE8:  83c702               add di, 2
0AEB:  e2f1                 loop L0xade
0AED:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
0AF0:  8ed8                 mov ds, ax
0AF2:  bf0000               mov di, 0
0AF5:  b93e00               mov cx, 0x3e
0AF8:  8b851cf6             mov ax, word ptr [di - 0x9e4]
0AFC:  268904               mov word ptr es:[si], ax
0AFF:  83c602               add si, 2
0B02:  83c702               add di, 2
0B05:  e2f1                 loop L0xaf8
0B07:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0B0A:  8ed8                 mov ds, ax
0B0C:  bf0000               mov di, 0
0B0F:  b91d00               mov cx, 0x1d
0B12:  8b851cfa             mov ax, word ptr [di - 0x5e4]
0B16:  268904               mov word ptr es:[si], ax
0B19:  83c602               add si, 2
0B1C:  83c702               add di, 2
0B1F:  e2f1                 loop L0xb12
0B21:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
0B24:  8ed8                 mov ds, ax
0B26:  833e9ff500           cmp word ptr [0xf59f], 0
0B2B:  742a                 je L0xb57
0B2D:  b80100               mov ax, 1
0B30:  268904               mov word ptr es:[si], ax
0B33:  83c602               add si, 2
0B36:  a1edf4               mov ax, word ptr [0xf4ed]
0B39:  268904               mov word ptr es:[si], ax
0B3C:  83c602               add si, 2
0B3F:  bf0000               mov di, 0
0B42:  b90a00               mov cx, 0xa
0B45:  8b859df5             mov ax, word ptr [di - 0xa63]
0B49:  268904               mov word ptr es:[si], ax
0B4C:  83c602               add si, 2
0B4F:  83c702               add di, 2
0B52:  e2f1                 loop L0xb45
0B54:  e9fc00               jmp L0xc53
0B57:  833e9df500           cmp word ptr [0xf59d], 0
0B5C:  7402                 je L0xb60
0B5E:  ebcd                 jmp L0xb2d
0B60:  833eebf500           cmp word ptr [0xf5eb], 0
0B65:  7431                 je L0xb98
0B67:  b80200               mov ax, 2
0B6A:  268904               mov word ptr es:[si], ax
0B6D:  83c602               add si, 2
0B70:  a1edf4               mov ax, word ptr [0xf4ed]
0B73:  268904               mov word ptr es:[si], ax
0B76:  83c602               add si, 2
0B79:  bf0000               mov di, 0
0B7C:  b91c00               mov cx, 0x1c
0B7F:  8b85bdf5             mov ax, word ptr [di - 0xa43]
0B83:  268904               mov word ptr es:[si], ax
0B86:  83c602               add si, 2
0B89:  83c702               add di, 2
0B8C:  e2f1                 loop L0xb7f
0B8E:  a0f5f5               mov al, byte ptr [0xf5f5]
0B91:  268804               mov byte ptr es:[si], al
0B94:  46                   inc si
0B95:  e9bb00               jmp L0xc53
0B98:  833eedf500           cmp word ptr [0xf5ed], 0
0B9D:  7402                 je L0xba1
0B9F:  ebc6                 jmp L0xb67
0BA1:  833e31f500           cmp word ptr [0xf531], 0
0BA6:  742a                 je L0xbd2
0BA8:  b80300               mov ax, 3
0BAB:  268904               mov word ptr es:[si], ax
0BAE:  83c602               add si, 2
0BB1:  a1edf4               mov ax, word ptr [0xf4ed]
0BB4:  268904               mov word ptr es:[si], ax
0BB7:  83c602               add si, 2
0BBA:  bf0000               mov di, 0
0BBD:  b90b00               mov cx, 0xb
0BC0:  8b8525f5             mov ax, word ptr [di - 0xadb]
0BC4:  268904               mov word ptr es:[si], ax
0BC7:  83c602               add si, 2
0BCA:  83c702               add di, 2
0BCD:  e2f1                 loop L0xbc0
0BCF:  e98100               jmp L0xc53
0BD2:  833e33f500           cmp word ptr [0xf533], 0
0BD7:  7402                 je L0xbdb
0BD9:  ebcd                 jmp L0xba8
0BDB:  833e83f500           cmp word ptr [0xf583], 0
0BE0:  7429                 je L0xc0b
0BE2:  b80400               mov ax, 4
0BE5:  268904               mov word ptr es:[si], ax
0BE8:  83c602               add si, 2
0BEB:  a1edf4               mov ax, word ptr [0xf4ed]
0BEE:  268904               mov word ptr es:[si], ax
0BF1:  83c602               add si, 2
0BF4:  bf0000               mov di, 0
0BF7:  b90600               mov cx, 6
0BFA:  8b8581f5             mov ax, word ptr [di - 0xa7f]
0BFE:  268904               mov word ptr es:[si], ax
0C01:  83c602               add si, 2
0C04:  83c702               add di, 2
0C07:  e2f1                 loop L0xbfa
0C09:  eb48                 jmp L0xc53
0C0B:  833e85f500           cmp word ptr [0xf585], 0
0C10:  7402                 je L0xc14
0C12:  ebce                 jmp L0xbe2
0C14:  833e7bf500           cmp word ptr [0xf57b], 0
0C19:  7429                 je L0xc44
0C1B:  b80500               mov ax, 5
0C1E:  268904               mov word ptr es:[si], ax
0C21:  83c602               add si, 2
0C24:  a1edf4               mov ax, word ptr [0xf4ed]
0C27:  268904               mov word ptr es:[si], ax
0C2A:  83c602               add si, 2
0C2D:  bf0000               mov di, 0
0C30:  b90d00               mov cx, 0xd
0C33:  8b8567f5             mov ax, word ptr [di - 0xa99]
0C37:  268904               mov word ptr es:[si], ax
0C3A:  83c602               add si, 2
0C3D:  83c702               add di, 2
0C40:  e2f1                 loop L0xc33
0C42:  eb0f                 jmp L0xc53
0C44:  833e79f500           cmp word ptr [0xf579], 0
0C49:  7402                 je L0xc4d
0C4B:  ebce                 jmp L0xc1b
0C4D:  b80000               mov ax, 0
0C50:  268904               mov word ptr es:[si], ax
0C53:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0C56:  8ed8                 mov ds, ax
0C58:  ba84f8               mov dx, 0xf884
0C5B:  8b1e05fa             mov bx, word ptr [0xfa05]
0C5F:  83fb00               cmp bx, 0
0C62:  7406                 je L0xc6a
0C64:  83c20a               add dx, 0xa
0C67:  4b                   dec bx
0C68:  ebf5                 jmp L0xc5f
0C6A:  33c9                 xor cx, cx
0C6C:  b43c                 mov ah, 0x3c
0C6E:  cd21                 int 0x21
0C70:  93                   xchg bx, ax
0C71:  b99001               mov cx, 0x190
0C74:  ba0000               mov dx, 0
0C77:  b440                 mov ah, 0x40
0C79:  cd21                 int 0x21
0C7B:  b43e                 mov ah, 0x3e
0C7D:  cd21                 int 0x21
0C7F:  90                   nop 
0C80:  0e                   push cs
0C81:  e8a8fa               call L0x72c
0C84:  5a                   pop dx
0C85:  5b                   pop bx
0C86:  5d                   pop bp
0C87:  0fa1                 pop fs
0C89:  07                   pop es
0C8A:  5f                   pop di
0C8B:  5e                   pop si
0C8C:  59                   pop cx
0C8D:  1f                   pop ds
0C8E:  58                   pop ax
0C8F:  cb                   retf 
