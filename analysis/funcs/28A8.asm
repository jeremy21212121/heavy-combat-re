FUNC 28A8  size=65
28A8:  50                   push ax
28A9:  56                   push si
28AA:  57                   push di
28AB:  52                   push dx
28AC:  1e                   push ds
28AD:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
28B0:  8ed8                 mov ds, ax
28B2:  be0000               mov si, 0
28B5:  bf2887               mov di, 0x8728
28B8:  ba8ef4               mov dx, 0xf48e
28BB:  0e                   push cs
28BC:  e8283c               call L0x64e7
28BF:  c7063bf50000         mov word ptr [0xf53b], 0
28C5:  c7063df55e0d         mov word ptr [0xf53d], 0xd5e
28CB:  c7063ff5331a         mov word ptr [0xf53f], 0x1a33
28D1:  c70641f56422         mov word ptr [0xf541], 0x2264
28D7:  c70643f5c73a         mov word ptr [0xf543], 0x3ac7
28DD:  c70645f5e94d         mov word ptr [0xf545], 0x4de9
28E3:  1f                   pop ds
28E4:  5a                   pop dx
28E5:  5f                   pop di
28E6:  5e                   pop si
28E7:  58                   pop ax
28E8:  cb                   retf 
