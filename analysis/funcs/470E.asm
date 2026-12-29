FUNC 470E  size=28
470E:  50                   push ax
470F:  52                   push dx
4710:  1e                   push ds
4711:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
4714:  8ed8                 mov ds, ax
4716:  a113fd               mov ax, word ptr [0xfd13]
4719:  40                   inc ax
471A:  a313fd               mov word ptr [0xfd13], ax
471D:  1e                   push ds
471E:  680dfd               push 0xfd0d
4721:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4726:  1f                   pop ds
4727:  5a                   pop dx
4728:  58                   pop ax
4729:  cb                   retf 
