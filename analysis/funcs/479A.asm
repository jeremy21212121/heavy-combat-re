FUNC 479A  size=36
479A:  50                   push ax
479B:  52                   push dx
479C:  1e                   push ds
479D:  b86073               mov ax, 0x7360  ; RELOC (seg += load_seg)
47A0:  8ed8                 mov ds, ax
47A2:  a1dc97               mov ax, word ptr [0x97dc]
47A5:  40                   inc ax
47A6:  3d401f               cmp ax, 0x1f40
47A9:  7203                 jb L0x47ae
47AB:  b80100               mov ax, 1
47AE:  a3dc97               mov word ptr [0x97dc], ax
47B1:  1e                   push ds
47B2:  68d697               push 0x97d6
47B5:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
47BA:  1f                   pop ds
47BB:  5a                   pop dx
47BC:  58                   pop ax
47BD:  cb                   retf 
