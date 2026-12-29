FUNC 074B  size=33
074B:  50                   push ax
074C:  1e                   push ds
074D:  56                   push si
074E:  51                   push cx
074F:  57                   push di
0750:  52                   push dx
0751:  55                   push bp
0752:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0755:  8ed8                 mov ds, ax
0757:  be0000               mov si, 0
075A:  bf30f2               mov di, 0xf230
075D:  bac0f8               mov dx, 0xf8c0
0760:  0e                   push cs
0761:  e8835d               call L0x64e7
0764:  5d                   pop bp
0765:  5a                   pop dx
0766:  5f                   pop di
0767:  59                   pop cx
0768:  5e                   pop si
0769:  1f                   pop ds
076A:  58                   pop ax
076B:  cb                   retf 
