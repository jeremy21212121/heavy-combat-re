FUNC 5E8E  size=76
5E8E:  50                   push ax
5E8F:  56                   push si
5E90:  53                   push bx
5E91:  1e                   push ds
5E92:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
5E95:  8ed8                 mov ds, ax
5E97:  8b1e2ef6             mov bx, word ptr [0xf62e]
5E9B:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
5E9E:  8ed8                 mov ds, ax
5EA0:  c7062dfa0100         mov word ptr [0xfa2d], 1
5EA6:  a118fa               mov ax, word ptr [0xfa18]
5EA9:  a32ffa               mov word ptr [0xfa2f], ax
5EAC:  c70633fa0400         mov word ptr [0xfa33], 4
5EB2:  c70635fa0500         mov word ptr [0xfa35], 5
5EB8:  c70637fa0500         mov word ptr [0xfa37], 5
5EBE:  81fb4001             cmp bx, 0x140
5EC2:  7206                 jb L0x5eca
5EC4:  81eb4001             sub bx, 0x140
5EC8:  ebf4                 jmp L0x5ebe
5ECA:  83eb32               sub bx, 0x32
5ECD:  81c3807f             add bx, 0x7f80
5ED1:  891e31fa             mov word ptr [0xfa31], bx
5ED5:  1f                   pop ds
5ED6:  5b                   pop bx
5ED7:  5e                   pop si
5ED8:  58                   pop ax
5ED9:  cb                   retf 
