FUNC 4746  size=28
4746:  50                   push ax
4747:  52                   push dx
4748:  1e                   push ds
4749:  b86073               mov ax, 0x7360  ; RELOC (seg += load_seg)
474C:  8ed8                 mov ds, ax
474E:  a13c97               mov ax, word ptr [0x973c]
4751:  40                   inc ax
4752:  a33c97               mov word ptr [0x973c], ax
4755:  1e                   push ds
4756:  683697               push 0x9736
4759:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
475E:  1f                   pop ds
475F:  5a                   pop dx
4760:  58                   pop ax
4761:  cb                   retf 
