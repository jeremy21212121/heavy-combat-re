FUNC 17BF  size=764
17BF:  50                   push ax
17C0:  1e                   push ds
17C1:  56                   push si
17C2:  52                   push dx
17C3:  51                   push cx
17C4:  57                   push di
17C5:  9a900ff406           lcall L0x6f4, 0xf90  ; RELOC (seg += load_seg)
17CA:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
17CD:  8ed8                 mov ds, ax
17CF:  b80100               mov ax, 1
17D2:  a3f1fc               mov word ptr [0xfcf1], ax
17D5:  33f6                 xor si, si
17D7:  bf8c87               mov di, 0x878c
17DA:  ba43fc               mov dx, 0xfc43
17DD:  0e                   push cs
17DE:  e8064d               call L0x64e7
17E1:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
17E4:  8ed8                 mov ds, ax
17E6:  33f6                 xor si, si
17E8:  bf0000               mov di, 0
17EB:  ba2cf8               mov dx, 0xf82c
17EE:  0e                   push cs
17EF:  e8f54c               call L0x64e7
17F2:  0e                   push cs
17F3:  e8844d               call L0x657a
17F6:  0e                   push cs
17F7:  e86d4c               call L0x6467
17FA:  0e                   push cs
17FB:  e80e4e               call L0x660c
17FE:  0e                   push cs
17FF:  e8434c               call L0x6445
1802:  0e                   push cs
1803:  e8b502               call L0x1abb
1806:  b400                 mov ah, 0
1808:  cd16                 int 0x16
180A:  80fc48               cmp ah, 0x48
180D:  7527                 jne L0x1836
180F:  0e                   push cs
1810:  e8452d               call L0x4558
1813:  833e16fa00           cmp word ptr [0xfa16], 0
1818:  7506                 jne L0x1820
181A:  c70616fa0600         mov word ptr [0xfa16], 6
1820:  ff0e16fa             dec word ptr [0xfa16]
1824:  0e                   push cs
1825:  e8524d               call L0x657a
1828:  0e                   push cs
1829:  e83b4c               call L0x6467
182C:  0e                   push cs
182D:  e8154c               call L0x6445
1830:  0e                   push cs
1831:  e88702               call L0x1abb
1834:  ebd0                 jmp L0x1806
1836:  80fc50               cmp ah, 0x50
1839:  7527                 jne L0x1862
183B:  0e                   push cs
183C:  e8192d               call L0x4558
183F:  ff0616fa             inc word ptr [0xfa16]
1843:  833e16fa06           cmp word ptr [0xfa16], 6
1848:  7206                 jb L0x1850
184A:  c70616fa0000         mov word ptr [0xfa16], 0
1850:  0e                   push cs
1851:  e8264d               call L0x657a
1854:  0e                   push cs
1855:  e80f4c               call L0x6467
1858:  0e                   push cs
1859:  e8e94b               call L0x6445
185C:  0e                   push cs
185D:  e85b02               call L0x1abb
1860:  eba4                 jmp L0x1806
1862:  80fc1c               cmp ah, 0x1c
1865:  759f                 jne L0x1806
1867:  833e16fa00           cmp word ptr [0xfa16], 0
186C:  0f844402             je L0x1ab4
1870:  833e16fa01           cmp word ptr [0xfa16], 1
1875:  0f85e900             jne L0x1962
1879:  33f6                 xor si, si
187B:  bf0000               mov di, 0
187E:  ba43f8               mov dx, 0xf843
1881:  0e                   push cs
1882:  e8624c               call L0x64e7
1885:  0e                   push cs
1886:  e8f14c               call L0x657a
1889:  0e                   push cs
188A:  e8da4b               call L0x6467
188D:  0e                   push cs
188E:  e8014c               call L0x6492
1891:  b2fa                 mov dl, 0xfa
1893:  0e                   push cs
1894:  e8a54d               call L0x663c
1897:  0e                   push cs
1898:  e8aa4b               call L0x6445
189B:  0e                   push cs
189C:  e825fe               call L0x16c4
189F:  b400                 mov ah, 0
18A1:  cd16                 int 0x16
18A3:  0e                   push cs
18A4:  e8eb4b               call L0x6492
18A7:  b2fa                 mov dl, 0xfa
18A9:  0e                   push cs
18AA:  e88f4d               call L0x663c
18AD:  0e                   push cs
18AE:  e813fe               call L0x16c4
18B1:  90                   nop 
18B2:  33f6                 xor si, si
18B4:  bf0000               mov di, 0
18B7:  ba4df8               mov dx, 0xf84d
18BA:  0e                   push cs
18BB:  e8294c               call L0x64e7
18BE:  0e                   push cs
18BF:  e8b84c               call L0x657a
18C2:  0e                   push cs
18C3:  e8a14b               call L0x6467
18C6:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
18C9:  8ed8                 mov ds, ax
18CB:  8b3670ad             mov si, word ptr [0xad70]
18CF:  bf8a47               mov di, 0x478a
18D2:  0e                   push cs
18D3:  e86622               call L0x3b3c
18D6:  8b3672ad             mov si, word ptr [0xad72]
18DA:  bfc761               mov di, 0x61c7
18DD:  0e                   push cs
18DE:  e85b22               call L0x3b3c
18E1:  8b3674ad             mov si, word ptr [0xad74]
18E5:  bf8779               mov di, 0x7987
18E8:  0e                   push cs
18E9:  e85022               call L0x3b3c
18EC:  8b3684ad             mov si, word ptr [0xad84]
18F0:  bf8992               mov di, 0x9289
18F3:  0e                   push cs
18F4:  e84522               call L0x3b3c
18F7:  8b3690ad             mov si, word ptr [0xad90]
18FB:  bfc9ac               mov di, 0xacc9
18FE:  0e                   push cs
18FF:  e83a22               call L0x3b3c
1902:  8b3680ad             mov si, word ptr [0xad80]
1906:  bf89c4               mov di, 0xc489
1909:  0e                   push cs
190A:  e82f22               call L0x3b3c
190D:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1910:  8ed8                 mov ds, ax
1912:  0e                   push cs
1913:  e82f4b               call L0x6445
1916:  0e                   push cs
1917:  e8aafd               call L0x16c4
191A:  b400                 mov ah, 0
191C:  cd16                 int 0x16
191E:  0e                   push cs
191F:  e8704b               call L0x6492
1922:  b2fa                 mov dl, 0xfa
1924:  0e                   push cs
1925:  e8144d               call L0x663c
1928:  0e                   push cs
1929:  e898fd               call L0x16c4
192C:  90                   nop 
192D:  33f6                 xor si, si
192F:  bf0000               mov di, 0
1932:  ba58f8               mov dx, 0xf858
1935:  0e                   push cs
1936:  e8ae4b               call L0x64e7
1939:  0e                   push cs
193A:  e83d4c               call L0x657a
193D:  0e                   push cs
193E:  e8264b               call L0x6467
1941:  0e                   push cs
1942:  e8c74c               call L0x660c
1945:  0e                   push cs
1946:  e8fc4a               call L0x6445
1949:  0e                   push cs
194A:  e877fd               call L0x16c4
194D:  b400                 mov ah, 0
194F:  cd16                 int 0x16
1951:  0e                   push cs
1952:  e83d4b               call L0x6492
1955:  b2fa                 mov dl, 0xfa
1957:  0e                   push cs
1958:  e8e14c               call L0x663c
195B:  0e                   push cs
195C:  e865fd               call L0x16c4
195F:  e97ffe               jmp L0x17e1
1962:  833e16fa02           cmp word ptr [0xfa16], 2
1967:  0f85e300             jne L0x1a4e
196B:  33f6                 xor si, si
196D:  bf0000               mov di, 0
1970:  ba39f8               mov dx, 0xf839
1973:  0e                   push cs
1974:  e8704b               call L0x64e7
1977:  0e                   push cs
1978:  e8ff4b               call L0x657a
197B:  0e                   push cs
197C:  e8e84a               call L0x6467
197F:  0e                   push cs
1980:  e80f4b               call L0x6492
1983:  b2fa                 mov dl, 0xfa
1985:  0e                   push cs
1986:  e8b34c               call L0x663c
1989:  0e                   push cs
198A:  e8b84a               call L0x6445
198D:  0e                   push cs
198E:  e833fd               call L0x16c4
1991:  b500                 mov ch, 0
1993:  8a0e60fa             mov cl, byte ptr [0xfa60]
1997:  80e914               sub cl, 0x14
199A:  b800a0               mov ax, 0xa000
199D:  8ec0                 mov es, ax
199F:  bfa857               mov di, 0x57a8
19A2:  bef000               mov si, 0xf0
19A5:  268935               mov word ptr es:[di], si
19A8:  46                   inc si
19A9:  81c74001             add di, 0x140
19AD:  268935               mov word ptr es:[di], si
19B0:  46                   inc si
19B1:  81c74001             add di, 0x140
19B5:  268935               mov word ptr es:[di], si
19B8:  46                   inc si
19B9:  81c74001             add di, 0x140
19BD:  268935               mov word ptr es:[di], si
19C0:  46                   inc si
19C1:  81c74001             add di, 0x140
19C5:  268935               mov word ptr es:[di], si
19C8:  81ef0005             sub di, 0x500
19CC:  47                   inc di
19CD:  e2d3                 loop L0x19a2
19CF:  0e                   push cs
19D0:  e8f1fc               call L0x16c4
19D3:  b400                 mov ah, 0
19D5:  cd16                 int 0x16
19D7:  80fc4b               cmp ah, 0x4b
19DA:  751c                 jne L0x19f8
19DC:  803e60fa17           cmp byte ptr [0xfa60], 0x17
19E1:  72a6                 jb L0x1989
19E3:  fe0e60fa             dec byte ptr [0xfa60]
19E7:  fe0e60fa             dec byte ptr [0xfa60]
19EB:  b400                 mov ah, 0
19ED:  a060fa               mov al, byte ptr [0xfa60]
19F0:  50                   push ax
19F1:  9af408f406           lcall L0x6f4, 0x8f4  ; RELOC (seg += load_seg)
19F6:  eb91                 jmp L0x1989
19F8:  80fc4d               cmp ah, 0x4d
19FB:  751d                 jne L0x1a1a
19FD:  803e60fafd           cmp byte ptr [0xfa60], 0xfd
1A02:  7785                 ja L0x1989
1A04:  fe0660fa             inc byte ptr [0xfa60]
1A08:  fe0660fa             inc byte ptr [0xfa60]
1A0C:  b400                 mov ah, 0
1A0E:  a060fa               mov al, byte ptr [0xfa60]
1A11:  50                   push ax
1A12:  9af408f406           lcall L0x6f4, 0x8f4  ; RELOC (seg += load_seg)
1A17:  e96fff               jmp L0x1989
1A1A:  80fc1c               cmp ah, 0x1c
1A1D:  7519                 jne L0x1a38
1A1F:  b400                 mov ah, 0
1A21:  a060fa               mov al, byte ptr [0xfa60]
1A24:  50                   push ax
1A25:  9af408f406           lcall L0x6f4, 0x8f4  ; RELOC (seg += load_seg)
1A2A:  0e                   push cs
1A2B:  e89d2a               call L0x44cb
1A2E:  b2fa                 mov dl, 0xfa
1A30:  0e                   push cs
1A31:  e8084c               call L0x663c
1A34:  0e                   push cs
1A35:  e88cfc               call L0x16c4
1A38:  80fc01               cmp ah, 1
1A3B:  7596                 jne L0x19d3
1A3D:  0e                   push cs
1A3E:  e8514a               call L0x6492
1A41:  b2fa                 mov dl, 0xfa
1A43:  0e                   push cs
1A44:  e8f54b               call L0x663c
1A47:  0e                   push cs
1A48:  e879fc               call L0x16c4
1A4B:  e993fd               jmp L0x17e1
1A4E:  833e16fa03           cmp word ptr [0xfa16], 3
1A53:  7508                 jne L0x1a5d
1A55:  c70614fa0000         mov word ptr [0xfa14], 0
1A5B:  eb57                 jmp L0x1ab4
1A5D:  833e16fa04           cmp word ptr [0xfa16], 4
1A62:  7541                 jne L0x1aa5
1A64:  0e                   push cs
1A65:  e82a4a               call L0x6492
1A68:  b2fa                 mov dl, 0xfa
1A6A:  0e                   push cs
1A6B:  e8ce4b               call L0x663c
1A6E:  0e                   push cs
1A6F:  e852fc               call L0x16c4
1A72:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
1A75:  8ed8                 mov ds, ax
1A77:  be0200               mov si, 2
1A7A:  bf4015               mov di, 0x1540
1A7D:  ba6530               mov dx, 0x3065
1A80:  0e                   push cs
1A81:  e8634a               call L0x64e7
1A84:  0e                   push cs
1A85:  e8254a               call L0x64ad
1A88:  0e                   push cs
1A89:  e85ef9               call L0x13ea
1A8C:  0e                   push cs
1A8D:  e8b549               call L0x6445
1A90:  b400                 mov ah, 0
1A92:  cd16                 int 0x16
1A94:  0e                   push cs
1A95:  e8fa49               call L0x6492
1A98:  b2fa                 mov dl, 0xfa
1A9A:  0e                   push cs
1A9B:  e89e4b               call L0x663c
1A9E:  0e                   push cs
1A9F:  e822fc               call L0x16c4
1AA2:  e93cfd               jmp L0x17e1
1AA5:  833e16fa05           cmp word ptr [0xfa16], 5
1AAA:  0f8558fd             jne L0x1806
1AAE:  c70610fa0100         mov word ptr [0xfa10], 1
1AB4:  5f                   pop di
1AB5:  59                   pop cx
1AB6:  5a                   pop dx
1AB7:  5e                   pop si
1AB8:  1f                   pop ds
1AB9:  58                   pop ax
1ABA:  cb                   retf 
