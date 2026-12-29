FUNC 5FA5  size=77
5FA5:  50                   push ax
5FA6:  56                   push si
5FA7:  53                   push bx
5FA8:  1e                   push ds
5FA9:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
5FAC:  8ed8                 mov ds, ax
5FAE:  8b1ed2ad             mov bx, word ptr [0xadd2]
5FB2:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
5FB5:  8ed8                 mov ds, ax
5FB7:  c70621fa0100         mov word ptr [0xfa21], 1
5FBD:  a118fa               mov ax, word ptr [0xfa18]
5FC0:  a323fa               mov word ptr [0xfa23], ax
5FC3:  c70627fa0800         mov word ptr [0xfa27], 8
5FC9:  c70629fa0500         mov word ptr [0xfa29], 5
5FCF:  c7062bfa0500         mov word ptr [0xfa2b], 5
5FD5:  81fb4001             cmp bx, 0x140
5FD9:  7206                 jb L0x5fe1
5FDB:  81eb4001             sub bx, 0x140
5FDF:  ebf4                 jmp L0x5fd5
5FE1:  83eb32               sub bx, 0x32
5FE4:  891e25fa             mov word ptr [0xfa25], bx
5FE8:  c60620fa1b           mov byte ptr [0xfa20], 0x1b
5FED:  1f                   pop ds
5FEE:  5b                   pop bx
5FEF:  5e                   pop si
5FF0:  58                   pop ax
5FF1:  cb                   retf 
