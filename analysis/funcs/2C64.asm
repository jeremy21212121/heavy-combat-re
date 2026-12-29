FUNC 2C64  size=134
2C64:  50                   push ax
2C65:  51                   push cx
2C66:  57                   push di
2C67:  06                   push es
2C68:  55                   push bp
2C69:  52                   push dx
2C6A:  53                   push bx
2C6B:  1e                   push ds
2C6C:  bb6c1b               mov bx, 0x1b6c  ; RELOC (seg += load_seg)
2C6F:  8edb                 mov ds, bx
2C71:  8ec0                 mov es, ax
2C73:  33c9                 xor cx, cx
2C75:  bd1815               mov bp, 0x1518
2C78:  b25a                 mov dl, 0x5a
2C7A:  8a842887             mov al, byte ptr [si - 0x78d8]
2C7E:  46                   inc si
2C7F:  3cfe                 cmp al, 0xfe
2C81:  7526                 jne L0x2ca9
2C83:  8a8c2887             mov cl, byte ptr [si - 0x78d8]
2C87:  46                   inc si
2C88:  8a842887             mov al, byte ptr [si - 0x78d8]
2C8C:  46                   inc si
2C8D:  3cff                 cmp al, 0xff
2C8F:  7535                 jne L0x2cc6
2C91:  47                   inc di
2C92:  4d                   dec bp
2C93:  feca                 dec dl
2C95:  80fa00               cmp dl, 0
2C98:  7506                 jne L0x2ca0
2C9A:  b25a                 mov dl, 0x5a
2C9C:  81c7e600             add di, 0xe6
2CA0:  83fd00               cmp bp, 0
2CA3:  743c                 je L0x2ce1
2CA5:  e2ea                 loop L0x2c91
2CA7:  ebd1                 jmp L0x2c7a
2CA9:  3cff                 cmp al, 0xff
2CAB:  7403                 je L0x2cb0
2CAD:  268805               mov byte ptr es:[di], al
2CB0:  47                   inc di
2CB1:  4d                   dec bp
2CB2:  feca                 dec dl
2CB4:  80fa00               cmp dl, 0
2CB7:  7506                 jne L0x2cbf
2CB9:  b25a                 mov dl, 0x5a
2CBB:  81c7e600             add di, 0xe6
2CBF:  83fd00               cmp bp, 0
2CC2:  75b6                 jne L0x2c7a
2CC4:  eb1b                 jmp L0x2ce1
2CC6:  268805               mov byte ptr es:[di], al
2CC9:  47                   inc di
2CCA:  4d                   dec bp
2CCB:  feca                 dec dl
2CCD:  80fa00               cmp dl, 0
2CD0:  7506                 jne L0x2cd8
2CD2:  b25a                 mov dl, 0x5a
2CD4:  81c7e600             add di, 0xe6
2CD8:  83fd00               cmp bp, 0
2CDB:  7404                 je L0x2ce1
2CDD:  e2e7                 loop L0x2cc6
2CDF:  eb99                 jmp L0x2c7a
2CE1:  1f                   pop ds
2CE2:  5b                   pop bx
2CE3:  5a                   pop dx
2CE4:  5d                   pop bp
2CE5:  07                   pop es
2CE6:  5f                   pop di
2CE7:  59                   pop cx
2CE8:  58                   pop ax
2CE9:  cb                   retf 
