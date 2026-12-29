FUNC 072C  size=31
072C:  50                   push ax
072D:  1e                   push ds
072E:  56                   push si
072F:  57                   push di
0730:  52                   push dx
0731:  55                   push bp
0732:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0735:  8ed8                 mov ds, ax
0737:  be0000               mov si, 0
073A:  bf30f2               mov di, 0xf230
073D:  ba7cf8               mov dx, 0xf87c
0740:  0e                   push cs
0741:  e8a35d               call L0x64e7
0744:  5d                   pop bp
0745:  5a                   pop dx
0746:  5f                   pop di
0747:  5e                   pop si
0748:  1f                   pop ds
0749:  58                   pop ax
074A:  cb                   retf 
