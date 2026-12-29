FUNC 460C  size=43
460C:  50                   push ax
460D:  52                   push dx
460E:  56                   push si
460F:  57                   push di
4610:  1e                   push ds
4611:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
4614:  8ed8                 mov ds, ax
4616:  33f6                 xor si, si
4618:  bf8c87               mov di, 0x878c
461B:  ba6efc               mov dx, 0xfc6e
461E:  0e                   push cs
461F:  e8c51e               call L0x64e7
4622:  b80100               mov ax, 1
4625:  a3f1fc               mov word ptr [0xfcf1], ax
4628:  1e                   push ds
4629:  68edfc               push 0xfced
462C:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4631:  1f                   pop ds
4632:  5f                   pop di
4633:  5e                   pop si
4634:  5a                   pop dx
4635:  58                   pop ax
4636:  cb                   retf 
