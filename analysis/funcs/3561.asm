FUNC 3561  size=157
3561:  50                   push ax
3562:  51                   push cx
3563:  57                   push di
3564:  06                   push es
3565:  55                   push bp
3566:  52                   push dx
3567:  53                   push bx
3568:  0fa8                 push gs
356A:  0fa0                 push fs
356C:  1e                   push ds
356D:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
3570:  8ed8                 mov ds, ax
3572:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
3575:  8ec0                 mov es, ax
3577:  8a1ef5f5             mov bl, byte ptr [0xf5f5]
357B:  33c9                 xor cx, cx
357D:  bd983a               mov bp, 0x3a98
3580:  b296                 mov dl, 0x96
3582:  8a842887             mov al, byte ptr [si - 0x78d8]
3586:  46                   inc si
3587:  3cfe                 cmp al, 0xfe
3589:  7526                 jne L0x35b1
358B:  8a8c2887             mov cl, byte ptr [si - 0x78d8]
358F:  46                   inc si
3590:  8a842887             mov al, byte ptr [si - 0x78d8]
3594:  46                   inc si
3595:  3cff                 cmp al, 0xff
3597:  7539                 jne L0x35d2
3599:  47                   inc di
359A:  4d                   dec bp
359B:  feca                 dec dl
359D:  80fa00               cmp dl, 0
35A0:  7506                 jne L0x35a8
35A2:  b296                 mov dl, 0x96
35A4:  81c7aa00             add di, 0xaa
35A8:  83fd00               cmp bp, 0
35AB:  7444                 je L0x35f1
35AD:  e2ea                 loop L0x3599
35AF:  ebd1                 jmp L0x3582
35B1:  3cff                 cmp al, 0xff
35B3:  7407                 je L0x35bc
35B5:  38da                 cmp dl, bl
35B7:  7603                 jbe L0x35bc
35B9:  268805               mov byte ptr es:[di], al
35BC:  47                   inc di
35BD:  4d                   dec bp
35BE:  feca                 dec dl
35C0:  80fa00               cmp dl, 0
35C3:  7506                 jne L0x35cb
35C5:  b296                 mov dl, 0x96
35C7:  81c7aa00             add di, 0xaa
35CB:  83fd00               cmp bp, 0
35CE:  75b2                 jne L0x3582
35D0:  eb1f                 jmp L0x35f1
35D2:  38da                 cmp dl, bl
35D4:  7603                 jbe L0x35d9
35D6:  268805               mov byte ptr es:[di], al
35D9:  47                   inc di
35DA:  4d                   dec bp
35DB:  feca                 dec dl
35DD:  80fa00               cmp dl, 0
35E0:  7506                 jne L0x35e8
35E2:  b296                 mov dl, 0x96
35E4:  81c7aa00             add di, 0xaa
35E8:  83fd00               cmp bp, 0
35EB:  7404                 je L0x35f1
35ED:  e2e3                 loop L0x35d2
35EF:  eb91                 jmp L0x3582
35F1:  1f                   pop ds
35F2:  0fa1                 pop fs
35F4:  0fa9                 pop gs
35F6:  5b                   pop bx
35F7:  5a                   pop dx
35F8:  5d                   pop bp
35F9:  07                   pop es
35FA:  5f                   pop di
35FB:  59                   pop cx
35FC:  58                   pop ax
35FD:  cb                   retf 
