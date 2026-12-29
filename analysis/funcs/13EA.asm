FUNC 13EA  size=143
13EA:  50                   push ax
13EB:  51                   push cx
13EC:  57                   push di
13ED:  06                   push es
13EE:  55                   push bp
13EF:  52                   push dx
13F0:  53                   push bx
13F1:  1e                   push ds
13F2:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
13F5:  8ed8                 mov ds, ax
13F7:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
13FA:  8ec0                 mov es, ax
13FC:  be0000               mov si, 0
13FF:  bfde48               mov di, 0x48de
1402:  33c9                 xor cx, cx
1404:  bd983a               mov bp, 0x3a98
1407:  b296                 mov dl, 0x96
1409:  8a844015             mov al, byte ptr [si + 0x1540]
140D:  46                   inc si
140E:  3cfe                 cmp al, 0xfe
1410:  7526                 jne L0x1438
1412:  8a8c4015             mov cl, byte ptr [si + 0x1540]
1416:  46                   inc si
1417:  8a844015             mov al, byte ptr [si + 0x1540]
141B:  46                   inc si
141C:  3cff                 cmp al, 0xff
141E:  7535                 jne L0x1455
1420:  47                   inc di
1421:  4d                   dec bp
1422:  feca                 dec dl
1424:  80fa00               cmp dl, 0
1427:  7506                 jne L0x142f
1429:  b296                 mov dl, 0x96
142B:  81c7aa00             add di, 0xaa
142F:  83fd00               cmp bp, 0
1432:  743c                 je L0x1470
1434:  e2ea                 loop L0x1420
1436:  ebd1                 jmp L0x1409
1438:  3cff                 cmp al, 0xff
143A:  7403                 je L0x143f
143C:  268805               mov byte ptr es:[di], al
143F:  47                   inc di
1440:  4d                   dec bp
1441:  feca                 dec dl
1443:  80fa00               cmp dl, 0
1446:  7506                 jne L0x144e
1448:  b296                 mov dl, 0x96
144A:  81c7aa00             add di, 0xaa
144E:  83fd00               cmp bp, 0
1451:  75b6                 jne L0x1409
1453:  eb1b                 jmp L0x1470
1455:  268805               mov byte ptr es:[di], al
1458:  47                   inc di
1459:  4d                   dec bp
145A:  feca                 dec dl
145C:  80fa00               cmp dl, 0
145F:  7506                 jne L0x1467
1461:  b296                 mov dl, 0x96
1463:  81c7aa00             add di, 0xaa
1467:  83fd00               cmp bp, 0
146A:  7404                 je L0x1470
146C:  e2e7                 loop L0x1455
146E:  eb99                 jmp L0x1409
1470:  1f                   pop ds
1471:  5b                   pop bx
1472:  5a                   pop dx
1473:  5d                   pop bp
1474:  07                   pop es
1475:  5f                   pop di
1476:  59                   pop cx
1477:  58                   pop ax
1478:  cb                   retf 
