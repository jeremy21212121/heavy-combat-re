FUNC 4845  size=26
4845:  50                   push ax
4846:  1e                   push ds
4847:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
484A:  8ed8                 mov ds, ax
484C:  a1d730               mov ax, word ptr [0x30d7]
484F:  40                   inc ax
4850:  a3d730               mov word ptr [0x30d7], ax
4853:  1e                   push ds
4854:  68d130               push 0x30d1
4857:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
485C:  1f                   pop ds
485D:  58                   pop ax
485E:  cb                   retf 
