FUNC 47E2  size=28
47E2:  50                   push ax
47E3:  52                   push dx
47E4:  1e                   push ds
47E5:  b86073               mov ax, 0x7360  ; RELOC (seg += load_seg)
47E8:  8ed8                 mov ds, ax
47EA:  a1bc97               mov ax, word ptr [0x97bc]
47ED:  40                   inc ax
47EE:  a3bc97               mov word ptr [0x97bc], ax
47F1:  1e                   push ds
47F2:  68b697               push 0x97b6
47F5:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
47FA:  1f                   pop ds
47FB:  5a                   pop dx
47FC:  58                   pop ax
47FD:  cb                   retf 
