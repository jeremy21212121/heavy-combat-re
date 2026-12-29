FUNC 47FE  size=26
47FE:  50                   push ax
47FF:  1e                   push ds
4800:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
4803:  8ed8                 mov ds, ax
4805:  a19730               mov ax, word ptr [0x3097]
4808:  40                   inc ax
4809:  a39730               mov word ptr [0x3097], ax
480C:  1e                   push ds
480D:  689130               push 0x3091
4810:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4815:  1f                   pop ds
4816:  58                   pop ax
4817:  cb                   retf 
