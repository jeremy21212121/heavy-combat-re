FUNC 342D  size=118
342D:  50                   push ax
342E:  53                   push bx
342F:  51                   push cx
3430:  1e                   push ds
3431:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3434:  8ed8                 mov ds, ax
3436:  833e1cae00           cmp word ptr [0xae1c], 0
343B:  7461                 je L0x349e
343D:  833e2cae00           cmp word ptr [0xae2c], 0
3442:  7407                 je L0x344b
3444:  833e04ae05           cmp word ptr [0xae04], 5
3449:  7253                 jb L0x349e
344B:  833e1eae00           cmp word ptr [0xae1e], 0
3450:  754c                 jne L0x349e
3452:  8b1e10ae             mov bx, word ptr [0xae10]
3456:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
3459:  8ed8                 mov ds, ax
345B:  833ebdf500           cmp word ptr [0xf5bd], 0
3460:  7503                 jne L0x3465
3462:  83c34b               add bx, 0x4b
3465:  83c305               add bx, 5
3468:  b91900               mov cx, 0x19
346B:  a1eff5               mov ax, word ptr [0xf5ef]
346E:  83c064               add ax, 0x64
3471:  803ef5f500           cmp byte ptr [0xf5f5], 0
3476:  7419                 je L0x3491
3478:  803ef5f564           cmp byte ptr [0xf5f5], 0x64
347D:  771f                 ja L0x349e
347F:  833ebdf500           cmp word ptr [0xf5bd], 0
3484:  7507                 jne L0x348d
3486:  833eeff500           cmp word ptr [0xf5ef], 0
348B:  7704                 ja L0x3491
348D:  2a06f5f5             sub al, byte ptr [0xf5f5]
3491:  3bd8                 cmp bx, ax
3493:  7405                 je L0x349a
3495:  43                   inc bx
3496:  e2f9                 loop L0x3491
3498:  eb04                 jmp L0x349e
349A:  0e                   push cs
349B:  e82102               call L0x36bf
349E:  1f                   pop ds
349F:  59                   pop cx
34A0:  5b                   pop bx
34A1:  58                   pop ax
34A2:  cb                   retf 
