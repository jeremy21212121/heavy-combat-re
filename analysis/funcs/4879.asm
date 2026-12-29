FUNC 4879  size=27
4879:  50                   push ax
487A:  1e                   push ds
487B:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
487E:  8ed8                 mov ds, ax
4880:  813e10aee600         cmp word ptr [0xae10], 0xe6
4886:  7709                 ja L0x4891
4888:  830610ae03           add word ptr [0xae10], 3
488D:  0e                   push cs
488E:  e80300               call L0x4894
4891:  1f                   pop ds
4892:  58                   pop ax
4893:  cb                   retf 
