FUNC 6654  size=32
6654:  50                   push ax
6655:  52                   push dx
6656:  51                   push cx
6657:  1e                   push ds
6658:  b42c                 mov ah, 0x2c
665A:  cd21                 int 0x21
665C:  03ca                 add cx, dx
665E:  bada03               mov dx, 0x3da
6661:  ed                   in ax, dx
6662:  03c1                 add ax, cx
6664:  8bd8                 mov bx, ax
6666:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
6669:  8ed8                 mov ds, ax
666B:  031e4af6             add bx, word ptr [0xf64a]
666F:  1f                   pop ds
6670:  59                   pop cx
6671:  5a                   pop dx
6672:  58                   pop ax
6673:  cb                   retf 
