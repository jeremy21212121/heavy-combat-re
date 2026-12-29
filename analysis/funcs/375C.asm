FUNC 375C  size=53
375C:  50                   push ax
375D:  1e                   push ds
375E:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3761:  8ed8                 mov ds, ax
3763:  833ebaad02           cmp word ptr [0xadba], 2
3768:  7418                 je L0x3782
376A:  8106b8ad8002         add word ptr [0xadb8], 0x280
3770:  813eb8adc0a8         cmp word ptr [0xadb8], 0xa8c0
3776:  720a                 jb L0x3782
3778:  c706baad0200         mov word ptr [0xadba], 2
377E:  0e                   push cs
377F:  e82d0d               call L0x44af
3782:  8b3eb8ad             mov di, word ptr [0xadb8]
3786:  8b368cad             mov si, word ptr [0xad8c]
378A:  0e                   push cs
378B:  e87c01               call L0x390a
378E:  1f                   pop ds
378F:  58                   pop ax
3790:  cb                   retf 
