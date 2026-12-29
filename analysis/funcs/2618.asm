FUNC 2618  size=29
2618:  50                   push ax
2619:  1e                   push ds
261A:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
261D:  8ed8                 mov ds, ax
261F:  be0200               mov si, 2
2622:  bf2887               mov di, 0x8728
2625:  baa9f4               mov dx, 0xf4a9
2628:  0e                   push cs
2629:  e8bb3e               call L0x64e7
262C:  c7067ff50000         mov word ptr [0xf57f], 0
2632:  1f                   pop ds
2633:  58                   pop ax
2634:  cb                   retf 
