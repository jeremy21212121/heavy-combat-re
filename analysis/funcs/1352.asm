FUNC 1352  size=152
1352:  50                   push ax
1353:  1e                   push ds
1354:  51                   push cx
1355:  56                   push si
1356:  57                   push di
1357:  52                   push dx
1358:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
135B:  8ed8                 mov ds, ax
135D:  b2fa                 mov dl, 0xfa
135F:  0e                   push cs
1360:  e8d952               call L0x663c
1363:  33f6                 xor si, si
1365:  bf0000               mov di, 0
1368:  ba16f8               mov dx, 0xf816
136B:  0e                   push cs
136C:  e87851               call L0x64e7
136F:  0e                   push cs
1370:  e80752               call L0x657a
1373:  0e                   push cs
1374:  e8f050               call L0x6467
1377:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
137A:  8ed8                 mov ds, ax
137C:  be0200               mov si, 2
137F:  bf4015               mov di, 0x1540
1382:  ba7a30               mov dx, 0x307a
1385:  0e                   push cs
1386:  e85e51               call L0x64e7
1389:  0e                   push cs
138A:  e85d00               call L0x13ea
138D:  0e                   push cs
138E:  e8b450               call L0x6445
1391:  b90600               mov cx, 6
1394:  b2ff                 mov dl, 0xff
1396:  0e                   push cs
1397:  e8a252               call L0x663c
139A:  e2f8                 loop L0x1394
139C:  b400                 mov ah, 0
139E:  cd16                 int 0x16
13A0:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
13A3:  8ed8                 mov ds, ax
13A5:  33f6                 xor si, si
13A7:  bf0000               mov di, 0
13AA:  bac8f8               mov dx, 0xf8c8
13AD:  0e                   push cs
13AE:  e83651               call L0x64e7
13B1:  0e                   push cs
13B2:  e80e52               call L0x65c3
13B5:  b90600               mov cx, 6
13B8:  b2c8                 mov dl, 0xc8
13BA:  0e                   push cs
13BB:  e87e52               call L0x663c
13BE:  e2f8                 loop L0x13b8
13C0:  b400                 mov ah, 0
13C2:  cd16                 int 0x16
13C4:  33f6                 xor si, si
13C6:  bf0000               mov di, 0
13C9:  bad2f8               mov dx, 0xf8d2
13CC:  0e                   push cs
13CD:  e81751               call L0x64e7
13D0:  0e                   push cs
13D1:  e8ef51               call L0x65c3
13D4:  b90600               mov cx, 6
13D7:  b2c8                 mov dl, 0xc8
13D9:  0e                   push cs
13DA:  e85f52               call L0x663c
13DD:  e2f8                 loop L0x13d7
13DF:  b400                 mov ah, 0
13E1:  cd16                 int 0x16
13E3:  5a                   pop dx
13E4:  5f                   pop di
13E5:  5e                   pop si
13E6:  59                   pop cx
13E7:  1f                   pop ds
13E8:  58                   pop ax
13E9:  cb                   retf 
