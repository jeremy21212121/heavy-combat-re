FUNC 6375  size=76
6375:  50                   push ax
6376:  56                   push si
6377:  53                   push bx
6378:  1e                   push ds
6379:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
637C:  8ed8                 mov ds, ax
637E:  833efaad00           cmp word ptr [0xadfa], 0
6383:  7406                 je L0x638b
6385:  ff0efaad             dec word ptr [0xadfa]
6389:  eb31                 jmp L0x63bc
638B:  a1fcad               mov ax, word ptr [0xadfc]
638E:  a3faad               mov word ptr [0xadfa], ax
6391:  8b36f2ad             mov si, word ptr [0xadf2]
6395:  0e                   push cs
6396:  e8ece6               call L0x4a85
6399:  8b3efead             mov di, word ptr [0xadfe]
639D:  0e                   push cs
639E:  e847db               call L0x3ee8
63A1:  8936f2ad             mov word ptr [0xadf2], si
63A5:  ff0ef6ad             dec word ptr [0xadf6]
63A9:  833ef6ad00           cmp word ptr [0xadf6], 0
63AE:  750c                 jne L0x63bc
63B0:  c7061aae0000         mov word ptr [0xae1a], 0
63B6:  a1f4ad               mov ax, word ptr [0xadf4]
63B9:  a3f2ad               mov word ptr [0xadf2], ax
63BC:  1f                   pop ds
63BD:  5b                   pop bx
63BE:  5e                   pop si
63BF:  58                   pop ax
63C0:  cb                   retf 
