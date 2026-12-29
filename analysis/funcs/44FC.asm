FUNC 44FC  size=21
44FC:  50                   push ax
44FD:  52                   push dx
44FE:  1e                   push ds
44FF:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
4502:  8ed8                 mov ds, ax
4504:  1e                   push ds
4505:  68adfc               push 0xfcad
4508:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
450D:  1f                   pop ds
450E:  5a                   pop dx
450F:  58                   pop ax
4510:  cb                   retf 
