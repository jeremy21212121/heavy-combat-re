FUNC 2635  size=127
2635:  50                   push ax
2636:  53                   push bx
2637:  1e                   push ds
2638:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
263B:  8ed8                 mov ds, ax
263D:  0e                   push cs
263E:  e8d7ff               call L0x2618
2641:  c7067bf50100         mov word ptr [0xf57b], 1
2647:  c70669f50100         mov word ptr [0xf569], 1
264D:  c7066bf50100         mov word ptr [0xf56b], 1
2653:  c7066df52300         mov word ptr [0xf56d], 0x23
2659:  c7066ff50500         mov word ptr [0xf56f], 5
265F:  a17ff5               mov ax, word ptr [0xf57f]
2662:  a371f5               mov word ptr [0xf571], ax
2665:  a373f5               mov word ptr [0xf573], ax
2668:  0e                   push cs
2669:  e8e83f               call L0x6654
266C:  83e30e               and bx, 0xe
266F:  8b8757f5             mov ax, word ptr [bx - 0xaa9]
2673:  a377f5               mov word ptr [0xf577], ax
2676:  ff0667f5             inc word ptr [0xf567]
267A:  833e67f503           cmp word ptr [0xf567], 3
267F:  722b                 jb L0x26ac
2681:  c70667f50000         mov word ptr [0xf567], 0
2687:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
268A:  8ed8                 mov ds, ax
268C:  8b1e10ae             mov bx, word ptr [0xae10]
2690:  81fbcd00             cmp bx, 0xcd
2694:  7205                 jb L0x269b
2696:  bbcd00               mov bx, 0xcd
2699:  eb08                 jmp L0x26a3
269B:  83fb28               cmp bx, 0x28
269E:  7703                 ja L0x26a3
26A0:  bb2800               mov bx, 0x28
26A3:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
26A6:  8ed8                 mov ds, ax
26A8:  891e77f5             mov word ptr [0xf577], bx
26AC:  0e                   push cs
26AD:  e85c1f               call L0x460c
26B0:  1f                   pop ds
26B1:  5b                   pop bx
26B2:  58                   pop ax
26B3:  cb                   retf 
