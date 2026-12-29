FUNC 23F7  size=87
23F7:  50                   push ax
23F8:  53                   push bx
23F9:  52                   push dx
23FA:  51                   push cx
23FB:  1e                   push ds
23FC:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
23FF:  8ed8                 mov ds, ax
2401:  833e1eae00           cmp word ptr [0xae1e], 0
2406:  7540                 jne L0x2448
2408:  8b1e10ae             mov bx, word ptr [0xae10]
240C:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
240F:  8ed8                 mov ds, ax
2411:  833ea1f500           cmp word ptr [0xf5a1], 0
2416:  7507                 jne L0x241f
2418:  83fb78               cmp bx, 0x78
241B:  772b                 ja L0x2448
241D:  eb0d                 jmp L0x242c
241F:  833ea1f501           cmp word ptr [0xf5a1], 1
2424:  7522                 jne L0x2448
2426:  81fb8200             cmp bx, 0x82
242A:  721c                 jb L0x2448
242C:  0e                   push cs
242D:  e8412b               call L0x4f71
2430:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
2433:  8ed8                 mov ds, ax
2435:  83f91e               cmp cx, 0x1e
2438:  7208                 jb L0x2442
243A:  c706acad0000         mov word ptr [0xadac], 0
2440:  eb06                 jmp L0x2448
2442:  c706acad0100         mov word ptr [0xadac], 1
2448:  1f                   pop ds
2449:  59                   pop cx
244A:  5a                   pop dx
244B:  5b                   pop bx
244C:  58                   pop ax
244D:  cb                   retf 
