FUNC 4A6A  size=27
4A6A:  50                   push ax
4A6B:  1e                   push ds
4A6C:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4A6F:  8ed8                 mov ds, ax
4A71:  813e00aefa00         cmp word ptr [0xae00], 0xfa
4A77:  7709                 ja L0x4a82
4A79:  830600ae05           add word ptr [0xae00], 5
4A7E:  0e                   push cs
4A7F:  e80300               call L0x4a85
4A82:  1f                   pop ds
4A83:  58                   pop ax
4A84:  cb                   retf 
