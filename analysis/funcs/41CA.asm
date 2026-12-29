FUNC 41CA  size=102
41CA:  50                   push ax
41CB:  1e                   push ds
41CC:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
41CF:  8ed8                 mov ds, ax
41D1:  c70638f60100         mov word ptr [0xf638], 1
41D7:  c7066ef60500         mov word ptr [0xf66e], 5
41DD:  c70672f60500         mov word ptr [0xf672], 5
41E3:  c70674f61400         mov word ptr [0xf674], 0x14
41E9:  833e44f600           cmp word ptr [0xf644], 0
41EE:  7505                 jne L0x41f5
41F0:  a106f6               mov ax, word ptr [0xf606]
41F3:  eb03                 jmp L0x41f8
41F5:  a10ef6               mov ax, word ptr [0xf60e]
41F8:  a366f6               mov word ptr [0xf666], ax
41FB:  c7066af60100         mov word ptr [0xf66a], 1
4201:  c7068af60100         mov word ptr [0xf68a], 1
4207:  b8c74a               mov ax, 0x4ac7
420A:  a368f6               mov word ptr [0xf668], ax
420D:  c70642f65500         mov word ptr [0xf642], 0x55
4213:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
4216:  8ed8                 mov ds, ax
4218:  ff064ffa             inc word ptr [0xfa4f]
421C:  0e                   push cs
421D:  e81000               call L0x4230
4220:  0e                   push cs
4221:  e85800               call L0x427c
4224:  a153fa               mov ax, word ptr [0xfa53]
4227:  83c064               add ax, 0x64
422A:  a353fa               mov word ptr [0xfa53], ax
422D:  1f                   pop ds
422E:  58                   pop ax
422F:  cb                   retf 
