FUNC 24FD  size=29
24FD:  50                   push ax
24FE:  1e                   push ds
24FF:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2502:  8ed8                 mov ds, ax
2504:  be0200               mov si, 2
2507:  bf2887               mov di, 0x8728
250A:  bab3f4               mov dx, 0xf4b3
250D:  0e                   push cs
250E:  e8d63f               call L0x64e7
2511:  c70681f50000         mov word ptr [0xf581], 0
2517:  1f                   pop ds
2518:  58                   pop ax
2519:  cb                   retf 
