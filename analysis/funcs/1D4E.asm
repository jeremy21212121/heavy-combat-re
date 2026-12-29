FUNC 1D4E  size=63
1D4E:  50                   push ax
1D4F:  51                   push cx
1D50:  52                   push dx
1D51:  56                   push si
1D52:  1e                   push ds
1D53:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1D56:  8ed8                 mov ds, ax
1D58:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
1D5B:  8ec0                 mov es, ax
1D5D:  8b36c3fa             mov si, word ptr [0xfac3]
1D61:  ba9600               mov dx, 0x96
1D64:  b90e00               mov cx, 0xe
1D67:  b40f                 mov ah, 0xf
1D69:  268a04               mov al, byte ptr es:[si]
1D6C:  3cab                 cmp al, 0xab
1D6E:  7207                 jb L0x1d77
1D70:  3cbf                 cmp al, 0xbf
1D72:  7703                 ja L0x1d77
1D74:  268824               mov byte ptr es:[si], ah
1D77:  46                   inc si
1D78:  4a                   dec dx
1D79:  83fa00               cmp dx, 0
1D7C:  75eb                 jne L0x1d69
1D7E:  ba9600               mov dx, 0x96
1D81:  81c6aa00             add si, 0xaa
1D85:  e2e2                 loop L0x1d69
1D87:  1f                   pop ds
1D88:  5e                   pop si
1D89:  5a                   pop dx
1D8A:  59                   pop cx
1D8B:  58                   pop ax
1D8C:  cb                   retf 
