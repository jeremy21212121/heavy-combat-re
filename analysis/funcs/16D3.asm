FUNC 16D3  size=236
16D3:  50                   push ax
16D4:  1e                   push ds
16D5:  56                   push si
16D6:  52                   push dx
16D7:  51                   push cx
16D8:  57                   push di
16D9:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
16DC:  8ed8                 mov ds, ax
16DE:  33f6                 xor si, si
16E0:  bf0000               mov di, 0
16E3:  ba43f8               mov dx, 0xf843
16E6:  0e                   push cs
16E7:  e8fd4d               call L0x64e7
16EA:  0e                   push cs
16EB:  e8a44d               call L0x6492
16EE:  b2fa                 mov dl, 0xfa
16F0:  0e                   push cs
16F1:  e8484f               call L0x663c
16F4:  0e                   push cs
16F5:  e8cb4e               call L0x65c3
16F8:  0e                   push cs
16F9:  e8c8ff               call L0x16c4
16FC:  b400                 mov ah, 0
16FE:  cd16                 int 0x16
1700:  0e                   push cs
1701:  e88e4d               call L0x6492
1704:  b264                 mov dl, 0x64
1706:  0e                   push cs
1707:  e8324f               call L0x663c
170A:  0e                   push cs
170B:  e8b6ff               call L0x16c4
170E:  90                   nop 
170F:  33f6                 xor si, si
1711:  bf0000               mov di, 0
1714:  ba4df8               mov dx, 0xf84d
1717:  0e                   push cs
1718:  e8cc4d               call L0x64e7
171B:  0e                   push cs
171C:  e8734d               call L0x6492
171F:  b296                 mov dl, 0x96
1721:  0e                   push cs
1722:  e8174f               call L0x663c
1725:  0e                   push cs
1726:  e89a4e               call L0x65c3
1729:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
172C:  8ed8                 mov ds, ax
172E:  8b3670ad             mov si, word ptr [0xad70]
1732:  bf8a47               mov di, 0x478a
1735:  0e                   push cs
1736:  e8ea22               call L0x3a23
1739:  8b3672ad             mov si, word ptr [0xad72]
173D:  bfc761               mov di, 0x61c7
1740:  0e                   push cs
1741:  e8df22               call L0x3a23
1744:  8b3674ad             mov si, word ptr [0xad74]
1748:  bf8779               mov di, 0x7987
174B:  0e                   push cs
174C:  e8d422               call L0x3a23
174F:  8b3684ad             mov si, word ptr [0xad84]
1753:  bf8992               mov di, 0x9289
1756:  0e                   push cs
1757:  e8c922               call L0x3a23
175A:  8b3690ad             mov si, word ptr [0xad90]
175E:  bfc9ac               mov di, 0xacc9
1761:  0e                   push cs
1762:  e8be22               call L0x3a23
1765:  8b3680ad             mov si, word ptr [0xad80]
1769:  bf89c4               mov di, 0xc489
176C:  0e                   push cs
176D:  e8b322               call L0x3a23
1770:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1773:  8ed8                 mov ds, ax
1775:  0e                   push cs
1776:  e84bff               call L0x16c4
1779:  b400                 mov ah, 0
177B:  cd16                 int 0x16
177D:  0e                   push cs
177E:  e8114d               call L0x6492
1781:  b264                 mov dl, 0x64
1783:  0e                   push cs
1784:  e8b54e               call L0x663c
1787:  0e                   push cs
1788:  e839ff               call L0x16c4
178B:  90                   nop 
178C:  33f6                 xor si, si
178E:  bf0000               mov di, 0
1791:  ba58f8               mov dx, 0xf858
1794:  0e                   push cs
1795:  e84f4d               call L0x64e7
1798:  0e                   push cs
1799:  e8f64c               call L0x6492
179C:  b296                 mov dl, 0x96
179E:  0e                   push cs
179F:  e89a4e               call L0x663c
17A2:  0e                   push cs
17A3:  e81d4e               call L0x65c3
17A6:  b400                 mov ah, 0
17A8:  cd16                 int 0x16
17AA:  0e                   push cs
17AB:  e8e44c               call L0x6492
17AE:  b2fa                 mov dl, 0xfa
17B0:  0e                   push cs
17B1:  e8884e               call L0x663c
17B4:  0e                   push cs
17B5:  e80cff               call L0x16c4
17B8:  5f                   pop di
17B9:  59                   pop cx
17BA:  5a                   pop dx
17BB:  5e                   pop si
17BC:  1f                   pop ds
17BD:  58                   pop ax
17BE:  cb                   retf 
