FUNC 5A90  size=189
5A90:  50                   push ax
5A91:  51                   push cx
5A92:  57                   push di
5A93:  06                   push es
5A94:  55                   push bp
5A95:  52                   push dx
5A96:  53                   push bx
5A97:  1e                   push ds
5A98:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
5A9B:  8ed8                 mov ds, ax
5A9D:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
5AA0:  8ec0                 mov es, ax
5AA2:  33c9                 xor cx, cx
5AA4:  bdd007               mov bp, 0x7d0
5AA7:  8b1e2af6             mov bx, word ptr [0xf62a]
5AAB:  b232                 mov dl, 0x32
5AAD:  8a840000             mov al, byte ptr [si]
5AB1:  46                   inc si
5AB2:  3cfe                 cmp al, 0xfe
5AB4:  7534                 jne L0x5aea
5AB6:  8a8c0000             mov cl, byte ptr [si]
5ABA:  46                   inc si
5ABB:  8a840000             mov al, byte ptr [si]
5ABF:  46                   inc si
5AC0:  3cff                 cmp al, 0xff
5AC2:  7556                 jne L0x5b1a
5AC4:  80fb00               cmp bl, 0
5AC7:  7501                 jne L0x5aca
5AC9:  47                   inc di
5ACA:  4d                   dec bp
5ACB:  feca                 dec dl
5ACD:  80fa00               cmp dl, 0
5AD0:  750f                 jne L0x5ae1
5AD2:  b232                 mov dl, 0x32
5AD4:  80fb00               cmp bl, 0
5AD7:  7404                 je L0x5add
5AD9:  fecb                 dec bl
5ADB:  eb04                 jmp L0x5ae1
5ADD:  81c70e01             add di, 0x10e
5AE1:  83fd00               cmp bp, 0
5AE4:  745e                 je L0x5b44
5AE6:  e2dc                 loop L0x5ac4
5AE8:  ebc3                 jmp L0x5aad
5AEA:  3cff                 cmp al, 0xff
5AEC:  7408                 je L0x5af6
5AEE:  80fb00               cmp bl, 0
5AF1:  7503                 jne L0x5af6
5AF3:  268805               mov byte ptr es:[di], al
5AF6:  80fb00               cmp bl, 0
5AF9:  7501                 jne L0x5afc
5AFB:  47                   inc di
5AFC:  4d                   dec bp
5AFD:  feca                 dec dl
5AFF:  80fa00               cmp dl, 0
5B02:  750f                 jne L0x5b13
5B04:  b232                 mov dl, 0x32
5B06:  80fb00               cmp bl, 0
5B09:  7404                 je L0x5b0f
5B0B:  fecb                 dec bl
5B0D:  eb04                 jmp L0x5b13
5B0F:  81c70e01             add di, 0x10e
5B13:  83fd00               cmp bp, 0
5B16:  7595                 jne L0x5aad
5B18:  eb2a                 jmp L0x5b44
5B1A:  80fb00               cmp bl, 0
5B1D:  7504                 jne L0x5b23
5B1F:  268805               mov byte ptr es:[di], al
5B22:  47                   inc di
5B23:  4d                   dec bp
5B24:  feca                 dec dl
5B26:  80fa00               cmp dl, 0
5B29:  750f                 jne L0x5b3a
5B2B:  b232                 mov dl, 0x32
5B2D:  80fb00               cmp bl, 0
5B30:  7404                 je L0x5b36
5B32:  fecb                 dec bl
5B34:  eb04                 jmp L0x5b3a
5B36:  81c70e01             add di, 0x10e
5B3A:  83fd00               cmp bp, 0
5B3D:  7405                 je L0x5b44
5B3F:  e2d9                 loop L0x5b1a
5B41:  e969ff               jmp L0x5aad
5B44:  1f                   pop ds
5B45:  5b                   pop bx
5B46:  5a                   pop dx
5B47:  5d                   pop bp
5B48:  07                   pop es
5B49:  5f                   pop di
5B4A:  59                   pop cx
5B4B:  58                   pop ax
5B4C:  cb                   retf 
