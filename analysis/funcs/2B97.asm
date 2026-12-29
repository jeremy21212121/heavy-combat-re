FUNC 2B97  size=74
2B97:  50                   push ax
2B98:  1e                   push ds
2B99:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2B9C:  8ed8                 mov ds, ax
2B9E:  0e                   push cs
2B9F:  e82c1a               call L0x45ce
2BA2:  c70639f50100         mov word ptr [0xf539], 1
2BA8:  c70625f50800         mov word ptr [0xf525], 8
2BAE:  c70629f50e00         mov word ptr [0xf529], 0xe
2BB4:  c7062bf50700         mov word ptr [0xf52b], 7
2BBA:  a141f5               mov ax, word ptr [0xf541]
2BBD:  a32df5               mov word ptr [0xf52d], ax
2BC0:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
2BC3:  8ed8                 mov ds, ax
2BC5:  0e                   push cs
2BC6:  e8b51b               call L0x477e
2BC9:  ff064ffa             inc word ptr [0xfa4f]
2BCD:  0e                   push cs
2BCE:  e85f16               call L0x4230
2BD1:  0e                   push cs
2BD2:  e8a716               call L0x427c
2BD5:  a153fa               mov ax, word ptr [0xfa53]
2BD8:  05f401               add ax, 0x1f4
2BDB:  a353fa               mov word ptr [0xfa53], ax
2BDE:  1f                   pop ds
2BDF:  58                   pop ax
2BE0:  cb                   retf 
