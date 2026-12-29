FUNC 1C62  size=145
1C62:  50                   push ax
1C63:  51                   push cx
1C64:  57                   push di
1C65:  06                   push es
1C66:  55                   push bp
1C67:  52                   push dx
1C68:  53                   push bx
1C69:  1e                   push ds
1C6A:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
1C6D:  8ed8                 mov ds, ax
1C6F:  b8c535               mov ax, 0x35c5  ; RELOC (seg += load_seg)
1C72:  8ec0                 mov es, ax
1C74:  8b3e8ff5             mov di, word ptr [0xf58f]
1C78:  8b368df5             mov si, word ptr [0xf58d]
1C7C:  33c9                 xor cx, cx
1C7E:  bd7206               mov bp, 0x672
1C81:  b232                 mov dl, 0x32
1C83:  8a842887             mov al, byte ptr [si - 0x78d8]
1C87:  46                   inc si
1C88:  3cfe                 cmp al, 0xfe
1C8A:  7526                 jne L0x1cb2
1C8C:  8a8c2887             mov cl, byte ptr [si - 0x78d8]
1C90:  46                   inc si
1C91:  8a842887             mov al, byte ptr [si - 0x78d8]
1C95:  46                   inc si
1C96:  3cff                 cmp al, 0xff
1C98:  7535                 jne L0x1ccf
1C9A:  47                   inc di
1C9B:  4d                   dec bp
1C9C:  feca                 dec dl
1C9E:  80fa00               cmp dl, 0
1CA1:  7506                 jne L0x1ca9
1CA3:  b232                 mov dl, 0x32
1CA5:  81c70e01             add di, 0x10e
1CA9:  83fd00               cmp bp, 0
1CAC:  743c                 je L0x1cea
1CAE:  e2ea                 loop L0x1c9a
1CB0:  ebd1                 jmp L0x1c83
1CB2:  3cff                 cmp al, 0xff
1CB4:  7403                 je L0x1cb9
1CB6:  268805               mov byte ptr es:[di], al
1CB9:  47                   inc di
1CBA:  4d                   dec bp
1CBB:  feca                 dec dl
1CBD:  80fa00               cmp dl, 0
1CC0:  7506                 jne L0x1cc8
1CC2:  b232                 mov dl, 0x32
1CC4:  81c70e01             add di, 0x10e
1CC8:  83fd00               cmp bp, 0
1CCB:  75b6                 jne L0x1c83
1CCD:  eb1b                 jmp L0x1cea
1CCF:  268805               mov byte ptr es:[di], al
1CD2:  47                   inc di
1CD3:  4d                   dec bp
1CD4:  feca                 dec dl
1CD6:  80fa00               cmp dl, 0
1CD9:  7506                 jne L0x1ce1
1CDB:  b232                 mov dl, 0x32
1CDD:  81c70e01             add di, 0x10e
1CE1:  83fd00               cmp bp, 0
1CE4:  7404                 je L0x1cea
1CE6:  e2e7                 loop L0x1ccf
1CE8:  eb99                 jmp L0x1c83
1CEA:  1f                   pop ds
1CEB:  5b                   pop bx
1CEC:  5a                   pop dx
1CED:  5d                   pop bp
1CEE:  07                   pop es
1CEF:  5f                   pop di
1CF0:  59                   pop cx
1CF1:  58                   pop ax
1CF2:  cb                   retf 
