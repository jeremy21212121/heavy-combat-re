FUNC 6082  size=77
6082:  50                   push ax
6083:  56                   push si
6084:  53                   push bx
6085:  1e                   push ds
6086:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
6089:  8ed8                 mov ds, ax
608B:  8b1eb0ad             mov bx, word ptr [0xadb0]
608F:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6092:  8ed8                 mov ds, ax
6094:  c70621fa0100         mov word ptr [0xfa21], 1
609A:  a118fa               mov ax, word ptr [0xfa18]
609D:  a323fa               mov word ptr [0xfa23], ax
60A0:  c70627fa0400         mov word ptr [0xfa27], 4
60A6:  c70629fa0500         mov word ptr [0xfa29], 5
60AC:  c7062bfa0500         mov word ptr [0xfa2b], 5
60B2:  81fb4001             cmp bx, 0x140
60B6:  7206                 jb L0x60be
60B8:  81eb4001             sub bx, 0x140
60BC:  ebf4                 jmp L0x60b2
60BE:  83eb32               sub bx, 0x32
60C1:  891e25fa             mov word ptr [0xfa25], bx
60C5:  c60620fa1b           mov byte ptr [0xfa20], 0x1b
60CA:  1f                   pop ds
60CB:  5b                   pop bx
60CC:  5e                   pop si
60CD:  58                   pop ax
60CE:  cb                   retf 
