FUNC 32F2  size=109
32F2:  50                   push ax
32F3:  1e                   push ds
32F4:  51                   push cx
32F5:  53                   push bx
32F6:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
32F9:  8ed8                 mov ds, ax
32FB:  833ebdf500           cmp word ptr [0xf5bd], 0
3300:  742d                 je L0x332f
3302:  833eeff500           cmp word ptr [0xf5ef], 0
3307:  7420                 je L0x3329
3309:  b300                 mov bl, 0
330B:  a1eff5               mov ax, word ptr [0xf5ef]
330E:  3daa00               cmp ax, 0xaa
3311:  720c                 jb L0x331f
3313:  b94001               mov cx, 0x140
3316:  2bc8                 sub cx, ax
3318:  b89600               mov ax, 0x96
331B:  2bc1                 sub ax, cx
331D:  8ad8                 mov bl, al
331F:  881ef5f5             mov byte ptr [0xf5f5], bl
3323:  0e                   push cs
3324:  e83a02               call L0x3561
3327:  eb31                 jmp L0x335a
3329:  0e                   push cs
332A:  e87601               call L0x34a3
332D:  eb2b                 jmp L0x335a
332F:  833eeff500           cmp word ptr [0xf5ef], 0
3334:  7420                 je L0x3356
3336:  b300                 mov bl, 0
3338:  a1eff5               mov ax, word ptr [0xf5ef]
333B:  3daa00               cmp ax, 0xaa
333E:  720c                 jb L0x334c
3340:  b94001               mov cx, 0x140
3343:  2bc8                 sub cx, ax
3345:  b89600               mov ax, 0x96
3348:  2bc1                 sub ax, cx
334A:  8ad8                 mov bl, al
334C:  881ef5f5             mov byte ptr [0xf5f5], bl
3350:  0e                   push cs
3351:  e80d02               call L0x3561
3354:  eb04                 jmp L0x335a
3356:  0e                   push cs
3357:  e84901               call L0x34a3
335A:  5b                   pop bx
335B:  59                   pop cx
335C:  1f                   pop ds
335D:  58                   pop ax
335E:  cb                   retf 
