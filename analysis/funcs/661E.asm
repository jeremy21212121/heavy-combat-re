FUNC 661E  size=30
661E:  50                   push ax
661F:  1e                   push ds
6620:  52                   push dx
6621:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6624:  8ed8                 mov ds, ax
6626:  9a23016608           lcall L0x866, 0x123  ; RELOC (seg += load_seg)
662B:  3b065bfa             cmp ax, word ptr [0xfa5b]
662F:  7407                 je L0x6638
6631:  a35bfa               mov word ptr [0xfa5b], ax
6634:  0e                   push cs
6635:  e85402               call L0x688c
6638:  5a                   pop dx
6639:  1f                   pop ds
663A:  58                   pop ax
663B:  cb                   retf 
