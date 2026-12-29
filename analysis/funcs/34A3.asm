FUNC 34A3  size=190
34A3:  50                   push ax
34A4:  51                   push cx
34A5:  57                   push di
34A6:  06                   push es
34A7:  55                   push bp
34A8:  52                   push dx
34A9:  53                   push bx
34AA:  1e                   push ds
34AB:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
34AE:  8ed8                 mov ds, ax
34B0:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
34B3:  8ec0                 mov es, ax
34B5:  bbaa00               mov bx, 0xaa
34B8:  b400                 mov ah, 0
34BA:  a0f5f5               mov al, byte ptr [0xf5f5]
34BD:  03d8                 add bx, ax
34BF:  8a26f5f5             mov ah, byte ptr [0xf5f5]
34C3:  33c9                 xor cx, cx
34C5:  bd983a               mov bp, 0x3a98
34C8:  b296                 mov dl, 0x96
34CA:  8a842887             mov al, byte ptr [si - 0x78d8]
34CE:  46                   inc si
34CF:  3cfe                 cmp al, 0xfe
34D1:  7531                 jne L0x3504
34D3:  8a8c2887             mov cl, byte ptr [si - 0x78d8]
34D7:  46                   inc si
34D8:  8a842887             mov al, byte ptr [si - 0x78d8]
34DC:  46                   inc si
34DD:  3cff                 cmp al, 0xff
34DF:  7550                 jne L0x3531
34E1:  80fc00               cmp ah, 0
34E4:  7503                 jne L0x34e9
34E6:  47                   inc di
34E7:  eb02                 jmp L0x34eb
34E9:  fecc                 dec ah
34EB:  4d                   dec bp
34EC:  feca                 dec dl
34EE:  80fa00               cmp dl, 0
34F1:  7508                 jne L0x34fb
34F3:  8a26f5f5             mov ah, byte ptr [0xf5f5]
34F7:  b296                 mov dl, 0x96
34F9:  03fb                 add di, bx
34FB:  83fd00               cmp bp, 0
34FE:  7458                 je L0x3558
3500:  e2df                 loop L0x34e1
3502:  ebc6                 jmp L0x34ca
3504:  3cff                 cmp al, 0xff
3506:  7408                 je L0x3510
3508:  80fc00               cmp ah, 0
350B:  7503                 jne L0x3510
350D:  268805               mov byte ptr es:[di], al
3510:  80fc00               cmp ah, 0
3513:  7404                 je L0x3519
3515:  fecc                 dec ah
3517:  eb01                 jmp L0x351a
3519:  47                   inc di
351A:  4d                   dec bp
351B:  feca                 dec dl
351D:  80fa00               cmp dl, 0
3520:  7508                 jne L0x352a
3522:  8a26f5f5             mov ah, byte ptr [0xf5f5]
3526:  b296                 mov dl, 0x96
3528:  03fb                 add di, bx
352A:  83fd00               cmp bp, 0
352D:  759b                 jne L0x34ca
352F:  eb27                 jmp L0x3558
3531:  80fc00               cmp ah, 0
3534:  7506                 jne L0x353c
3536:  268805               mov byte ptr es:[di], al
3539:  47                   inc di
353A:  eb02                 jmp L0x353e
353C:  fecc                 dec ah
353E:  4d                   dec bp
353F:  feca                 dec dl
3541:  80fa00               cmp dl, 0
3544:  7508                 jne L0x354e
3546:  8a26f5f5             mov ah, byte ptr [0xf5f5]
354A:  b296                 mov dl, 0x96
354C:  03fb                 add di, bx
354E:  83fd00               cmp bp, 0
3551:  7405                 je L0x3558
3553:  e2dc                 loop L0x3531
3555:  e972ff               jmp L0x34ca
3558:  1f                   pop ds
3559:  5b                   pop bx
355A:  5a                   pop dx
355B:  5d                   pop bp
355C:  07                   pop es
355D:  5f                   pop di
355E:  59                   pop cx
355F:  58                   pop ax
3560:  cb                   retf 
