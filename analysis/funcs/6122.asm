FUNC 6122  size=165
6122:  50                   push ax
6123:  56                   push si
6124:  53                   push bx
6125:  1e                   push ds
6126:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
6129:  8ed8                 mov ds, ax
612B:  8b367cad             mov si, word ptr [0xad7c]
612F:  8b3ed2ad             mov di, word ptr [0xadd2]
6133:  0e                   push cs
6134:  e814fb               call L0x5c4b
6137:  833ed0ad37           cmp word ptr [0xadd0], 0x37
613C:  7208                 jb L0x6146
613E:  812ed2adc003         sub word ptr [0xadd2], 0x3c0
6144:  eb3a                 jmp L0x6180
6146:  833ed0ad2a           cmp word ptr [0xadd0], 0x2a
614B:  7208                 jb L0x6155
614D:  812ed2ad8002         sub word ptr [0xadd2], 0x280
6153:  eb2b                 jmp L0x6180
6155:  833ed0ad1e           cmp word ptr [0xadd0], 0x1e
615A:  7208                 jb L0x6164
615C:  812ed2ad4001         sub word ptr [0xadd2], 0x140
6162:  eb1c                 jmp L0x6180
6164:  833ed0ad0a           cmp word ptr [0xadd0], 0xa
6169:  7208                 jb L0x6173
616B:  8106d2ad4001         add word ptr [0xadd2], 0x140
6171:  eb0d                 jmp L0x6180
6173:  833ed0ad00           cmp word ptr [0xadd0], 0
6178:  7406                 je L0x6180
617A:  8106d2ad8002         add word ptr [0xadd2], 0x280
6180:  a1d0ad               mov ax, word ptr [0xadd0]
6183:  83e003               and ax, 3
6186:  83f800               cmp ax, 0
6189:  7505                 jne L0x6190
618B:  832ed2ad01           sub word ptr [0xadd2], 1
6190:  ff0ed0ad             dec word ptr [0xadd0]
6194:  833ed0ad00           cmp word ptr [0xadd0], 0
6199:  7527                 jne L0x61c2
619B:  0e                   push cs
619C:  e8a0e2               call L0x443f
619F:  0e                   push cs
61A0:  e802fe               call L0x5fa5
61A3:  0e                   push cs
61A4:  e824ef               call L0x50cb
61A7:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
61AA:  8ed8                 mov ds, ax
61AC:  833e31f500           cmp word ptr [0xf531], 0
61B1:  7404                 je L0x61b7
61B3:  0e                   push cs
61B4:  e812c9               call L0x2ac9
61B7:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
61BA:  8ed8                 mov ds, ax
61BC:  c70649fa1400         mov word ptr [0xfa49], 0x14
61C2:  1f                   pop ds
61C3:  5b                   pop bx
61C4:  5e                   pop si
61C5:  58                   pop ax
61C6:  cb                   retf 
