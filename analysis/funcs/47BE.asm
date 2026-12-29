FUNC 47BE  size=36
47BE:  50                   push ax
47BF:  52                   push dx
47C0:  1e                   push ds
47C1:  b86073               mov ax, 0x7360  ; RELOC (seg += load_seg)
47C4:  8ed8                 mov ds, ax
47C6:  a19c97               mov ax, word ptr [0x979c]
47C9:  40                   inc ax
47CA:  3d401f               cmp ax, 0x1f40
47CD:  7203                 jb L0x47d2
47CF:  b80100               mov ax, 1
47D2:  a39c97               mov word ptr [0x979c], ax
47D5:  1e                   push ds
47D6:  689697               push 0x9796
47D9:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
47DE:  1f                   pop ds
47DF:  5a                   pop dx
47E0:  58                   pop ax
47E1:  cb                   retf 
