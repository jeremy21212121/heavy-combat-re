FUNC 45CE  size=19
45CE:  50                   push ax
45CF:  1e                   push ds
45D0:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
45D3:  8ed8                 mov ds, ax
45D5:  1e                   push ds
45D6:  688c87               push 0x878c
45D9:  9aac0ef406           lcall L0x6f4, 0xeac  ; RELOC (seg += load_seg)
45DE:  1f                   pop ds
45DF:  58                   pop ax
45E0:  cb                   retf 
