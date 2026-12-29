FUNC 271C  size=57
271C:  50                   push ax
271D:  1e                   push ds
271E:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2721:  8ed8                 mov ds, ax
2723:  a18cf6               mov ax, word ptr [0xf68c]
2726:  83e003               and ax, 3
2729:  83f801               cmp ax, 1
272C:  7704                 ja L0x2732
272E:  ff0e77f5             dec word ptr [0xf577]
2732:  810677f58002         add word ptr [0xf577], 0x280
2738:  813e77f5c0c1         cmp word ptr [0xf577], 0xc1c0
273E:  7212                 jb L0x2752
2740:  0e                   push cs
2741:  e8491f               call L0x468d
2744:  c7067bf50000         mov word ptr [0xf57b], 0
274A:  0e                   push cs
274B:  e80700               call L0x2755
274E:  0e                   push cs
274F:  e85100               call L0x27a3
2752:  1f                   pop ds
2753:  58                   pop ax
2754:  cb                   retf 
