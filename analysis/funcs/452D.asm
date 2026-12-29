FUNC 452D  size=43
452D:  50                   push ax
452E:  52                   push dx
452F:  56                   push si
4530:  57                   push di
4531:  1e                   push ds
4532:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
4535:  8ed8                 mov ds, ax
4537:  33f6                 xor si, si
4539:  bf8c87               mov di, 0x878c
453C:  ba36fc               mov dx, 0xfc36
453F:  0e                   push cs
4540:  e8a41f               call L0x64e7
4543:  b80200               mov ax, 2
4546:  a3f1fc               mov word ptr [0xfcf1], ax
4549:  1e                   push ds
454A:  68edfc               push 0xfced
454D:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4552:  1f                   pop ds
4553:  5f                   pop di
4554:  5e                   pop si
4555:  5a                   pop dx
4556:  58                   pop ax
4557:  cb                   retf 
