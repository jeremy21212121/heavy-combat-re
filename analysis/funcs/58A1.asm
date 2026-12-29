FUNC 58A1  size=149
58A1:  50                   push ax
58A2:  56                   push si
58A3:  53                   push bx
58A4:  1e                   push ds
58A5:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
58A8:  8ed8                 mov ds, ax
58AA:  8b360cf6             mov si, word ptr [0xf60c]
58AE:  8b3e3ef6             mov di, word ptr [0xf63e]
58B2:  0e                   push cs
58B3:  e89702               call L0x5b4d
58B6:  833e3af648           cmp word ptr [0xf63a], 0x48
58BB:  7208                 jb L0x58c5
58BD:  812e3ef68002         sub word ptr [0xf63e], 0x280
58C3:  eb3a                 jmp L0x58ff
58C5:  833e3af643           cmp word ptr [0xf63a], 0x43
58CA:  7208                 jb L0x58d4
58CC:  812e3ef64001         sub word ptr [0xf63e], 0x140
58D2:  eb2b                 jmp L0x58ff
58D4:  833e3af63c           cmp word ptr [0xf63a], 0x3c
58D9:  7208                 jb L0x58e3
58DB:  81063ef64001         add word ptr [0xf63e], 0x140
58E1:  eb1c                 jmp L0x58ff
58E3:  833e3af632           cmp word ptr [0xf63a], 0x32
58E8:  7208                 jb L0x58f2
58EA:  81063ef68002         add word ptr [0xf63e], 0x280
58F0:  eb0d                 jmp L0x58ff
58F2:  833e3af600           cmp word ptr [0xf63a], 0
58F7:  7406                 je L0x58ff
58F9:  81063ef6c003         add word ptr [0xf63e], 0x3c0
58FF:  a18cf6               mov ax, word ptr [0xf68c]
5902:  83e003               and ax, 3
5905:  83f800               cmp ax, 0
5908:  7505                 jne L0x590f
590A:  83063ef601           add word ptr [0xf63e], 1
590F:  ff0e3af6             dec word ptr [0xf63a]
5913:  833e3af600           cmp word ptr [0xf63a], 0
5918:  7517                 jne L0x5931
591A:  0e                   push cs
591B:  e821eb               call L0x443f
591E:  0e                   push cs
591F:  e82f05               call L0x5e51
5922:  0e                   push cs
5923:  e833f5               call L0x4e59
5926:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
5929:  8ed8                 mov ds, ax
592B:  c70649fa1400         mov word ptr [0xfa49], 0x14
5931:  1f                   pop ds
5932:  5b                   pop bx
5933:  5e                   pop si
5934:  58                   pop ax
5935:  cb                   retf 
