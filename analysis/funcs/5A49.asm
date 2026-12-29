FUNC 5A49  size=71
5A49:  50                   push ax
5A4A:  56                   push si
5A4B:  57                   push di
5A4C:  53                   push bx
5A4D:  1e                   push ds
5A4E:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
5A51:  8ed8                 mov ds, ax
5A53:  8b3614f6             mov si, word ptr [0xf614]
5A57:  8b3e2ef6             mov di, word ptr [0xf62e]
5A5B:  0e                   push cs
5A5C:  e8ee00               call L0x5b4d
5A5F:  81062ef6c003         add word ptr [0xf62e], 0x3c0
5A65:  813e2ef650c3         cmp word ptr [0xf62e], 0xc350
5A6B:  721d                 jb L0x5a8a
5A6D:  c70632f60000         mov word ptr [0xf632], 0
5A73:  0e                   push cs
5A74:  e8c8e9               call L0x443f
5A77:  0e                   push cs
5A78:  e81304               call L0x5e8e
5A7B:  0e                   push cs
5A7C:  e890f4               call L0x4f0f
5A7F:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
5A82:  8ed8                 mov ds, ax
5A84:  c70649fa1400         mov word ptr [0xfa49], 0x14
5A8A:  1f                   pop ds
5A8B:  5b                   pop bx
5A8C:  5f                   pop di
5A8D:  5e                   pop si
5A8E:  58                   pop ax
5A8F:  cb                   retf 
