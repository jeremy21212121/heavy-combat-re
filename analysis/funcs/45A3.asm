FUNC 45A3  size=43
45A3:  50                   push ax
45A4:  52                   push dx
45A5:  56                   push si
45A6:  57                   push di
45A7:  1e                   push ds
45A8:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
45AB:  8ed8                 mov ds, ax
45AD:  33f6                 xor si, si
45AF:  bf8c87               mov di, 0x878c
45B2:  ba58fc               mov dx, 0xfc58
45B5:  0e                   push cs
45B6:  e82e1f               call L0x64e7
45B9:  b80200               mov ax, 2
45BC:  a3f1fc               mov word ptr [0xfcf1], ax
45BF:  1e                   push ds
45C0:  68edfc               push 0xfced
45C3:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
45C8:  1f                   pop ds
45C9:  5f                   pop di
45CA:  5e                   pop si
45CB:  5a                   pop dx
45CC:  58                   pop ax
45CD:  cb                   retf 
