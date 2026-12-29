FUNC 4637  size=43
4637:  50                   push ax
4638:  52                   push dx
4639:  56                   push si
463A:  57                   push di
463B:  1e                   push ds
463C:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
463F:  8ed8                 mov ds, ax
4641:  33f6                 xor si, si
4643:  bf8c87               mov di, 0x878c
4646:  ba7bfc               mov dx, 0xfc7b
4649:  0e                   push cs
464A:  e89a1e               call L0x64e7
464D:  b80100               mov ax, 1
4650:  a3f1fc               mov word ptr [0xfcf1], ax
4653:  1e                   push ds
4654:  68edfc               push 0xfced
4657:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
465C:  1f                   pop ds
465D:  5f                   pop di
465E:  5e                   pop si
465F:  5a                   pop dx
4660:  58                   pop ax
4661:  cb                   retf 
