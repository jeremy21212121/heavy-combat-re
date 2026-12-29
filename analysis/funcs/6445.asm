FUNC 6445  size=34
6445:  50                   push ax
6446:  51                   push cx
6447:  57                   push di
6448:  1e                   push ds
6449:  56                   push si
644A:  06                   push es
644B:  b800a0               mov ax, 0xa000
644E:  8ec0                 mov es, ax
6450:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
6453:  8ed8                 mov ds, ax
6455:  b9803e               mov cx, 0x3e80
6458:  33f6                 xor si, si
645A:  33ff                 xor di, di
645C:  fc                   cld 
645D:  f366a5               rep movsd dword ptr es:[di], dword ptr [si]
6460:  07                   pop es
6461:  5e                   pop si
6462:  1f                   pop ds
6463:  5f                   pop di
6464:  59                   pop cx
6465:  58                   pop ax
6466:  cb                   retf 
