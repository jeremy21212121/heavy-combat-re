FUNC 1CF3  size=91
1CF3:  50                   push ax
1CF4:  1e                   push ds
1CF5:  52                   push dx
1CF6:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1CF9:  8ed8                 mov ds, ax
1CFB:  a145fa               mov ax, word ptr [0xfa45]
1CFE:  83e00f               and ax, 0xf
1D01:  83f807               cmp ax, 7
1D04:  7744                 ja L0x1d4a
1D06:  8b1651fa             mov dx, word ptr [0xfa51]
1D0A:  83fa10               cmp dx, 0x10
1D0D:  7708                 ja L0x1d17
1D0F:  c706c3fa9aab         mov word ptr [0xfac3], 0xab9a
1D15:  eb2f                 jmp L0x1d46
1D17:  83fa19               cmp dx, 0x19
1D1A:  7708                 ja L0x1d24
1D1C:  c706c3fa9a92         mov word ptr [0xfac3], 0x929a
1D22:  eb22                 jmp L0x1d46
1D24:  83fa28               cmp dx, 0x28
1D27:  7708                 ja L0x1d31
1D29:  c706c3fa9a79         mov word ptr [0xfac3], 0x799a
1D2F:  eb15                 jmp L0x1d46
1D31:  83fa4b               cmp dx, 0x4b
1D34:  7708                 ja L0x1d3e
1D36:  c706c3fa9a60         mov word ptr [0xfac3], 0x609a
1D3C:  eb08                 jmp L0x1d46
1D3E:  c706c3fa9a47         mov word ptr [0xfac3], 0x479a
1D44:  eb00                 jmp L0x1d46
1D46:  0e                   push cs
1D47:  e80400               call L0x1d4e
1D4A:  5a                   pop dx
1D4B:  1f                   pop ds
1D4C:  58                   pop ax
1D4D:  cb                   retf 
