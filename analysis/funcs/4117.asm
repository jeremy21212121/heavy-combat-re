FUNC 4117  size=91
4117:  50                   push ax
4118:  1e                   push ds
4119:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
411C:  8ed8                 mov ds, ax
411E:  c70638f60100         mov word ptr [0xf638], 1
4124:  c7066ef60800         mov word ptr [0xf66e], 8
412A:  c70672f61000         mov word ptr [0xf672], 0x10
4130:  c70674f60800         mov word ptr [0xf674], 8
4136:  a102f6               mov ax, word ptr [0xf602]
4139:  a366f6               mov word ptr [0xf666], ax
413C:  c7066af60100         mov word ptr [0xf66a], 1
4142:  c7068af60100         mov word ptr [0xf68a], 1
4148:  b8c74a               mov ax, 0x4ac7
414B:  0e                   push cs
414C:  e81306               call L0x4762
414F:  c70634f60f00         mov word ptr [0xf634], 0xf
4155:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
4158:  8ed8                 mov ds, ax
415A:  ff064ffa             inc word ptr [0xfa4f]
415E:  0e                   push cs
415F:  e8ce00               call L0x4230
4162:  0e                   push cs
4163:  e81601               call L0x427c
4166:  a153fa               mov ax, word ptr [0xfa53]
4169:  83c064               add ax, 0x64
416C:  a353fa               mov word ptr [0xfa53], ax
416F:  1f                   pop ds
4170:  58                   pop ax
4171:  cb                   retf 
