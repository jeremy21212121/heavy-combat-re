FUNC 4818  size=26
4818:  50                   push ax
4819:  1e                   push ds
481A:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
481D:  8ed8                 mov ds, ax
481F:  a1b730               mov ax, word ptr [0x30b7]
4822:  40                   inc ax
4823:  a3b730               mov word ptr [0x30b7], ax
4826:  1e                   push ds
4827:  68b130               push 0x30b1
482A:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
482F:  1f                   pop ds
4830:  58                   pop ax
4831:  cb                   retf 
