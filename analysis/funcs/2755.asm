FUNC 2755  size=78
2755:  50                   push ax
2756:  56                   push si
2757:  53                   push bx
2758:  1e                   push ds
2759:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
275C:  8ed8                 mov ds, ax
275E:  c7067df50100         mov word ptr [0xf57d], 1
2764:  8b1e77f5             mov bx, word ptr [0xf577]
2768:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
276B:  8ed8                 mov ds, ax
276D:  a118fa               mov ax, word ptr [0xfa18]
2770:  a33bfa               mov word ptr [0xfa3b], ax
2773:  c7063ffa0800         mov word ptr [0xfa3f], 8
2779:  c70641fa0500         mov word ptr [0xfa41], 5
277F:  c70643fa0400         mov word ptr [0xfa43], 4
2785:  81eb1432             sub bx, 0x3214
2789:  891e3dfa             mov word ptr [0xfa3d], bx
278D:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
2790:  8ed8                 mov ds, ax
2792:  c70647fa2d00         mov word ptr [0xfa47], 0x2d
2798:  c7064bfa1900         mov word ptr [0xfa4b], 0x19
279E:  1f                   pop ds
279F:  5b                   pop bx
27A0:  5e                   pop si
27A1:  58                   pop ax
27A2:  cb                   retf 
