FUNC 26B4  size=104
26B4:  50                   push ax
26B5:  56                   push si
26B6:  57                   push di
26B7:  53                   push bx
26B8:  1e                   push ds
26B9:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
26BC:  8ed8                 mov ds, ax
26BE:  833e6df500           cmp word ptr [0xf56d], 0
26C3:  741b                 je L0x26e0
26C5:  ff0e6df5             dec word ptr [0xf56d]
26C9:  8b3671f5             mov si, word ptr [0xf571]
26CD:  8b3e77f5             mov di, word ptr [0xf577]
26D1:  c606f5f500           mov byte ptr [0xf5f5], 0
26D6:  0e                   push cs
26D7:  e8c90d               call L0x34a3
26DA:  0e                   push cs
26DB:  e83e00               call L0x271c
26DE:  eb36                 jmp L0x2716
26E0:  a16ff5               mov ax, word ptr [0xf56f]
26E3:  a36df5               mov word ptr [0xf56d], ax
26E6:  8b3671f5             mov si, word ptr [0xf571]
26EA:  8b3e77f5             mov di, word ptr [0xf577]
26EE:  c606f5f500           mov byte ptr [0xf5f5], 0
26F3:  0e                   push cs
26F4:  e8ac0d               call L0x34a3
26F7:  893671f5             mov word ptr [0xf571], si
26FB:  0e                   push cs
26FC:  e81d00               call L0x271c
26FF:  ff0e69f5             dec word ptr [0xf569]
2703:  833e69f500           cmp word ptr [0xf569], 0
2708:  750c                 jne L0x2716
270A:  a16bf5               mov ax, word ptr [0xf56b]
270D:  a369f5               mov word ptr [0xf569], ax
2710:  a173f5               mov ax, word ptr [0xf573]
2713:  a371f5               mov word ptr [0xf571], ax
2716:  1f                   pop ds
2717:  5b                   pop bx
2718:  5f                   pop di
2719:  5e                   pop si
271A:  58                   pop ax
271B:  cb                   retf 
