FUNC 1D8D  size=147
1D8D:  50                   push ax
1D8E:  51                   push cx
1D8F:  57                   push di
1D90:  06                   push es
1D91:  55                   push bp
1D92:  52                   push dx
1D93:  53                   push bx
1D94:  56                   push si
1D95:  1e                   push ds
1D96:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1D99:  8ed8                 mov ds, ax
1D9B:  8b36bffa             mov si, word ptr [0xfabf]
1D9F:  8b3ebdfa             mov di, word ptr [0xfabd]
1DA3:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
1DA6:  8ec0                 mov es, ax
1DA8:  33c9                 xor cx, cx
1DAA:  bde803               mov bp, 0x3e8
1DAD:  b232                 mov dl, 0x32
1DAF:  8a8410a4             mov al, byte ptr [si - 0x5bf0]
1DB3:  46                   inc si
1DB4:  3cfe                 cmp al, 0xfe
1DB6:  7526                 jne L0x1dde
1DB8:  8a8c10a4             mov cl, byte ptr [si - 0x5bf0]
1DBC:  46                   inc si
1DBD:  8a8410a4             mov al, byte ptr [si - 0x5bf0]
1DC1:  46                   inc si
1DC2:  3cff                 cmp al, 0xff
1DC4:  7535                 jne L0x1dfb
1DC6:  47                   inc di
1DC7:  4d                   dec bp
1DC8:  feca                 dec dl
1DCA:  80fa00               cmp dl, 0
1DCD:  7506                 jne L0x1dd5
1DCF:  b232                 mov dl, 0x32
1DD1:  81c70e01             add di, 0x10e
1DD5:  83fd00               cmp bp, 0
1DD8:  743c                 je L0x1e16
1DDA:  e2ea                 loop L0x1dc6
1DDC:  ebd1                 jmp L0x1daf
1DDE:  3cff                 cmp al, 0xff
1DE0:  7403                 je L0x1de5
1DE2:  268805               mov byte ptr es:[di], al
1DE5:  47                   inc di
1DE6:  4d                   dec bp
1DE7:  feca                 dec dl
1DE9:  80fa00               cmp dl, 0
1DEC:  7506                 jne L0x1df4
1DEE:  b232                 mov dl, 0x32
1DF0:  81c70e01             add di, 0x10e
1DF4:  83fd00               cmp bp, 0
1DF7:  75b6                 jne L0x1daf
1DF9:  eb1b                 jmp L0x1e16
1DFB:  268805               mov byte ptr es:[di], al
1DFE:  47                   inc di
1DFF:  4d                   dec bp
1E00:  feca                 dec dl
1E02:  80fa00               cmp dl, 0
1E05:  7506                 jne L0x1e0d
1E07:  b232                 mov dl, 0x32
1E09:  81c70e01             add di, 0x10e
1E0D:  83fd00               cmp bp, 0
1E10:  7404                 je L0x1e16
1E12:  e2e7                 loop L0x1dfb
1E14:  eb99                 jmp L0x1daf
1E16:  1f                   pop ds
1E17:  5e                   pop si
1E18:  5b                   pop bx
1E19:  5a                   pop dx
1E1A:  5d                   pop bp
1E1B:  07                   pop es
1E1C:  5f                   pop di
1E1D:  59                   pop cx
1E1E:  58                   pop ax
1E1F:  cb                   retf 
