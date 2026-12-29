FUNC 3255  size=70
3255:  50                   push ax
3256:  1e                   push ds
3257:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
325A:  8ed8                 mov ds, ax
325C:  c706bff50100         mov word ptr [0xf5bf], 1
3262:  c706d1f50400         mov word ptr [0xf5d1], 4
3268:  c706d5f50c00         mov word ptr [0xf5d5], 0xc
326E:  c706d7f50c00         mov word ptr [0xf5d7], 0xc
3274:  a1b9f5               mov ax, word ptr [0xf5b9]
3277:  a3d9f5               mov word ptr [0xf5d9], ax
327A:  0e                   push cs
327B:  e80015               call L0x477e
327E:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
3281:  8ed8                 mov ds, ax
3283:  ff064ffa             inc word ptr [0xfa4f]
3287:  0e                   push cs
3288:  e8a50f               call L0x4230
328B:  0e                   push cs
328C:  e8ed0f               call L0x427c
328F:  a153fa               mov ax, word ptr [0xfa53]
3292:  05e803               add ax, 0x3e8
3295:  a353fa               mov word ptr [0xfa53], ax
3298:  1f                   pop ds
3299:  58                   pop ax
329A:  cb                   retf 
