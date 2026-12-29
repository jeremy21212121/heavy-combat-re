FUNC 5D98  size=185
5D98:  50                   push ax
5D99:  51                   push cx
5D9A:  57                   push di
5D9B:  06                   push es
5D9C:  55                   push bp
5D9D:  52                   push dx
5D9E:  53                   push bx
5D9F:  1e                   push ds
5DA0:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
5DA3:  8ed8                 mov ds, ax
5DA5:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
5DA8:  8ec0                 mov es, ax
5DAA:  33c9                 xor cx, cx
5DAC:  bd983a               mov bp, 0x3a98
5DAF:  b296                 mov dl, 0x96
5DB1:  8a8410a4             mov al, byte ptr [si - 0x5bf0]
5DB5:  46                   inc si
5DB6:  3cfe                 cmp al, 0xfe
5DB8:  7534                 jne L0x5dee
5DBA:  8a8c10a4             mov cl, byte ptr [si - 0x5bf0]
5DBE:  46                   inc si
5DBF:  8a8410a4             mov al, byte ptr [si - 0x5bf0]
5DC3:  46                   inc si
5DC4:  3cff                 cmp al, 0xff
5DC6:  7556                 jne L0x5e1e
5DC8:  80fb00               cmp bl, 0
5DCB:  7501                 jne L0x5dce
5DCD:  47                   inc di
5DCE:  4d                   dec bp
5DCF:  feca                 dec dl
5DD1:  80fa00               cmp dl, 0
5DD4:  750f                 jne L0x5de5
5DD6:  b296                 mov dl, 0x96
5DD8:  80fb00               cmp bl, 0
5DDB:  7404                 je L0x5de1
5DDD:  fecb                 dec bl
5DDF:  eb04                 jmp L0x5de5
5DE1:  81c7aa00             add di, 0xaa
5DE5:  83fd00               cmp bp, 0
5DE8:  745e                 je L0x5e48
5DEA:  e2dc                 loop L0x5dc8
5DEC:  ebc3                 jmp L0x5db1
5DEE:  3cff                 cmp al, 0xff
5DF0:  7408                 je L0x5dfa
5DF2:  80fb00               cmp bl, 0
5DF5:  7503                 jne L0x5dfa
5DF7:  268805               mov byte ptr es:[di], al
5DFA:  80fb00               cmp bl, 0
5DFD:  7501                 jne L0x5e00
5DFF:  47                   inc di
5E00:  4d                   dec bp
5E01:  feca                 dec dl
5E03:  80fa00               cmp dl, 0
5E06:  750f                 jne L0x5e17
5E08:  b296                 mov dl, 0x96
5E0A:  80fb00               cmp bl, 0
5E0D:  7404                 je L0x5e13
5E0F:  fecb                 dec bl
5E11:  eb04                 jmp L0x5e17
5E13:  81c7aa00             add di, 0xaa
5E17:  83fd00               cmp bp, 0
5E1A:  7595                 jne L0x5db1
5E1C:  eb2a                 jmp L0x5e48
5E1E:  80fb00               cmp bl, 0
5E21:  7504                 jne L0x5e27
5E23:  268805               mov byte ptr es:[di], al
5E26:  47                   inc di
5E27:  4d                   dec bp
5E28:  feca                 dec dl
5E2A:  80fa00               cmp dl, 0
5E2D:  750f                 jne L0x5e3e
5E2F:  b296                 mov dl, 0x96
5E31:  80fb00               cmp bl, 0
5E34:  7404                 je L0x5e3a
5E36:  fecb                 dec bl
5E38:  eb04                 jmp L0x5e3e
5E3A:  81c7aa00             add di, 0xaa
5E3E:  83fd00               cmp bp, 0
5E41:  7405                 je L0x5e48
5E43:  e2d9                 loop L0x5e1e
5E45:  e969ff               jmp L0x5db1
5E48:  1f                   pop ds
5E49:  5b                   pop bx
5E4A:  5a                   pop dx
5E4B:  5d                   pop bp
5E4C:  07                   pop es
5E4D:  5f                   pop di
5E4E:  59                   pop cx
5E4F:  58                   pop ax
5E50:  cb                   retf 
