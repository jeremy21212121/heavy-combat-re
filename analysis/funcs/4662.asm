FUNC 4662  size=43
4662:  50                   push ax
4663:  52                   push dx
4664:  56                   push si
4665:  57                   push di
4666:  1e                   push ds
4667:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
466A:  8ed8                 mov ds, ax
466C:  33f6                 xor si, si
466E:  bf8c87               mov di, 0x878c
4671:  ba88fc               mov dx, 0xfc88
4674:  0e                   push cs
4675:  e86f1e               call L0x64e7
4678:  b80100               mov ax, 1
467B:  a3f1fc               mov word ptr [0xfcf1], ax
467E:  1e                   push ds
467F:  68edfc               push 0xfced
4682:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4687:  1f                   pop ds
4688:  5f                   pop di
4689:  5e                   pop si
468A:  5a                   pop dx
468B:  58                   pop ax
468C:  cb                   retf 
