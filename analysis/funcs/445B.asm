FUNC 445B  size=28
445B:  50                   push ax
445C:  52                   push dx
445D:  1e                   push ds
445E:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
4461:  8ed8                 mov ds, ax
4463:  a1fee7               mov ax, word ptr [0xe7fe]
4466:  40                   inc ax
4467:  a3fee7               mov word ptr [0xe7fe], ax
446A:  1e                   push ds
446B:  68f8e7               push 0xe7f8
446E:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4473:  1f                   pop ds
4474:  5a                   pop dx
4475:  58                   pop ax
4476:  cb                   retf 
