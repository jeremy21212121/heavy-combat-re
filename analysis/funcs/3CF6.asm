FUNC 3CF6  size=179
3CF6:  50                   push ax
3CF7:  1e                   push ds
3CF8:  53                   push bx
3CF9:  56                   push si
3CFA:  57                   push di
3CFB:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
3CFE:  8ed8                 mov ds, ax
3D00:  bf0000               mov di, 0
3D03:  8b1e53fa             mov bx, word ptr [0xfa53]
3D07:  81fb1027             cmp bx, 0x2710
3D0B:  7209                 jb L0x3d16
3D0D:  81eb1027             sub bx, 0x2710
3D11:  83c702               add di, 2
3D14:  ebf1                 jmp L0x3d07
3D16:  8bb595fa             mov si, word ptr [di - 0x56b]
3D1A:  bf5aef               mov di, 0xef5a
3D1D:  81ef4001             sub di, 0x140
3D21:  0e                   push cs
3D22:  e88400               call L0x3da9
3D25:  bf0000               mov di, 0
3D28:  81fbe803             cmp bx, 0x3e8
3D2C:  7209                 jb L0x3d37
3D2E:  81ebe803             sub bx, 0x3e8
3D32:  83c702               add di, 2
3D35:  ebf1                 jmp L0x3d28
3D37:  8bb595fa             mov si, word ptr [di - 0x56b]
3D3B:  bf60ef               mov di, 0xef60
3D3E:  81ef4001             sub di, 0x140
3D42:  0e                   push cs
3D43:  e86300               call L0x3da9
3D46:  bf0000               mov di, 0
3D49:  83fb64               cmp bx, 0x64
3D4C:  7208                 jb L0x3d56
3D4E:  83eb64               sub bx, 0x64
3D51:  83c702               add di, 2
3D54:  ebf3                 jmp L0x3d49
3D56:  8bb595fa             mov si, word ptr [di - 0x56b]
3D5A:  bf66ef               mov di, 0xef66
3D5D:  81ef4001             sub di, 0x140
3D61:  0e                   push cs
3D62:  e84400               call L0x3da9
3D65:  bf0000               mov di, 0
3D68:  83fb0a               cmp bx, 0xa
3D6B:  7208                 jb L0x3d75
3D6D:  83eb0a               sub bx, 0xa
3D70:  83c702               add di, 2
3D73:  ebf3                 jmp L0x3d68
3D75:  8bb595fa             mov si, word ptr [di - 0x56b]
3D79:  bf6cef               mov di, 0xef6c
3D7C:  81ef4001             sub di, 0x140
3D80:  0e                   push cs
3D81:  e82500               call L0x3da9
3D84:  bf0000               mov di, 0
3D87:  83fb01               cmp bx, 1
3D8A:  7208                 jb L0x3d94
3D8C:  83eb01               sub bx, 1
3D8F:  83c702               add di, 2
3D92:  ebf3                 jmp L0x3d87
3D94:  8bb595fa             mov si, word ptr [di - 0x56b]
3D98:  bf72ef               mov di, 0xef72
3D9B:  81ef4001             sub di, 0x140
3D9F:  0e                   push cs
3DA0:  e80600               call L0x3da9
3DA3:  5f                   pop di
3DA4:  5e                   pop si
3DA5:  5b                   pop bx
3DA6:  1f                   pop ds
3DA7:  58                   pop ax
3DA8:  cb                   retf 
