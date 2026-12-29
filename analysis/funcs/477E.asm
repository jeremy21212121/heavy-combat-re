FUNC 477E  size=28
477E:  50                   push ax
477F:  52                   push dx
4780:  1e                   push ds
4781:  b86073               mov ax, 0x7360  ; RELOC (seg += load_seg)
4784:  8ed8                 mov ds, ax
4786:  a17c97               mov ax, word ptr [0x977c]
4789:  40                   inc ax
478A:  a37c97               mov word ptr [0x977c], ax
478D:  1e                   push ds
478E:  687697               push 0x9776
4791:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4796:  1f                   pop ds
4797:  5a                   pop dx
4798:  58                   pop ax
4799:  cb                   retf 
