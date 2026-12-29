FUNC 46B8  size=43
46B8:  50                   push ax
46B9:  52                   push dx
46BA:  56                   push si
46BB:  57                   push di
46BC:  1e                   push ds
46BD:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
46C0:  8ed8                 mov ds, ax
46C2:  33f6                 xor si, si
46C4:  bf8c87               mov di, 0x878c
46C7:  ba4dfc               mov dx, 0xfc4d
46CA:  0e                   push cs
46CB:  e8191e               call L0x64e7
46CE:  b80100               mov ax, 1
46D1:  a3f1fc               mov word ptr [0xfcf1], ax
46D4:  1e                   push ds
46D5:  68edfc               push 0xfced
46D8:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
46DD:  1f                   pop ds
46DE:  5f                   pop di
46DF:  5e                   pop si
46E0:  5a                   pop dx
46E1:  58                   pop ax
46E2:  cb                   retf 
