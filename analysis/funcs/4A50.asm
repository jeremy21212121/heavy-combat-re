FUNC 4A50  size=26
4A50:  50                   push ax
4A51:  1e                   push ds
4A52:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4A55:  8ed8                 mov ds, ax
4A57:  833e00ae1e           cmp word ptr [0xae00], 0x1e
4A5C:  7209                 jb L0x4a67
4A5E:  832e00ae05           sub word ptr [0xae00], 5
4A63:  0e                   push cs
4A64:  e81e00               call L0x4a85
4A67:  1f                   pop ds
4A68:  58                   pop ax
4A69:  cb                   retf 
