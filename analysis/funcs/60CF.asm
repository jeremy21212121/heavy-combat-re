FUNC 60CF  size=83
60CF:  50                   push ax
60D0:  56                   push si
60D1:  53                   push bx
60D2:  1e                   push ds
60D3:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
60D6:  8ed8                 mov ds, ax
60D8:  8b1eccad             mov bx, word ptr [0xadcc]
60DC:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
60DF:  8ed8                 mov ds, ax
60E1:  c70621fa0100         mov word ptr [0xfa21], 1
60E7:  a118fa               mov ax, word ptr [0xfa18]
60EA:  a323fa               mov word ptr [0xfa23], ax
60ED:  c70627fa0800         mov word ptr [0xfa27], 8
60F3:  c70629fa0500         mov word ptr [0xfa29], 5
60F9:  c7062bfa0400         mov word ptr [0xfa2b], 4
60FF:  81fb4001             cmp bx, 0x140
6103:  7206                 jb L0x610b
6105:  81eb4001             sub bx, 0x140
6109:  ebf4                 jmp L0x60ff
610B:  83eb4b               sub bx, 0x4b
610E:  891e25fa             mov word ptr [0xfa25], bx
6112:  c60620fa1b           mov byte ptr [0xfa20], 0x1b
6117:  c7061efa0100         mov word ptr [0xfa1e], 1
611D:  1f                   pop ds
611E:  5b                   pop bx
611F:  5e                   pop si
6120:  58                   pop ax
6121:  cb                   retf 
