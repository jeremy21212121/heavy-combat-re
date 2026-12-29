FUNC 4558  size=32
4558:  50                   push ax
4559:  52                   push dx
455A:  56                   push si
455B:  57                   push di
455C:  1e                   push ds
455D:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
4560:  8ed8                 mov ds, ax
4562:  a1f3fc               mov ax, word ptr [0xfcf3]
4565:  40                   inc ax
4566:  a3f3fc               mov word ptr [0xfcf3], ax
4569:  1e                   push ds
456A:  68edfc               push 0xfced
456D:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4572:  1f                   pop ds
4573:  5f                   pop di
4574:  5e                   pop si
4575:  5a                   pop dx
4576:  58                   pop ax
4577:  cb                   retf 
