FUNC 4477  size=28
4477:  50                   push ax
4478:  52                   push dx
4479:  1e                   push ds
447A:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
447D:  8ed8                 mov ds, ax
447F:  a11ee8               mov ax, word ptr [0xe81e]
4482:  40                   inc ax
4483:  a31ee8               mov word ptr [0xe81e], ax
4486:  1e                   push ds
4487:  6818e8               push 0xe818
448A:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
448F:  1f                   pop ds
4490:  5a                   pop dx
4491:  58                   pop ax
4492:  cb                   retf 
