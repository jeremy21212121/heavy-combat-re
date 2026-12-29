FUNC 1F23  size=293
1F23:  50                   push ax
1F24:  52                   push dx
1F25:  56                   push si
1F26:  1e                   push ds
1F27:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1F2A:  8ed8                 mov ds, ax
1F2C:  833e4ffa00           cmp word ptr [0xfa4f], 0
1F31:  750d                 jne L0x1f40
1F33:  c70657fa0100         mov word ptr [0xfa57], 1
1F39:  0e                   push cs
1F3A:  e8e3fe               call L0x1e20
1F3D:  e90301               jmp L0x2043
1F40:  833e4dfa00           cmp word ptr [0xfa4d], 0
1F45:  740b                 je L0x1f52
1F47:  833e4ffa00           cmp word ptr [0xfa4f], 0
1F4C:  7504                 jne L0x1f52
1F4E:  0e                   push cs
1F4F:  e8f328               call L0x4845
1F52:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1F55:  8ed8                 mov ds, ax
1F57:  833e51fa64           cmp word ptr [0xfa51], 0x64
1F5C:  721e                 jb L0x1f7c
1F5E:  8b36cffa             mov si, word ptr [0xfacf]
1F62:  83fe00               cmp si, 0
1F65:  7402                 je L0x1f69
1F67:  d1e6                 shl si, 1
1F69:  8b84a9fa             mov ax, word ptr [si - 0x557]
1F6D:  8b36c9fa             mov si, word ptr [0xfac9]
1F71:  8936bdfa             mov word ptr [0xfabd], si
1F75:  a3bffa               mov word ptr [0xfabf], ax
1F78:  0e                   push cs
1F79:  e811fe               call L0x1d8d
1F7C:  833e51fa0a           cmp word ptr [0xfa51], 0xa
1F81:  721e                 jb L0x1fa1
1F83:  8b36cdfa             mov si, word ptr [0xfacd]
1F87:  83fe00               cmp si, 0
1F8A:  7402                 je L0x1f8e
1F8C:  d1e6                 shl si, 1
1F8E:  8b84a9fa             mov ax, word ptr [si - 0x557]
1F92:  8b36c7fa             mov si, word ptr [0xfac7]
1F96:  8936bdfa             mov word ptr [0xfabd], si
1F9A:  a3bffa               mov word ptr [0xfabf], ax
1F9D:  0e                   push cs
1F9E:  e8ecfd               call L0x1d8d
1FA1:  8b36cbfa             mov si, word ptr [0xfacb]
1FA5:  83fe00               cmp si, 0
1FA8:  7402                 je L0x1fac
1FAA:  d1e6                 shl si, 1
1FAC:  8b84a9fa             mov ax, word ptr [si - 0x557]
1FB0:  8b36c5fa             mov si, word ptr [0xfac5]
1FB4:  8936bdfa             mov word ptr [0xfabd], si
1FB8:  a3bffa               mov word ptr [0xfabf], ax
1FBB:  0e                   push cs
1FBC:  e8cefd               call L0x1d8d
1FBF:  833ec1fa00           cmp word ptr [0xfac1], 0
1FC4:  7406                 je L0x1fcc
1FC6:  ff0ec1fa             dec word ptr [0xfac1]
1FCA:  eb77                 jmp L0x2043
1FCC:  c706c1fa0700         mov word ptr [0xfac1], 7
1FD2:  0e                   push cs
1FD3:  e86f28               call L0x4845
1FD6:  833e51fa64           cmp word ptr [0xfa51], 0x64
1FDB:  7235                 jb L0x2012
1FDD:  ff06cffa             inc word ptr [0xfacf]
1FE1:  833ecffa0a           cmp word ptr [0xfacf], 0xa
1FE6:  7553                 jne L0x203b
1FE8:  c706cffa0000         mov word ptr [0xfacf], 0
1FEE:  ff06cdfa             inc word ptr [0xfacd]
1FF2:  833ecdfa0a           cmp word ptr [0xfacd], 0xa
1FF7:  7542                 jne L0x203b
1FF9:  c706cdfa0000         mov word ptr [0xfacd], 0
1FFF:  ff06cbfa             inc word ptr [0xfacb]
2003:  833ecbfa0a           cmp word ptr [0xfacb], 0xa
2008:  7531                 jne L0x203b
200A:  c706cbfa0900         mov word ptr [0xfacb], 9
2010:  eb29                 jmp L0x203b
2012:  833e51fa0a           cmp word ptr [0xfa51], 0xa
2017:  7211                 jb L0x202a
2019:  ff06cdfa             inc word ptr [0xfacd]
201D:  833ecdfa0a           cmp word ptr [0xfacd], 0xa
2022:  7517                 jne L0x203b
2024:  c706cdfa0000         mov word ptr [0xfacd], 0
202A:  ff06cbfa             inc word ptr [0xfacb]
202E:  833ecbfa0a           cmp word ptr [0xfacb], 0xa
2033:  7506                 jne L0x203b
2035:  c706cbfa0100         mov word ptr [0xfacb], 1
203B:  ff0651fa             inc word ptr [0xfa51]
203F:  ff0e4ffa             dec word ptr [0xfa4f]
2043:  1f                   pop ds
2044:  5e                   pop si
2045:  5a                   pop dx
2046:  58                   pop ax
2047:  cb                   retf 
