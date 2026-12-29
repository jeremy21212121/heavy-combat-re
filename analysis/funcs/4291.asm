FUNC 4291  size=213
4291:  50                   push ax
4292:  51                   push cx
4293:  57                   push di
4294:  06                   push es
4295:  55                   push bp
4296:  52                   push dx
4297:  53                   push bx
4298:  1e                   push ds
4299:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
429C:  8ed8                 mov ds, ax
429E:  833e6af600           cmp word ptr [0xf66a], 0
42A3:  7509                 jne L0x42ae
42A5:  833e88f600           cmp word ptr [0xf688], 0
42AA:  0f84af00             je L0x435d
42AE:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
42B1:  8ec0                 mov es, ax
42B3:  8b3666f6             mov si, word ptr [0xf666]
42B7:  8b3e4af6             mov di, word ptr [0xf64a]
42BB:  33c9                 xor cx, cx
42BD:  bd1815               mov bp, 0x1518
42C0:  8b1e36f6             mov bx, word ptr [0xf636]
42C4:  b25a                 mov dl, 0x5a
42C6:  8a840000             mov al, byte ptr [si]
42CA:  46                   inc si
42CB:  3cfe                 cmp al, 0xfe
42CD:  7534                 jne L0x4303
42CF:  8a8c0000             mov cl, byte ptr [si]
42D3:  46                   inc si
42D4:  8a840000             mov al, byte ptr [si]
42D8:  46                   inc si
42D9:  3cff                 cmp al, 0xff
42DB:  7556                 jne L0x4333
42DD:  80fb00               cmp bl, 0
42E0:  7501                 jne L0x42e3
42E2:  47                   inc di
42E3:  4d                   dec bp
42E4:  feca                 dec dl
42E6:  80fa00               cmp dl, 0
42E9:  750f                 jne L0x42fa
42EB:  b25a                 mov dl, 0x5a
42ED:  80fb00               cmp bl, 0
42F0:  7404                 je L0x42f6
42F2:  fecb                 dec bl
42F4:  eb04                 jmp L0x42fa
42F6:  81c7e600             add di, 0xe6
42FA:  83fd00               cmp bp, 0
42FD:  745e                 je L0x435d
42FF:  e2dc                 loop L0x42dd
4301:  ebc3                 jmp L0x42c6
4303:  3cff                 cmp al, 0xff
4305:  7408                 je L0x430f
4307:  80fb00               cmp bl, 0
430A:  7503                 jne L0x430f
430C:  268805               mov byte ptr es:[di], al
430F:  80fb00               cmp bl, 0
4312:  7501                 jne L0x4315
4314:  47                   inc di
4315:  4d                   dec bp
4316:  feca                 dec dl
4318:  80fa00               cmp dl, 0
431B:  750f                 jne L0x432c
431D:  b25a                 mov dl, 0x5a
431F:  80fb00               cmp bl, 0
4322:  7404                 je L0x4328
4324:  fecb                 dec bl
4326:  eb04                 jmp L0x432c
4328:  81c7e600             add di, 0xe6
432C:  83fd00               cmp bp, 0
432F:  7595                 jne L0x42c6
4331:  eb2a                 jmp L0x435d
4333:  80fb00               cmp bl, 0
4336:  7504                 jne L0x433c
4338:  268805               mov byte ptr es:[di], al
433B:  47                   inc di
433C:  4d                   dec bp
433D:  feca                 dec dl
433F:  80fa00               cmp dl, 0
4342:  750f                 jne L0x4353
4344:  b25a                 mov dl, 0x5a
4346:  80fb00               cmp bl, 0
4349:  7404                 je L0x434f
434B:  fecb                 dec bl
434D:  eb04                 jmp L0x4353
434F:  81c7e600             add di, 0xe6
4353:  83fd00               cmp bp, 0
4356:  7405                 je L0x435d
4358:  e2d9                 loop L0x4333
435A:  e969ff               jmp L0x42c6
435D:  1f                   pop ds
435E:  5b                   pop bx
435F:  5a                   pop dx
4360:  5d                   pop bp
4361:  07                   pop es
4362:  5f                   pop di
4363:  59                   pop cx
4364:  58                   pop ax
4365:  cb                   retf 
