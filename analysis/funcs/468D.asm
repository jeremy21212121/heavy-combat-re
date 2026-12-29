FUNC 468D  size=43
468D:  50                   push ax
468E:  52                   push dx
468F:  56                   push si
4690:  57                   push di
4691:  1e                   push ds
4692:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
4695:  8ed8                 mov ds, ax
4697:  33f6                 xor si, si
4699:  bf8c87               mov di, 0x878c
469C:  ba95fc               mov dx, 0xfc95
469F:  0e                   push cs
46A0:  e8441e               call L0x64e7
46A3:  b80100               mov ax, 1
46A6:  a3f1fc               mov word ptr [0xfcf1], ax
46A9:  1e                   push ds
46AA:  68edfc               push 0xfced
46AD:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
46B2:  1f                   pop ds
46B3:  5f                   pop di
46B4:  5e                   pop si
46B5:  5a                   pop dx
46B6:  58                   pop ax
46B7:  cb                   retf 
