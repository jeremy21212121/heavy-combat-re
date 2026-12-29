FUNC 5C4B  size=137
5C4B:  50                   push ax
5C4C:  51                   push cx
5C4D:  57                   push di
5C4E:  06                   push es
5C4F:  55                   push bp
5C50:  52                   push dx
5C51:  53                   push bx
5C52:  1e                   push ds
5C53:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
5C56:  8ed8                 mov ds, ax
5C58:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
5C5B:  8ec0                 mov es, ax
5C5D:  33c9                 xor cx, cx
5C5F:  bd7206               mov bp, 0x672
5C62:  b232                 mov dl, 0x32
5C64:  8a840000             mov al, byte ptr [si]
5C68:  46                   inc si
5C69:  3cfe                 cmp al, 0xfe
5C6B:  7526                 jne L0x5c93
5C6D:  8a8c0000             mov cl, byte ptr [si]
5C71:  46                   inc si
5C72:  8a840000             mov al, byte ptr [si]
5C76:  46                   inc si
5C77:  3cff                 cmp al, 0xff
5C79:  7535                 jne L0x5cb0
5C7B:  47                   inc di
5C7C:  4d                   dec bp
5C7D:  feca                 dec dl
5C7F:  80fa00               cmp dl, 0
5C82:  7506                 jne L0x5c8a
5C84:  b232                 mov dl, 0x32
5C86:  81c70e01             add di, 0x10e
5C8A:  83fd00               cmp bp, 0
5C8D:  743c                 je L0x5ccb
5C8F:  e2ea                 loop L0x5c7b
5C91:  ebd1                 jmp L0x5c64
5C93:  3cff                 cmp al, 0xff
5C95:  7403                 je L0x5c9a
5C97:  268805               mov byte ptr es:[di], al
5C9A:  47                   inc di
5C9B:  4d                   dec bp
5C9C:  feca                 dec dl
5C9E:  80fa00               cmp dl, 0
5CA1:  7506                 jne L0x5ca9
5CA3:  b232                 mov dl, 0x32
5CA5:  81c70e01             add di, 0x10e
5CA9:  83fd00               cmp bp, 0
5CAC:  75b6                 jne L0x5c64
5CAE:  eb1b                 jmp L0x5ccb
5CB0:  268805               mov byte ptr es:[di], al
5CB3:  47                   inc di
5CB4:  4d                   dec bp
5CB5:  feca                 dec dl
5CB7:  80fa00               cmp dl, 0
5CBA:  7506                 jne L0x5cc2
5CBC:  b232                 mov dl, 0x32
5CBE:  81c70e01             add di, 0x10e
5CC2:  83fd00               cmp bp, 0
5CC5:  7404                 je L0x5ccb
5CC7:  e2e7                 loop L0x5cb0
5CC9:  eb99                 jmp L0x5c64
5CCB:  1f                   pop ds
5CCC:  5b                   pop bx
5CCD:  5a                   pop dx
5CCE:  5d                   pop bp
5CCF:  07                   pop es
5CD0:  5f                   pop di
5CD1:  59                   pop cx
5CD2:  58                   pop ax
5CD3:  cb                   retf 
