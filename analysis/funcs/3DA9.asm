FUNC 3DA9  size=137
3DA9:  50                   push ax
3DAA:  51                   push cx
3DAB:  57                   push di
3DAC:  06                   push es
3DAD:  55                   push bp
3DAE:  52                   push dx
3DAF:  53                   push bx
3DB0:  1e                   push ds
3DB1:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
3DB4:  8ed8                 mov ds, ax
3DB6:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
3DB9:  8ec0                 mov es, ax
3DBB:  33c9                 xor cx, cx
3DBD:  bd7206               mov bp, 0x672
3DC0:  b232                 mov dl, 0x32
3DC2:  8a8430f2             mov al, byte ptr [si - 0xdd0]
3DC6:  46                   inc si
3DC7:  3cfe                 cmp al, 0xfe
3DC9:  7526                 jne L0x3df1
3DCB:  8a8c30f2             mov cl, byte ptr [si - 0xdd0]
3DCF:  46                   inc si
3DD0:  8a8430f2             mov al, byte ptr [si - 0xdd0]
3DD4:  46                   inc si
3DD5:  3cff                 cmp al, 0xff
3DD7:  7535                 jne L0x3e0e
3DD9:  47                   inc di
3DDA:  4d                   dec bp
3DDB:  feca                 dec dl
3DDD:  80fa00               cmp dl, 0
3DE0:  7506                 jne L0x3de8
3DE2:  b232                 mov dl, 0x32
3DE4:  81c70e01             add di, 0x10e
3DE8:  83fd00               cmp bp, 0
3DEB:  743c                 je L0x3e29
3DED:  e2ea                 loop L0x3dd9
3DEF:  ebd1                 jmp L0x3dc2
3DF1:  3cff                 cmp al, 0xff
3DF3:  7403                 je L0x3df8
3DF5:  268805               mov byte ptr es:[di], al
3DF8:  47                   inc di
3DF9:  4d                   dec bp
3DFA:  feca                 dec dl
3DFC:  80fa00               cmp dl, 0
3DFF:  7506                 jne L0x3e07
3E01:  b232                 mov dl, 0x32
3E03:  81c70e01             add di, 0x10e
3E07:  83fd00               cmp bp, 0
3E0A:  75b6                 jne L0x3dc2
3E0C:  eb1b                 jmp L0x3e29
3E0E:  268805               mov byte ptr es:[di], al
3E11:  47                   inc di
3E12:  4d                   dec bp
3E13:  feca                 dec dl
3E15:  80fa00               cmp dl, 0
3E18:  7506                 jne L0x3e20
3E1A:  b232                 mov dl, 0x32
3E1C:  81c70e01             add di, 0x10e
3E20:  83fd00               cmp bp, 0
3E23:  7404                 je L0x3e29
3E25:  e2e7                 loop L0x3e0e
3E27:  eb99                 jmp L0x3dc2
3E29:  1f                   pop ds
3E2A:  5b                   pop bx
3E2B:  5a                   pop dx
3E2C:  5d                   pop bp
3E2D:  07                   pop es
3E2E:  5f                   pop di
3E2F:  59                   pop cx
3E30:  58                   pop ax
3E31:  cb                   retf 
