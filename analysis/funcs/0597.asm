FUNC 0597  size=34
0597:  50                   push ax
0598:  53                   push bx
0599:  1e                   push ds
059A:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
059D:  8ed8                 mov ds, ax
059F:  8bc3                 mov ax, bx
05A1:  c7060efa3741         mov word ptr [0xfa0e], 0x4137
05A7:  83f800               cmp ax, 0
05AA:  7409                 je L0x5b5
05AC:  48                   dec ax
05AD:  81060efa001e         add word ptr [0xfa0e], 0x1e00
05B3:  ebf2                 jmp L0x5a7
05B5:  1f                   pop ds
05B6:  5b                   pop bx
05B7:  58                   pop ax
05B8:  cb                   retf 
