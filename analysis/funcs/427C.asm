FUNC 427C  size=21
427C:  50                   push ax
427D:  1e                   push ds
427E:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
4281:  8ed8                 mov ds, ax
4283:  833e4ffa0a           cmp word ptr [0xfa4f], 0xa
4288:  7504                 jne L0x428e
428A:  0e                   push cs
428B:  e8badd               call L0x2048
428E:  1f                   pop ds
428F:  58                   pop ax
4290:  cb                   retf 
