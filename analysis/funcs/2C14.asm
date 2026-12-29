FUNC 2C14  size=80
2C14:  50                   push ax
2C15:  1e                   push ds
2C16:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2C19:  8ed8                 mov ds, ax
2C1B:  0e                   push cs
2C1C:  e8af19               call L0x45ce
2C1F:  c70639f50100         mov word ptr [0xf539], 1
2C25:  c70625f50800         mov word ptr [0xf525], 8
2C2B:  c70629f50e00         mov word ptr [0xf529], 0xe
2C31:  c7062bf50600         mov word ptr [0xf52b], 6
2C37:  a143f5               mov ax, word ptr [0xf543]
2C3A:  a32df5               mov word ptr [0xf52d], ax
2C3D:  0e                   push cs
2C3E:  e8211b               call L0x4762
2C41:  c70634f60f00         mov word ptr [0xf634], 0xf
2C47:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
2C4A:  8ed8                 mov ds, ax
2C4C:  ff064ffa             inc word ptr [0xfa4f]
2C50:  0e                   push cs
2C51:  e8dc15               call L0x4230
2C54:  0e                   push cs
2C55:  e82416               call L0x427c
2C58:  a153fa               mov ax, word ptr [0xfa53]
2C5B:  05c800               add ax, 0xc8
2C5E:  a353fa               mov word ptr [0xfa53], ax
2C61:  1f                   pop ds
2C62:  58                   pop ax
2C63:  cb                   retf 
