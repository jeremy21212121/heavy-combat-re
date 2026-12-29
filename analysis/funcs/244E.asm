FUNC 244E  size=175
244E:  50                   push ax
244F:  51                   push cx
2450:  57                   push di
2451:  06                   push es
2452:  55                   push bp
2453:  52                   push dx
2454:  53                   push bx
2455:  1e                   push ds
2456:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2459:  8ed8                 mov ds, ax
245B:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
245E:  8ec0                 mov es, ax
2460:  bbe600               mov bx, 0xe6
2463:  b400                 mov ah, 0
2465:  33c9                 xor cx, cx
2467:  bd1815               mov bp, 0x1518
246A:  b25a                 mov dl, 0x5a
246C:  8a842887             mov al, byte ptr [si - 0x78d8]
2470:  46                   inc si
2471:  3cfe                 cmp al, 0xfe
2473:  752f                 jne L0x24a4
2475:  8a8c2887             mov cl, byte ptr [si - 0x78d8]
2479:  46                   inc si
247A:  8a842887             mov al, byte ptr [si - 0x78d8]
247E:  46                   inc si
247F:  3cff                 cmp al, 0xff
2481:  754c                 jne L0x24cf
2483:  80fc00               cmp ah, 0
2486:  7503                 jne L0x248b
2488:  47                   inc di
2489:  eb02                 jmp L0x248d
248B:  fecc                 dec ah
248D:  4d                   dec bp
248E:  feca                 dec dl
2490:  80fa00               cmp dl, 0
2493:  7506                 jne L0x249b
2495:  b400                 mov ah, 0
2497:  b25a                 mov dl, 0x5a
2499:  03fb                 add di, bx
249B:  83fd00               cmp bp, 0
249E:  7454                 je L0x24f4
24A0:  e2e1                 loop L0x2483
24A2:  ebc8                 jmp L0x246c
24A4:  3cff                 cmp al, 0xff
24A6:  7408                 je L0x24b0
24A8:  80fc00               cmp ah, 0
24AB:  7503                 jne L0x24b0
24AD:  268805               mov byte ptr es:[di], al
24B0:  80fc00               cmp ah, 0
24B3:  7404                 je L0x24b9
24B5:  fecc                 dec ah
24B7:  eb01                 jmp L0x24ba
24B9:  47                   inc di
24BA:  4d                   dec bp
24BB:  feca                 dec dl
24BD:  80fa00               cmp dl, 0
24C0:  7506                 jne L0x24c8
24C2:  b400                 mov ah, 0
24C4:  b25a                 mov dl, 0x5a
24C6:  03fb                 add di, bx
24C8:  83fd00               cmp bp, 0
24CB:  759f                 jne L0x246c
24CD:  eb25                 jmp L0x24f4
24CF:  80fc00               cmp ah, 0
24D2:  7506                 jne L0x24da
24D4:  268805               mov byte ptr es:[di], al
24D7:  47                   inc di
24D8:  eb02                 jmp L0x24dc
24DA:  fecc                 dec ah
24DC:  4d                   dec bp
24DD:  feca                 dec dl
24DF:  80fa00               cmp dl, 0
24E2:  7506                 jne L0x24ea
24E4:  b400                 mov ah, 0
24E6:  b25a                 mov dl, 0x5a
24E8:  03fb                 add di, bx
24EA:  83fd00               cmp bp, 0
24ED:  7405                 je L0x24f4
24EF:  e2de                 loop L0x24cf
24F1:  e978ff               jmp L0x246c
24F4:  1f                   pop ds
24F5:  5b                   pop bx
24F6:  5a                   pop dx
24F7:  5d                   pop bp
24F8:  07                   pop es
24F9:  5f                   pop di
24FA:  59                   pop cx
24FB:  58                   pop ax
24FC:  cb                   retf 
