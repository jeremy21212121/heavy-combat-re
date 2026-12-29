FUNC 443F  size=28
443F:  50                   push ax
4440:  52                   push dx
4441:  1e                   push ds
4442:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
4445:  8ed8                 mov ds, ax
4447:  a1dee7               mov ax, word ptr [0xe7de]
444A:  40                   inc ax
444B:  a3dee7               mov word ptr [0xe7de], ax
444E:  1e                   push ds
444F:  68d8e7               push 0xe7d8
4452:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4457:  1f                   pop ds
4458:  5a                   pop dx
4459:  58                   pop ax
445A:  cb                   retf 
