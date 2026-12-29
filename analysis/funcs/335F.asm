FUNC 335F  size=168
335F:  50                   push ax
3360:  1e                   push ds
3361:  53                   push bx
3362:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
3365:  8ed8                 mov ds, ax
3367:  833ec1f500           cmp word ptr [0xf5c1], 0
336C:  0f859300             jne L0x3403
3370:  833ebdf500           cmp word ptr [0xf5bd], 0
3375:  743a                 je L0x33b1
3377:  833eeff500           cmp word ptr [0xf5ef], 0
337C:  7413                 je L0x3391
337E:  832eeff502           sub word ptr [0xf5ef], 2
3383:  833eeff500           cmp word ptr [0xf5ef], 0
3388:  7579                 jne L0x3403
338A:  c606f5f500           mov byte ptr [0xf5f5], 0
338F:  eb72                 jmp L0x3403
3391:  803ef5f596           cmp byte ptr [0xf5f5], 0x96
3396:  7512                 jne L0x33aa
3398:  c706ebf50000         mov word ptr [0xf5eb], 0
339E:  c706edf50000         mov word ptr [0xf5ed], 0
33A4:  0e                   push cs
33A5:  e8a0ec               call L0x2048
33A8:  eb59                 jmp L0x3403
33AA:  8006f5f502           add byte ptr [0xf5f5], 2
33AF:  eb52                 jmp L0x3403
33B1:  833eeff501           cmp word ptr [0xf5ef], 1
33B6:  721c                 jb L0x33d4
33B8:  813eeff53c01         cmp word ptr [0xf5ef], 0x13c
33BE:  7731                 ja L0x33f1
33C0:  813eeff5aa00         cmp word ptr [0xf5ef], 0xaa
33C6:  7205                 jb L0x33cd
33C8:  8006f5f502           add byte ptr [0xf5f5], 2
33CD:  8306eff502           add word ptr [0xf5ef], 2
33D2:  eb2f                 jmp L0x3403
33D4:  803ef5f500           cmp byte ptr [0xf5f5], 0
33D9:  7407                 je L0x33e2
33DB:  802ef5f502           sub byte ptr [0xf5f5], 2
33E0:  eb21                 jmp L0x3403
33E2:  813eeff53e01         cmp word ptr [0xf5ef], 0x13e
33E8:  7407                 je L0x33f1
33EA:  8306eff502           add word ptr [0xf5ef], 2
33EF:  eb12                 jmp L0x3403
33F1:  c706ebf50000         mov word ptr [0xf5eb], 0
33F7:  c706edf50000         mov word ptr [0xf5ed], 0
33FD:  0e                   push cs
33FE:  e847ec               call L0x2048
3401:  eb00                 jmp L0x3403
3403:  5b                   pop bx
3404:  1f                   pop ds
3405:  58                   pop ax
3406:  cb                   retf 
