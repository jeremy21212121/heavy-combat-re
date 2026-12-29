FUNC 45E1  size=43
45E1:  50                   push ax
45E2:  52                   push dx
45E3:  56                   push si
45E4:  57                   push di
45E5:  1e                   push ds
45E6:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
45E9:  8ed8                 mov ds, ax
45EB:  33f6                 xor si, si
45ED:  bf8c87               mov di, 0x878c
45F0:  ba64fc               mov dx, 0xfc64
45F3:  0e                   push cs
45F4:  e8f01e               call L0x64e7
45F7:  b80100               mov ax, 1
45FA:  a3f1fc               mov word ptr [0xfcf1], ax
45FD:  1e                   push ds
45FE:  68edfc               push 0xfced
4601:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4606:  1f                   pop ds
4607:  5f                   pop di
4608:  5e                   pop si
4609:  5a                   pop dx
460A:  58                   pop ax
460B:  cb                   retf 
