FUNC 6767  size=32
6767:  50                   push ax
6768:  51                   push cx
6769:  57                   push di
676A:  06                   push es
676B:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
676E:  8ec0                 mov es, ax
6770:  bf0000               mov di, 0
6773:  b9007d               mov cx, 0x7d00
6776:  b40f                 mov ah, 0xf
6778:  b00f                 mov al, 0xf
677A:  268905               mov word ptr es:[di], ax
677D:  83c702               add di, 2
6780:  e2f8                 loop L0x677a
6782:  07                   pop es
6783:  5f                   pop di
6784:  59                   pop cx
6785:  58                   pop ax
6786:  cb                   retf 
