FUNC 3F71  size=330
3F71:  50                   push ax
3F72:  1e                   push ds
3F73:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
3F76:  8ed8                 mov ds, ax
3F78:  833e42f600           cmp word ptr [0xf642], 0
3F7D:  0f843301             je L0x40b4
3F81:  a18cf6               mov ax, word ptr [0xf68c]
3F84:  83e003               and ax, 3
3F87:  83f800               cmp ax, 0
3F8A:  7513                 jne L0x3f9f
3F8C:  833e44f600           cmp word ptr [0xf644], 0
3F91:  7507                 jne L0x3f9a
3F93:  830646f601           add word ptr [0xf646], 1
3F98:  eb05                 jmp L0x3f9f
3F9A:  832e46f601           sub word ptr [0xf646], 1
3F9F:  ff0e42f6             dec word ptr [0xf642]
3FA3:  833e42f650           cmp word ptr [0xf642], 0x50
3FA8:  722b                 jb L0x3fd5
3FAA:  833e48f600           cmp word ptr [0xf648], 0
3FAF:  7508                 jne L0x3fb9
3FB1:  830636f602           add word ptr [0xf636], 2
3FB6:  e9fb00               jmp L0x40b4
3FB9:  832e48f601           sub word ptr [0xf648], 1
3FBE:  833e48f600           cmp word ptr [0xf648], 0
3FC3:  7508                 jne L0x3fcd
3FC5:  830636f601           add word ptr [0xf636], 1
3FCA:  e9e700               jmp L0x40b4
3FCD:  832e48f601           sub word ptr [0xf648], 1
3FD2:  e9df00               jmp L0x40b4
3FD5:  833e42f641           cmp word ptr [0xf642], 0x41
3FDA:  7216                 jb L0x3ff2
3FDC:  833e48f600           cmp word ptr [0xf648], 0
3FE1:  7507                 jne L0x3fea
3FE3:  ff0636f6             inc word ptr [0xf636]
3FE7:  e9ca00               jmp L0x40b4
3FEA:  832e48f601           sub word ptr [0xf648], 1
3FEF:  e9c200               jmp L0x40b4
3FF2:  833e42f637           cmp word ptr [0xf642], 0x37
3FF7:  7217                 jb L0x4010
3FF9:  833e36f600           cmp word ptr [0xf636], 0
3FFE:  7508                 jne L0x4008
4000:  830648f601           add word ptr [0xf648], 1
4005:  e9ac00               jmp L0x40b4
4008:  832e36f601           sub word ptr [0xf636], 1
400D:  e9a400               jmp L0x40b4
4010:  833e42f623           cmp word ptr [0xf642], 0x23
4015:  7229                 jb L0x4040
4017:  833e36f600           cmp word ptr [0xf636], 0
401C:  7508                 jne L0x4026
401E:  830648f602           add word ptr [0xf648], 2
4023:  e98e00               jmp L0x40b4
4026:  832e36f601           sub word ptr [0xf636], 1
402B:  833e36f600           cmp word ptr [0xf636], 0
4030:  7507                 jne L0x4039
4032:  830648f601           add word ptr [0xf648], 1
4037:  eb7b                 jmp L0x40b4
4039:  832e36f601           sub word ptr [0xf636], 1
403E:  eb74                 jmp L0x40b4
4040:  833e42f61f           cmp word ptr [0xf642], 0x1f
4045:  7504                 jne L0x404b
4047:  0e                   push cs
4048:  e83307               call L0x477e
404B:  833e42f61e           cmp word ptr [0xf642], 0x1e
4050:  7227                 jb L0x4079
4052:  833e48f600           cmp word ptr [0xf648], 0
4057:  7507                 jne L0x4060
4059:  830636f602           add word ptr [0xf636], 2
405E:  eb54                 jmp L0x40b4
4060:  832e48f601           sub word ptr [0xf648], 1
4065:  833e48f600           cmp word ptr [0xf648], 0
406A:  7506                 jne L0x4072
406C:  ff0636f6             inc word ptr [0xf636]
4070:  eb42                 jmp L0x40b4
4072:  832e48f601           sub word ptr [0xf648], 1
4077:  eb3b                 jmp L0x40b4
4079:  833e42f619           cmp word ptr [0xf642], 0x19
407E:  7214                 jb L0x4094
4080:  833e48f600           cmp word ptr [0xf648], 0
4085:  7506                 jne L0x408d
4087:  ff0636f6             inc word ptr [0xf636]
408B:  eb27                 jmp L0x40b4
408D:  832e48f601           sub word ptr [0xf648], 1
4092:  eb20                 jmp L0x40b4
4094:  833e42f600           cmp word ptr [0xf642], 0
4099:  7506                 jne L0x40a1
409B:  0e                   push cs
409C:  e8c702               call L0x4366
409F:  eb13                 jmp L0x40b4
40A1:  833e36f600           cmp word ptr [0xf636], 0
40A6:  7507                 jne L0x40af
40A8:  830648f601           add word ptr [0xf648], 1
40AD:  eb05                 jmp L0x40b4
40AF:  832e36f601           sub word ptr [0xf636], 1
40B4:  0e                   push cs
40B5:  e83e00               call L0x40f6
40B8:  1f                   pop ds
40B9:  58                   pop ax
40BA:  cb                   retf 
