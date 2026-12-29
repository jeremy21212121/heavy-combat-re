FUNC 3AAC  size=144
3AAC:  50                   push ax
3AAD:  51                   push cx
3AAE:  57                   push di
3AAF:  06                   push es
3AB0:  55                   push bp
3AB1:  52                   push dx
3AB2:  53                   push bx
3AB3:  1e                   push ds
3AB4:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3AB7:  8ed8                 mov ds, ax
3AB9:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
3ABC:  8ec0                 mov es, ax
3ABE:  8b3650ad             mov si, word ptr [0xad50]
3AC2:  bfb5ab               mov di, 0xabb5
3AC5:  33c9                 xor cx, cx
3AC7:  bdf50a               mov bp, 0xaf5
3ACA:  b255                 mov dl, 0x55
3ACC:  8a84f8a7             mov al, byte ptr [si - 0x5808]
3AD0:  46                   inc si
3AD1:  3cfe                 cmp al, 0xfe
3AD3:  7526                 jne L0x3afb
3AD5:  8a8cf8a7             mov cl, byte ptr [si - 0x5808]
3AD9:  46                   inc si
3ADA:  8a84f8a7             mov al, byte ptr [si - 0x5808]
3ADE:  46                   inc si
3ADF:  3cff                 cmp al, 0xff
3AE1:  7535                 jne L0x3b18
3AE3:  47                   inc di
3AE4:  4d                   dec bp
3AE5:  feca                 dec dl
3AE7:  80fa00               cmp dl, 0
3AEA:  7506                 jne L0x3af2
3AEC:  b255                 mov dl, 0x55
3AEE:  81c7eb00             add di, 0xeb
3AF2:  83fd00               cmp bp, 0
3AF5:  743c                 je L0x3b33
3AF7:  e2ea                 loop L0x3ae3
3AF9:  ebd1                 jmp L0x3acc
3AFB:  3cff                 cmp al, 0xff
3AFD:  7403                 je L0x3b02
3AFF:  268805               mov byte ptr es:[di], al
3B02:  47                   inc di
3B03:  4d                   dec bp
3B04:  feca                 dec dl
3B06:  80fa00               cmp dl, 0
3B09:  7506                 jne L0x3b11
3B0B:  b255                 mov dl, 0x55
3B0D:  81c7eb00             add di, 0xeb
3B11:  83fd00               cmp bp, 0
3B14:  75b6                 jne L0x3acc
3B16:  eb1b                 jmp L0x3b33
3B18:  268805               mov byte ptr es:[di], al
3B1B:  47                   inc di
3B1C:  4d                   dec bp
3B1D:  feca                 dec dl
3B1F:  80fa00               cmp dl, 0
3B22:  7506                 jne L0x3b2a
3B24:  b255                 mov dl, 0x55
3B26:  81c7eb00             add di, 0xeb
3B2A:  83fd00               cmp bp, 0
3B2D:  7404                 je L0x3b33
3B2F:  e2e7                 loop L0x3b18
3B31:  eb99                 jmp L0x3acc
3B33:  1f                   pop ds
3B34:  5b                   pop bx
3B35:  5a                   pop dx
3B36:  5d                   pop bp
3B37:  07                   pop es
3B38:  5f                   pop di
3B39:  59                   pop cx
3B3A:  58                   pop ax
3B3B:  cb                   retf 
