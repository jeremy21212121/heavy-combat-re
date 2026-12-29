FUNC 1B29  size=135
1B29:  50                   push ax
1B2A:  1e                   push ds
1B2B:  56                   push si
1B2C:  57                   push di
1B2D:  52                   push dx
1B2E:  9a900ff406           lcall L0x6f4, 0xf90  ; RELOC (seg += load_seg)
1B33:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1B36:  8ed8                 mov ds, ax
1B38:  a14ffa               mov ax, word ptr [0xfa4f]
1B3B:  a34dfa               mov word ptr [0xfa4d], ax
1B3E:  ff064ffa             inc word ptr [0xfa4f]
1B42:  be0000               mov si, 0
1B45:  bf10a4               mov di, 0xa410
1B48:  ba75f8               mov dx, 0xf875
1B4B:  0e                   push cs
1B4C:  e89849               call L0x64e7
1B4F:  c70657fa0300         mov word ptr [0xfa57], 3
1B55:  33f6                 xor si, si
1B57:  bf0000               mov di, 0
1B5A:  ba16f8               mov dx, 0xf816
1B5D:  0e                   push cs
1B5E:  e88649               call L0x64e7
1B61:  0e                   push cs
1B62:  e8154a               call L0x657a
1B65:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
1B68:  8ed8                 mov ds, ax
1B6A:  be0200               mov si, 2
1B6D:  bf2887               mov di, 0x8728
1B70:  babef4               mov dx, 0xf4be
1B73:  0e                   push cs
1B74:  e87049               call L0x64e7
1B77:  c7068df50000         mov word ptr [0xf58d], 0
1B7D:  c70691f50800         mov word ptr [0xf591], 8
1B83:  c70693f50800         mov word ptr [0xf593], 8
1B89:  c70695f50800         mov word ptr [0xf595], 8
1B8F:  c7068ff55264         mov word ptr [0xf58f], 0x6452
1B95:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
1B98:  8ed8                 mov ds, ax
1B9A:  33f6                 xor si, si
1B9C:  bf4015               mov di, 0x1540
1B9F:  ba5a30               mov dx, 0x305a
1BA2:  0e                   push cs
1BA3:  e84149               call L0x64e7
1BA6:  0e                   push cs
1BA7:  e89b2c               call L0x4845
1BAA:  5a                   pop dx
1BAB:  5f                   pop di
1BAC:  5e                   pop si
1BAD:  1f                   pop ds
1BAE:  58                   pop ax
1BAF:  cb                   retf 
