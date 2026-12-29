FUNC 44AF  size=28
44AF:  50                   push ax
44B0:  52                   push dx
44B1:  1e                   push ds
44B2:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
44B5:  8ed8                 mov ds, ax
44B7:  a15ee8               mov ax, word ptr [0xe85e]
44BA:  40                   inc ax
44BB:  a35ee8               mov word ptr [0xe85e], ax
44BE:  1e                   push ds
44BF:  6858e8               push 0xe858
44C2:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
44C7:  1f                   pop ds
44C8:  5a                   pop dx
44C9:  58                   pop ax
44CA:  cb                   retf 
