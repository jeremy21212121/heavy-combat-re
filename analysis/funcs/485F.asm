FUNC 485F  size=26
485F:  50                   push ax
4860:  1e                   push ds
4861:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4864:  8ed8                 mov ds, ax
4866:  833e10ae0e           cmp word ptr [0xae10], 0xe
486B:  7209                 jb L0x4876
486D:  832e10ae03           sub word ptr [0xae10], 3
4872:  0e                   push cs
4873:  e81e00               call L0x4894
4876:  1f                   pop ds
4877:  58                   pop ax
4878:  cb                   retf 
