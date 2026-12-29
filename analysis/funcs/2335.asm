FUNC 2335  size=78
2335:  50                   push ax
2336:  56                   push si
2337:  53                   push bx
2338:  1e                   push ds
2339:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
233C:  8ed8                 mov ds, ax
233E:  8b1ea3f5             mov bx, word ptr [0xf5a3]
2342:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
2345:  8ed8                 mov ds, ax
2347:  c70639fa0100         mov word ptr [0xfa39], 1
234D:  a118fa               mov ax, word ptr [0xfa18]
2350:  a33bfa               mov word ptr [0xfa3b], ax
2353:  c7063ffa0800         mov word ptr [0xfa3f], 8
2359:  c70641fa0500         mov word ptr [0xfa41], 5
235F:  c70643fa0400         mov word ptr [0xfa43], 4
2365:  81ebe812             sub bx, 0x12e8
2369:  891e3dfa             mov word ptr [0xfa3d], bx
236D:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
2370:  8ed8                 mov ds, ax
2372:  c70647fa2300         mov word ptr [0xfa47], 0x23
2378:  c7064bfa1400         mov word ptr [0xfa4b], 0x14
237E:  1f                   pop ds
237F:  5b                   pop bx
2380:  5e                   pop si
2381:  58                   pop ax
2382:  cb                   retf 
