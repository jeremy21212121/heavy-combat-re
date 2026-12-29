FUNC 2541  size=117
2541:  50                   push ax
2542:  1e                   push ds
2543:  56                   push si
2544:  57                   push di
2545:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2548:  8ed8                 mov ds, ax
254A:  a18cf6               mov ax, word ptr [0xf68c]
254D:  a90100               test ax, 1
2550:  7510                 jne L0x2562
2552:  8b3681f5             mov si, word ptr [0xf581]
2556:  0e                   push cs
2557:  e85c00               call L0x25b6
255A:  8b3e87f5             mov di, word ptr [0xf587]
255E:  0e                   push cs
255F:  e87300               call L0x25d5
2562:  833e89f500           cmp word ptr [0xf589], 0
2567:  742e                 je L0x2597
2569:  832e89f504           sub word ptr [0xf589], 4
256E:  813e89f51001         cmp word ptr [0xf589], 0x110
2574:  7506                 jne L0x257c
2576:  0e                   push cs
2577:  e8bd20               call L0x4637
257A:  eb35                 jmp L0x25b1
257C:  833e89f554           cmp word ptr [0xf589], 0x54
2581:  7506                 jne L0x2589
2583:  0e                   push cs
2584:  e8db20               call L0x4662
2587:  eb28                 jmp L0x25b1
2589:  833e89f500           cmp word ptr [0xf589], 0
258E:  7521                 jne L0x25b1
2590:  c606f5f500           mov byte ptr [0xf5f5], 0
2595:  eb1a                 jmp L0x25b1
2597:  803ef5f594           cmp byte ptr [0xf5f5], 0x94
259C:  720e                 jb L0x25ac
259E:  c70683f50000         mov word ptr [0xf583], 0
25A4:  c70679f50a00         mov word ptr [0xf579], 0xa
25AA:  eb05                 jmp L0x25b1
25AC:  8006f5f504           add byte ptr [0xf5f5], 4
25B1:  5f                   pop di
25B2:  5e                   pop si
25B3:  1f                   pop ds
25B4:  58                   pop ax
25B5:  cb                   retf 
