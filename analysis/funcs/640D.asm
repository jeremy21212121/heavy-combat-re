FUNC 640D  size=24
640D:  50                   push ax
640E:  53                   push bx
640F:  52                   push dx
6410:  1e                   push ds
6411:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6414:  8ed8                 mov ds, ax
6416:  8b1659fa             mov dx, word ptr [0xfa59]
641A:  b402                 mov ah, 2
641C:  b700                 mov bh, 0
641E:  cd10                 int 0x10
6420:  1f                   pop ds
6421:  5a                   pop dx
6422:  5b                   pop bx
6423:  58                   pop ax
6424:  cb                   retf 
