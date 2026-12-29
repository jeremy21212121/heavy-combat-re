FUNC 4423  size=28
4423:  50                   push ax
4424:  52                   push dx
4425:  1e                   push ds
4426:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
4429:  8ed8                 mov ds, ax
442B:  a1bee7               mov ax, word ptr [0xe7be]
442E:  40                   inc ax
442F:  a3bee7               mov word ptr [0xe7be], ax
4432:  1e                   push ds
4433:  68b8e7               push 0xe7b8
4436:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
443B:  1f                   pop ds
443C:  5a                   pop dx
443D:  58                   pop ax
443E:  cb                   retf 
