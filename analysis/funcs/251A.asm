FUNC 251A  size=39
251A:  50                   push ax
251B:  53                   push bx
251C:  1e                   push ds
251D:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2520:  8ed8                 mov ds, ax
2522:  0e                   push cs
2523:  e8d7ff               call L0x24fd
2526:  c70683f50100         mov word ptr [0xf583], 1
252C:  c7068bf51e00         mov word ptr [0xf58b], 0x1e
2532:  c70689f53c01         mov word ptr [0xf589], 0x13c
2538:  c606f5f500           mov byte ptr [0xf5f5], 0
253D:  1f                   pop ds
253E:  5b                   pop bx
253F:  58                   pop ax
2540:  cb                   retf 
