FUNC 3C82  size=116
3C82:  50                   push ax
3C83:  1e                   push ds
3C84:  53                   push bx
3C85:  56                   push si
3C86:  57                   push di
3C87:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
3C8A:  8ed8                 mov ds, ax
3C8C:  bf0000               mov di, 0
3C8F:  8b1e4ffa             mov bx, word ptr [0xfa4f]
3C93:  bf0000               mov di, 0
3C96:  83fb64               cmp bx, 0x64
3C99:  7208                 jb L0x3ca3
3C9B:  83eb64               sub bx, 0x64
3C9E:  83c702               add di, 2
3CA1:  ebf3                 jmp L0x3c96
3CA3:  8bb595fa             mov si, word ptr [di - 0x56b]
3CA7:  bf27ef               mov di, 0xef27
3CAA:  81ef4001             sub di, 0x140
3CAE:  0e                   push cs
3CAF:  e8f700               call L0x3da9
3CB2:  bf0000               mov di, 0
3CB5:  83fb0a               cmp bx, 0xa
3CB8:  7208                 jb L0x3cc2
3CBA:  83eb0a               sub bx, 0xa
3CBD:  83c702               add di, 2
3CC0:  ebf3                 jmp L0x3cb5
3CC2:  8bb595fa             mov si, word ptr [di - 0x56b]
3CC6:  bf2def               mov di, 0xef2d
3CC9:  81ef4001             sub di, 0x140
3CCD:  0e                   push cs
3CCE:  e8d800               call L0x3da9
3CD1:  bf0000               mov di, 0
3CD4:  83fb01               cmp bx, 1
3CD7:  7208                 jb L0x3ce1
3CD9:  83eb01               sub bx, 1
3CDC:  83c702               add di, 2
3CDF:  ebf3                 jmp L0x3cd4
3CE1:  8bb595fa             mov si, word ptr [di - 0x56b]
3CE5:  bf33ef               mov di, 0xef33
3CE8:  81ef4001             sub di, 0x140
3CEC:  0e                   push cs
3CED:  e8b900               call L0x3da9
3CF0:  5f                   pop di
3CF1:  5e                   pop si
3CF2:  5b                   pop bx
3CF3:  1f                   pop ds
3CF4:  58                   pop ax
3CF5:  cb                   retf 
