FUNC 40F6  size=33
40F6:  50                   push ax
40F7:  53                   push bx
40F8:  1e                   push ds
40F9:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
40FC:  8ed8                 mov ds, ax
40FE:  a146f6               mov ax, word ptr [0xf646]
4101:  8b1e48f6             mov bx, word ptr [0xf648]
4105:  83fb00               cmp bx, 0
4108:  7406                 je L0x4110
410A:  054001               add ax, 0x140
410D:  4b                   dec bx
410E:  ebf5                 jmp L0x4105
4110:  a34af6               mov word ptr [0xf64a], ax
4113:  1f                   pop ds
4114:  5b                   pop bx
4115:  58                   pop ax
4116:  cb                   retf 
