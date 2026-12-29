FUNC 3BC5  size=189
3BC5:  50                   push ax
3BC6:  51                   push cx
3BC7:  57                   push di
3BC8:  06                   push es
3BC9:  55                   push bp
3BCA:  52                   push dx
3BCB:  53                   push bx
3BCC:  1e                   push ds
3BCD:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3BD0:  8ed8                 mov ds, ax
3BD2:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
3BD5:  8ec0                 mov es, ax
3BD7:  33c9                 xor cx, cx
3BD9:  bdd007               mov bp, 0x7d0
3BDC:  8b1ebcad             mov bx, word ptr [0xadbc]
3BE0:  b232                 mov dl, 0x32
3BE2:  8a840000             mov al, byte ptr [si]
3BE6:  46                   inc si
3BE7:  3cfe                 cmp al, 0xfe
3BE9:  7534                 jne L0x3c1f
3BEB:  8a8c0000             mov cl, byte ptr [si]
3BEF:  46                   inc si
3BF0:  8a840000             mov al, byte ptr [si]
3BF4:  46                   inc si
3BF5:  3cff                 cmp al, 0xff
3BF7:  7556                 jne L0x3c4f
3BF9:  80fb00               cmp bl, 0
3BFC:  7501                 jne L0x3bff
3BFE:  47                   inc di
3BFF:  4d                   dec bp
3C00:  feca                 dec dl
3C02:  80fa00               cmp dl, 0
3C05:  750f                 jne L0x3c16
3C07:  b232                 mov dl, 0x32
3C09:  80fb00               cmp bl, 0
3C0C:  7404                 je L0x3c12
3C0E:  fecb                 dec bl
3C10:  eb04                 jmp L0x3c16
3C12:  81c70e01             add di, 0x10e
3C16:  83fd00               cmp bp, 0
3C19:  745e                 je L0x3c79
3C1B:  e2dc                 loop L0x3bf9
3C1D:  ebc3                 jmp L0x3be2
3C1F:  3cff                 cmp al, 0xff
3C21:  7408                 je L0x3c2b
3C23:  80fb00               cmp bl, 0
3C26:  7503                 jne L0x3c2b
3C28:  268805               mov byte ptr es:[di], al
3C2B:  80fb00               cmp bl, 0
3C2E:  7501                 jne L0x3c31
3C30:  47                   inc di
3C31:  4d                   dec bp
3C32:  feca                 dec dl
3C34:  80fa00               cmp dl, 0
3C37:  750f                 jne L0x3c48
3C39:  b232                 mov dl, 0x32
3C3B:  80fb00               cmp bl, 0
3C3E:  7404                 je L0x3c44
3C40:  fecb                 dec bl
3C42:  eb04                 jmp L0x3c48
3C44:  81c70e01             add di, 0x10e
3C48:  83fd00               cmp bp, 0
3C4B:  7595                 jne L0x3be2
3C4D:  eb2a                 jmp L0x3c79
3C4F:  80fb00               cmp bl, 0
3C52:  7504                 jne L0x3c58
3C54:  268805               mov byte ptr es:[di], al
3C57:  47                   inc di
3C58:  4d                   dec bp
3C59:  feca                 dec dl
3C5B:  80fa00               cmp dl, 0
3C5E:  750f                 jne L0x3c6f
3C60:  b232                 mov dl, 0x32
3C62:  80fb00               cmp bl, 0
3C65:  7404                 je L0x3c6b
3C67:  fecb                 dec bl
3C69:  eb04                 jmp L0x3c6f
3C6B:  81c70e01             add di, 0x10e
3C6F:  83fd00               cmp bp, 0
3C72:  7405                 je L0x3c79
3C74:  e2d9                 loop L0x3c4f
3C76:  e969ff               jmp L0x3be2
3C79:  1f                   pop ds
3C7A:  5b                   pop bx
3C7B:  5a                   pop dx
3C7C:  5d                   pop bp
3C7D:  07                   pop es
3C7E:  5f                   pop di
3C7F:  59                   pop cx
3C80:  58                   pop ax
3C81:  cb                   retf 
