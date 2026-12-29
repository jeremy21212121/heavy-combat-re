FUNC 63C1  size=76
63C1:  50                   push ax
63C2:  56                   push si
63C3:  53                   push bx
63C4:  1e                   push ds
63C5:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
63C8:  8ed8                 mov ds, ax
63CA:  833e5af600           cmp word ptr [0xf65a], 0
63CF:  7406                 je L0x63d7
63D1:  ff0e5af6             dec word ptr [0xf65a]
63D5:  eb31                 jmp L0x6408
63D7:  a15cf6               mov ax, word ptr [0xf65c]
63DA:  a35af6               mov word ptr [0xf65a], ax
63DD:  8b3660f6             mov si, word ptr [0xf660]
63E1:  0e                   push cs
63E2:  e8c1e6               call L0x4aa6
63E5:  8b3e54f6             mov di, word ptr [0xf654]
63E9:  0e                   push cs
63EA:  e8fbda               call L0x3ee8
63ED:  893660f6             mov word ptr [0xf660], si
63F1:  ff0e56f6             dec word ptr [0xf656]
63F5:  833e56f600           cmp word ptr [0xf656], 0
63FA:  750c                 jne L0x6408
63FC:  c70664f60000         mov word ptr [0xf664], 0
6402:  a162f6               mov ax, word ptr [0xf662]
6405:  a360f6               mov word ptr [0xf660], ax
6408:  1f                   pop ds
6409:  5b                   pop bx
640A:  5e                   pop si
640B:  58                   pop ax
640C:  cb                   retf 
