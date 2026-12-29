FUNC 6467  size=34
6467:  50                   push ax
6468:  51                   push cx
6469:  57                   push di
646A:  1e                   push ds
646B:  56                   push si
646C:  06                   push es
646D:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
6470:  8ec0                 mov es, ax
6472:  b8c535               mov ax, 0x35c5  ; RELOC (seg += load_seg)
6475:  8ed8                 mov ds, ax
6477:  b9803e               mov cx, 0x3e80
647A:  33f6                 xor si, si
647C:  33ff                 xor di, di
647E:  fc                   cld 
647F:  f366a5               rep movsd dword ptr es:[di], dword ptr [si]
6482:  07                   pop es
6483:  5e                   pop si
6484:  1f                   pop ds
6485:  5f                   pop di
6486:  59                   pop cx
6487:  58                   pop ax
6488:  cb                   retf 
