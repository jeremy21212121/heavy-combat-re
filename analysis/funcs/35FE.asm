FUNC 35FE  size=137
35FE:  50                   push ax
35FF:  51                   push cx
3600:  57                   push di
3601:  06                   push es
3602:  55                   push bp
3603:  52                   push dx
3604:  53                   push bx
3605:  1e                   push ds
3606:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
3609:  8ed8                 mov ds, ax
360B:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
360E:  8ec0                 mov es, ax
3610:  33c9                 xor cx, cx
3612:  bd7206               mov bp, 0x672
3615:  b232                 mov dl, 0x32
3617:  8a842887             mov al, byte ptr [si - 0x78d8]
361B:  46                   inc si
361C:  3cfe                 cmp al, 0xfe
361E:  7526                 jne L0x3646
3620:  8a8c2887             mov cl, byte ptr [si - 0x78d8]
3624:  46                   inc si
3625:  8a842887             mov al, byte ptr [si - 0x78d8]
3629:  46                   inc si
362A:  3cff                 cmp al, 0xff
362C:  7535                 jne L0x3663
362E:  47                   inc di
362F:  4d                   dec bp
3630:  feca                 dec dl
3632:  80fa00               cmp dl, 0
3635:  7506                 jne L0x363d
3637:  b232                 mov dl, 0x32
3639:  81c70e01             add di, 0x10e
363D:  83fd00               cmp bp, 0
3640:  743c                 je L0x367e
3642:  e2ea                 loop L0x362e
3644:  ebd1                 jmp L0x3617
3646:  3cff                 cmp al, 0xff
3648:  7403                 je L0x364d
364A:  268805               mov byte ptr es:[di], al
364D:  47                   inc di
364E:  4d                   dec bp
364F:  feca                 dec dl
3651:  80fa00               cmp dl, 0
3654:  7506                 jne L0x365c
3656:  b232                 mov dl, 0x32
3658:  81c70e01             add di, 0x10e
365C:  83fd00               cmp bp, 0
365F:  75b6                 jne L0x3617
3661:  eb1b                 jmp L0x367e
3663:  268805               mov byte ptr es:[di], al
3666:  47                   inc di
3667:  4d                   dec bp
3668:  feca                 dec dl
366A:  80fa00               cmp dl, 0
366D:  7506                 jne L0x3675
366F:  b232                 mov dl, 0x32
3671:  81c70e01             add di, 0x10e
3675:  83fd00               cmp bp, 0
3678:  7404                 je L0x367e
367A:  e2e7                 loop L0x3663
367C:  eb99                 jmp L0x3617
367E:  1f                   pop ds
367F:  5b                   pop bx
3680:  5a                   pop dx
3681:  5d                   pop bp
3682:  07                   pop es
3683:  5f                   pop di
3684:  59                   pop cx
3685:  58                   pop ax
3686:  cb                   retf 
