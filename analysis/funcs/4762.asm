FUNC 4762  size=28
4762:  50                   push ax
4763:  52                   push dx
4764:  1e                   push ds
4765:  b86073               mov ax, 0x7360  ; RELOC (seg += load_seg)
4768:  8ed8                 mov ds, ax
476A:  a15c97               mov ax, word ptr [0x975c]
476D:  40                   inc ax
476E:  a35c97               mov word ptr [0x975c], ax
4771:  1e                   push ds
4772:  685697               push 0x9756
4775:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
477A:  1f                   pop ds
477B:  5a                   pop dx
477C:  58                   pop ax
477D:  cb                   retf 
