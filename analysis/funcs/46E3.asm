FUNC 46E3  size=43
46E3:  50                   push ax
46E4:  52                   push dx
46E5:  56                   push si
46E6:  57                   push di
46E7:  1e                   push ds
46E8:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
46EB:  8ed8                 mov ds, ax
46ED:  33f6                 xor si, si
46EF:  bf8c87               mov di, 0x878c
46F2:  ba4dfc               mov dx, 0xfc4d
46F5:  0e                   push cs
46F6:  e8ee1d               call L0x64e7
46F9:  b80200               mov ax, 2
46FC:  a3f1fc               mov word ptr [0xfcf1], ax
46FF:  1e                   push ds
4700:  68edfc               push 0xfced
4703:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4708:  1f                   pop ds
4709:  5f                   pop di
470A:  5e                   pop si
470B:  5a                   pop dx
470C:  58                   pop ax
470D:  cb                   retf 
