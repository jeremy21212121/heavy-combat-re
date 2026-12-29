FUNC 5F1D  size=136
5F1D:  50                   push ax
5F1E:  56                   push si
5F1F:  53                   push bx
5F20:  1e                   push ds
5F21:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
5F24:  8ed8                 mov ds, ax
5F26:  833e35fa00           cmp word ptr [0xfa35], 0
5F2B:  742c                 je L0x5f59
5F2D:  ff0e35fa             dec word ptr [0xfa35]
5F31:  8b362ffa             mov si, word ptr [0xfa2f]
5F35:  8b3e31fa             mov di, word ptr [0xfa31]
5F39:  b300                 mov bl, 0
5F3B:  0e                   push cs
5F3C:  e859fe               call L0x5d98
5F3F:  833e1cfa00           cmp word ptr [0xfa1c], 0
5F44:  745a                 je L0x5fa0
5F46:  8b362ffa             mov si, word ptr [0xfa2f]
5F4A:  8b3e31fa             mov di, word ptr [0xfa31]
5F4E:  83c71e               add di, 0x1e
5F51:  b300                 mov bl, 0
5F53:  0e                   push cs
5F54:  e841fe               call L0x5d98
5F57:  eb47                 jmp L0x5fa0
5F59:  a137fa               mov ax, word ptr [0xfa37]
5F5C:  a335fa               mov word ptr [0xfa35], ax
5F5F:  8b362ffa             mov si, word ptr [0xfa2f]
5F63:  8b3e31fa             mov di, word ptr [0xfa31]
5F67:  b300                 mov bl, 0
5F69:  0e                   push cs
5F6A:  e82bfe               call L0x5d98
5F6D:  833e1cfa00           cmp word ptr [0xfa1c], 0
5F72:  7411                 je L0x5f85
5F74:  8b362ffa             mov si, word ptr [0xfa2f]
5F78:  8b3e31fa             mov di, word ptr [0xfa31]
5F7C:  83c71e               add di, 0x1e
5F7F:  b300                 mov bl, 0
5F81:  0e                   push cs
5F82:  e813fe               call L0x5d98
5F85:  89362ffa             mov word ptr [0xfa2f], si
5F89:  ff0e33fa             dec word ptr [0xfa33]
5F8D:  833e33fa00           cmp word ptr [0xfa33], 0
5F92:  750c                 jne L0x5fa0
5F94:  c7062dfa0000         mov word ptr [0xfa2d], 0
5F9A:  c7061cfa0000         mov word ptr [0xfa1c], 0
5FA0:  1f                   pop ds
5FA1:  5b                   pop bx
5FA2:  5e                   pop si
5FA3:  58                   pop ax
5FA4:  cb                   retf 
