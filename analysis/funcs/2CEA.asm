FUNC 2CEA  size=140
2CEA:  50                   push ax
2CEB:  56                   push si
2CEC:  57                   push di
2CED:  52                   push dx
2CEE:  1e                   push ds
2CEF:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2CF2:  8ed8                 mov ds, ax
2CF4:  833ebdf500           cmp word ptr [0xf5bd], 0
2CF9:  742d                 je L0x2d28
2CFB:  be0000               mov si, 0
2CFE:  bf2887               mov di, 0x8728
2D01:  bac9f4               mov dx, 0xf4c9
2D04:  0e                   push cs
2D05:  e8df37               call L0x64e7
2D08:  c706b3f50000         mov word ptr [0xf5b3], 0
2D0E:  c706b5f5602f         mov word ptr [0xf5b5], 0x2f60
2D14:  c706b7f5a03f         mov word ptr [0xf5b7], 0x3fa0
2D1A:  c706b9f5c041         mov word ptr [0xf5b9], 0x41c0
2D20:  c706bbf58d59         mov word ptr [0xf5bb], 0x598d
2D26:  eb2b                 jmp L0x2d53
2D28:  be0000               mov si, 0
2D2B:  bf2887               mov di, 0x8728
2D2E:  bad2f4               mov dx, 0xf4d2
2D31:  0e                   push cs
2D32:  e8b237               call L0x64e7
2D35:  c706b3f50000         mov word ptr [0xf5b3], 0
2D3B:  c706b5f5542f         mov word ptr [0xf5b5], 0x2f54
2D41:  c706b7f5943f         mov word ptr [0xf5b7], 0x3f94
2D47:  c706b9f5b441         mov word ptr [0xf5b9], 0x41b4
2D4D:  c706bbf58759         mov word ptr [0xf5bb], 0x5987
2D53:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
2D56:  8ed8                 mov ds, ax
2D58:  33f6                 xor si, si
2D5A:  bf0000               mov di, 0
2D5D:  ba3930               mov dx, 0x3039
2D60:  0e                   push cs
2D61:  e88337               call L0x64e7
2D64:  33f6                 xor si, si
2D66:  bf3a0c               mov di, 0xc3a
2D69:  ba4330               mov dx, 0x3043
2D6C:  0e                   push cs
2D6D:  e87737               call L0x64e7
2D70:  1f                   pop ds
2D71:  5a                   pop dx
2D72:  5f                   pop di
2D73:  5e                   pop si
2D74:  58                   pop ax
2D75:  cb                   retf 
