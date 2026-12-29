FUNC 625E  size=279
625E:  50                   push ax
625F:  56                   push si
6260:  57                   push di
6261:  53                   push bx
6262:  1e                   push ds
6263:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
6266:  8ed8                 mov ds, ax
6268:  833ebead03           cmp word ptr [0xadbe], 3
626D:  7207                 jb L0x6276
626F:  ff0ebead             dec word ptr [0xadbe]
6273:  e9f900               jmp L0x636f
6276:  833ec4ad00           cmp word ptr [0xadc4], 0
627B:  7406                 je L0x6283
627D:  ff0ec4ad             dec word ptr [0xadc4]
6281:  eb2f                 jmp L0x62b2
6283:  a1c6ad               mov ax, word ptr [0xadc6]
6286:  a3c4ad               mov word ptr [0xadc4], ax
6289:  8b36c8ad             mov si, word ptr [0xadc8]
628D:  8b3eccad             mov di, word ptr [0xadcc]
6291:  0e                   push cs
6292:  e830d9               call L0x3bc5
6295:  8936c8ad             mov word ptr [0xadc8], si
6299:  ff0ec0ad             dec word ptr [0xadc0]
629D:  833ec0ad00           cmp word ptr [0xadc0], 0
62A2:  751a                 jne L0x62be
62A4:  a1c2ad               mov ax, word ptr [0xadc2]
62A7:  a3c0ad               mov word ptr [0xadc0], ax
62AA:  a1caad               mov ax, word ptr [0xadca]
62AD:  a3c8ad               mov word ptr [0xadc8], ax
62B0:  eb0c                 jmp L0x62be
62B2:  8b36c8ad             mov si, word ptr [0xadc8]
62B6:  8b3eccad             mov di, word ptr [0xadcc]
62BA:  0e                   push cs
62BB:  e807d9               call L0x3bc5
62BE:  833ebead01           cmp word ptr [0xadbe], 1
62C3:  7569                 jne L0x632e
62C5:  813eccad4001         cmp word ptr [0xadcc], 0x140
62CB:  763e                 jbe L0x630b
62CD:  812eccad4001         sub word ptr [0xadcc], 0x140
62D3:  813eccad4001         cmp word ptr [0xadcc], 0x140
62D9:  0f869200             jbe L0x636f
62DD:  812eccad4001         sub word ptr [0xadcc], 0x140
62E3:  813eccad4001         cmp word ptr [0xadcc], 0x140
62E9:  0f868200             jbe L0x636f
62ED:  812eccad4001         sub word ptr [0xadcc], 0x140
62F3:  813eccad4001         cmp word ptr [0xadcc], 0x140
62F9:  7674                 jbe L0x636f
62FB:  812eccad4001         sub word ptr [0xadcc], 0x140
6301:  813eccad4001         cmp word ptr [0xadcc], 0x140
6307:  7666                 jbe L0x636f
6309:  eb64                 jmp L0x636f
630B:  8306bcad04           add word ptr [0xadbc], 4
6310:  833ebcad30           cmp word ptr [0xadbc], 0x30
6315:  7258                 jb L0x636f
6317:  c706bead1e00         mov word ptr [0xadbe], 0x1e
631D:  a188ad               mov ax, word ptr [0xad88]
6320:  a3c8ad               mov word ptr [0xadc8], ax
6323:  a3caad               mov word ptr [0xadca], ax
6326:  c706bcad3000         mov word ptr [0xadbc], 0x30
632C:  eb41                 jmp L0x636f
632E:  833ebcad00           cmp word ptr [0xadbc], 0
6333:  7535                 jne L0x636a
6335:  c706bead0000         mov word ptr [0xadbe], 0
633B:  0e                   push cs
633C:  e88ce1               call L0x44cb
633F:  0e                   push cs
6340:  e88cfd               call L0x60cf
6343:  0e                   push cs
6344:  e841ee               call L0x5188
6347:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
634A:  8ed8                 mov ds, ax
634C:  833e31f500           cmp word ptr [0xf531], 0
6351:  7404                 je L0x6357
6353:  0e                   push cs
6354:  e82fc7               call L0x2a86
6357:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
635A:  8ed8                 mov ds, ax
635C:  c70647fa1900         mov word ptr [0xfa47], 0x19
6362:  c7064bfa0a00         mov word ptr [0xfa4b], 0xa
6368:  eb05                 jmp L0x636f
636A:  832ebcad04           sub word ptr [0xadbc], 4
636F:  1f                   pop ds
6370:  5b                   pop bx
6371:  5f                   pop di
6372:  5e                   pop si
6373:  58                   pop ax
6374:  cb                   retf 
