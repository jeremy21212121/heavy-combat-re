FUNC 4493  size=28
4493:  50                   push ax
4494:  52                   push dx
4495:  1e                   push ds
4496:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
4499:  8ed8                 mov ds, ax
449B:  a13ee8               mov ax, word ptr [0xe83e]
449E:  40                   inc ax
449F:  a33ee8               mov word ptr [0xe83e], ax
44A2:  1e                   push ds
44A3:  6838e8               push 0xe838
44A6:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
44AB:  1f                   pop ds
44AC:  5a                   pop dx
44AD:  58                   pop ax
44AE:  cb                   retf 
