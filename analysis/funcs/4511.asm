FUNC 4511  size=28
4511:  50                   push ax
4512:  52                   push dx
4513:  1e                   push ds
4514:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
4517:  8ed8                 mov ds, ax
4519:  a1d3fc               mov ax, word ptr [0xfcd3]
451C:  40                   inc ax
451D:  a3d3fc               mov word ptr [0xfcd3], ax
4520:  1e                   push ds
4521:  68cdfc               push 0xfccd
4524:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4529:  1f                   pop ds
452A:  5a                   pop dx
452B:  58                   pop ax
452C:  cb                   retf 
