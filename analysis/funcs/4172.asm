FUNC 4172  size=88
4172:  50                   push ax
4173:  1e                   push ds
4174:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
4177:  8ed8                 mov ds, ax
4179:  c70638f60100         mov word ptr [0xf638], 1
417F:  c7066ef60800         mov word ptr [0xf66e], 8
4185:  c70672f60c00         mov word ptr [0xf672], 0xc
418B:  c70674f60a00         mov word ptr [0xf674], 0xa
4191:  a104f6               mov ax, word ptr [0xf604]
4194:  a366f6               mov word ptr [0xf666], ax
4197:  c7066af60100         mov word ptr [0xf66a], 1
419D:  c7068af60100         mov word ptr [0xf68a], 1
41A3:  b8c74a               mov ax, 0x4ac7
41A6:  a368f6               mov word ptr [0xf668], ax
41A9:  0e                   push cs
41AA:  e8d105               call L0x477e
41AD:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
41B0:  8ed8                 mov ds, ax
41B2:  ff064ffa             inc word ptr [0xfa4f]
41B6:  0e                   push cs
41B7:  e87600               call L0x4230
41BA:  0e                   push cs
41BB:  e8be00               call L0x427c
41BE:  a153fa               mov ax, word ptr [0xfa53]
41C1:  05c800               add ax, 0xc8
41C4:  a353fa               mov word ptr [0xfa53], ax
41C7:  1f                   pop ds
41C8:  58                   pop ax
41C9:  cb                   retf 
