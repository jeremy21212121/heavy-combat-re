FUNC 4FBD  size=198
4FBD:  50                   push ax
4FBE:  1e                   push ds
4FBF:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4FC2:  8ed8                 mov ds, ax
4FC4:  833eaead00           cmp word ptr [0xadae], 0
4FC9:  0f84af00             je L0x507c
4FCD:  a1b6ad               mov ax, word ptr [0xadb6]
4FD0:  83e003               and ax, 3
4FD3:  83f800               cmp ax, 0
4FD6:  7513                 jne L0x4feb
4FD8:  833eacad00           cmp word ptr [0xadac], 0
4FDD:  7507                 jne L0x4fe6
4FDF:  830610ae01           add word ptr [0xae10], 1
4FE4:  eb05                 jmp L0x4feb
4FE6:  832e10ae01           sub word ptr [0xae10], 1
4FEB:  ff0eaead             dec word ptr [0xadae]
4FEF:  833eaead3c           cmp word ptr [0xadae], 0x3c
4FF4:  7207                 jb L0x4ffd
4FF6:  832e12ae03           sub word ptr [0xae12], 3
4FFB:  eb7f                 jmp L0x507c
4FFD:  833eaead36           cmp word ptr [0xadae], 0x36
5002:  7207                 jb L0x500b
5004:  832e12ae02           sub word ptr [0xae12], 2
5009:  eb71                 jmp L0x507c
500B:  833eaead30           cmp word ptr [0xadae], 0x30
5010:  7207                 jb L0x5019
5012:  832e12ae01           sub word ptr [0xae12], 1
5017:  eb63                 jmp L0x507c
5019:  833eaead28           cmp word ptr [0xadae], 0x28
501E:  7207                 jb L0x5027
5020:  830612ae01           add word ptr [0xae12], 1
5025:  eb55                 jmp L0x507c
5027:  833eaead1e           cmp word ptr [0xadae], 0x1e
502C:  7207                 jb L0x5035
502E:  830612ae02           add word ptr [0xae12], 2
5033:  eb47                 jmp L0x507c
5035:  833eaead1a           cmp word ptr [0xadae], 0x1a
503A:  7504                 jne L0x5040
503C:  0e                   push cs
503D:  e83ef7               call L0x477e
5040:  833eaead19           cmp word ptr [0xadae], 0x19
5045:  7207                 jb L0x504e
5047:  832e12ae02           sub word ptr [0xae12], 2
504C:  eb2e                 jmp L0x507c
504E:  833eaead14           cmp word ptr [0xadae], 0x14
5053:  7207                 jb L0x505c
5055:  832e12ae01           sub word ptr [0xae12], 1
505A:  eb20                 jmp L0x507c
505C:  833eaead0f           cmp word ptr [0xadae], 0xf
5061:  7207                 jb L0x506a
5063:  830612ae01           add word ptr [0xae12], 1
5068:  eb12                 jmp L0x507c
506A:  833eaead00           cmp word ptr [0xadae], 0
506F:  7506                 jne L0x5077
5071:  0e                   push cs
5072:  e8dcf8               call L0x4951
5075:  eb05                 jmp L0x507c
5077:  830612ae01           add word ptr [0xae12], 1
507C:  0e                   push cs
507D:  e814f8               call L0x4894
5080:  1f                   pop ds
5081:  58                   pop ax
5082:  cb                   retf 
