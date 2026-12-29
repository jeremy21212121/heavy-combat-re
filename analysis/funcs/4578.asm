FUNC 4578  size=43
4578:  50                   push ax
4579:  52                   push dx
457A:  56                   push si
457B:  57                   push di
457C:  1e                   push ds
457D:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
4580:  8ed8                 mov ds, ax
4582:  33f6                 xor si, si
4584:  bf8c87               mov di, 0x878c
4587:  ba29fc               mov dx, 0xfc29
458A:  0e                   push cs
458B:  e8591f               call L0x64e7
458E:  b80100               mov ax, 1
4591:  a3f1fc               mov word ptr [0xfcf1], ax
4594:  1e                   push ds
4595:  68edfc               push 0xfced
4598:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
459D:  1f                   pop ds
459E:  5f                   pop di
459F:  5e                   pop si
45A0:  5a                   pop dx
45A1:  58                   pop ax
45A2:  cb                   retf 
