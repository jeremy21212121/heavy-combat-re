FUNC 3EE8  size=137
3EE8:  50                   push ax
3EE9:  51                   push cx
3EEA:  57                   push di
3EEB:  06                   push es
3EEC:  55                   push bp
3EED:  52                   push dx
3EEE:  53                   push bx
3EEF:  1e                   push ds
3EF0:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3EF3:  8ed8                 mov ds, ax
3EF5:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
3EF8:  8ec0                 mov es, ax
3EFA:  33c9                 xor cx, cx
3EFC:  bd7206               mov bp, 0x672
3EFF:  b232                 mov dl, 0x32
3F01:  8a840000             mov al, byte ptr [si]
3F05:  46                   inc si
3F06:  3cfe                 cmp al, 0xfe
3F08:  7526                 jne L0x3f30
3F0A:  8a8c0000             mov cl, byte ptr [si]
3F0E:  46                   inc si
3F0F:  8a840000             mov al, byte ptr [si]
3F13:  46                   inc si
3F14:  3cff                 cmp al, 0xff
3F16:  7535                 jne L0x3f4d
3F18:  47                   inc di
3F19:  4d                   dec bp
3F1A:  feca                 dec dl
3F1C:  80fa00               cmp dl, 0
3F1F:  7506                 jne L0x3f27
3F21:  b232                 mov dl, 0x32
3F23:  81c70e01             add di, 0x10e
3F27:  83fd00               cmp bp, 0
3F2A:  743c                 je L0x3f68
3F2C:  e2ea                 loop L0x3f18
3F2E:  ebd1                 jmp L0x3f01
3F30:  3cff                 cmp al, 0xff
3F32:  7403                 je L0x3f37
3F34:  268805               mov byte ptr es:[di], al
3F37:  47                   inc di
3F38:  4d                   dec bp
3F39:  feca                 dec dl
3F3B:  80fa00               cmp dl, 0
3F3E:  7506                 jne L0x3f46
3F40:  b232                 mov dl, 0x32
3F42:  81c70e01             add di, 0x10e
3F46:  83fd00               cmp bp, 0
3F49:  75b6                 jne L0x3f01
3F4B:  eb1b                 jmp L0x3f68
3F4D:  268805               mov byte ptr es:[di], al
3F50:  47                   inc di
3F51:  4d                   dec bp
3F52:  feca                 dec dl
3F54:  80fa00               cmp dl, 0
3F57:  7506                 jne L0x3f5f
3F59:  b232                 mov dl, 0x32
3F5B:  81c70e01             add di, 0x10e
3F5F:  83fd00               cmp bp, 0
3F62:  7404                 je L0x3f68
3F64:  e2e7                 loop L0x3f4d
3F66:  eb99                 jmp L0x3f01
3F68:  1f                   pop ds
3F69:  5b                   pop bx
3F6A:  5a                   pop dx
3F6B:  5d                   pop bp
3F6C:  07                   pop es
3F6D:  5f                   pop di
3F6E:  59                   pop cx
3F6F:  58                   pop ax
3F70:  cb                   retf 
