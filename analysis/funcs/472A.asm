FUNC 472A  size=28
472A:  50                   push ax
472B:  52                   push dx
472C:  1e                   push ds
472D:  b86073               mov ax, 0x7360  ; RELOC (seg += load_seg)
4730:  8ed8                 mov ds, ax
4732:  a11c97               mov ax, word ptr [0x971c]
4735:  40                   inc ax
4736:  a31c97               mov word ptr [0x971c], ax
4739:  1e                   push ds
473A:  681697               push 0x9716
473D:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4742:  1f                   pop ds
4743:  5a                   pop dx
4744:  58                   pop ax
4745:  cb                   retf 
