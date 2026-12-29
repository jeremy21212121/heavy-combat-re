FUNC 3209  size=76
3209:  50                   push ax
320A:  1e                   push ds
320B:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
320E:  8ed8                 mov ds, ax
3210:  c706bff50100         mov word ptr [0xf5bf], 1
3216:  c706d1f50300         mov word ptr [0xf5d1], 3
321C:  c706d5f51200         mov word ptr [0xf5d5], 0x12
3222:  c706d7f50c00         mov word ptr [0xf5d7], 0xc
3228:  a1bbf5               mov ax, word ptr [0xf5bb]
322B:  a3d9f5               mov word ptr [0xf5d9], ax
322E:  0e                   push cs
322F:  e83015               call L0x4762
3232:  c70634f60f00         mov word ptr [0xf634], 0xf
3238:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
323B:  8ed8                 mov ds, ax
323D:  ff064ffa             inc word ptr [0xfa4f]
3241:  0e                   push cs
3242:  e8eb0f               call L0x4230
3245:  0e                   push cs
3246:  e83310               call L0x427c
3249:  a153fa               mov ax, word ptr [0xfa53]
324C:  05f401               add ax, 0x1f4
324F:  a353fa               mov word ptr [0xfa53], ax
3252:  1f                   pop ds
3253:  58                   pop ax
3254:  cb                   retf 
