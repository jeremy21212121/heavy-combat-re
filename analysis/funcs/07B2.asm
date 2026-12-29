FUNC 07B2  size=32
07B2:  50                   push ax
07B3:  1e                   push ds
07B4:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
07B7:  8ed8                 mov ds, ax
07B9:  c70609fa9c6a         mov word ptr [0xfa09], 0x6a9c
07BF:  8bc3                 mov ax, bx
07C1:  83f800               cmp ax, 0
07C4:  7409                 je L0x7cf
07C6:  810609fa4015         add word ptr [0xfa09], 0x1540
07CC:  48                   dec ax
07CD:  ebf2                 jmp L0x7c1
07CF:  1f                   pop ds
07D0:  58                   pop ax
07D1:  cb                   retf 
