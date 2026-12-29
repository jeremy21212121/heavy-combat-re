FUNC 2B0C  size=74
2B0C:  50                   push ax
2B0D:  1e                   push ds
2B0E:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2B11:  8ed8                 mov ds, ax
2B13:  0e                   push cs
2B14:  e8b71a               call L0x45ce
2B17:  c70639f50100         mov word ptr [0xf539], 1
2B1D:  c70625f50700         mov word ptr [0xf525], 7
2B23:  c70629f50400         mov word ptr [0xf529], 4
2B29:  c7062bf50400         mov word ptr [0xf52b], 4
2B2F:  a145f5               mov ax, word ptr [0xf545]
2B32:  a32df5               mov word ptr [0xf52d], ax
2B35:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
2B38:  8ed8                 mov ds, ax
2B3A:  0e                   push cs
2B3B:  e87a1b               call L0x46b8
2B3E:  ff064ffa             inc word ptr [0xfa4f]
2B42:  0e                   push cs
2B43:  e8ea16               call L0x4230
2B46:  0e                   push cs
2B47:  e83217               call L0x427c
2B4A:  a153fa               mov ax, word ptr [0xfa53]
2B4D:  05f401               add ax, 0x1f4
2B50:  a353fa               mov word ptr [0xfa53], ax
2B53:  1f                   pop ds
2B54:  58                   pop ax
2B55:  cb                   retf 
