FUNC 5E51  size=61
5E51:  50                   push ax
5E52:  56                   push si
5E53:  53                   push bx
5E54:  1e                   push ds
5E55:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
5E58:  8ed8                 mov ds, ax
5E5A:  8b1e3ef6             mov bx, word ptr [0xf63e]
5E5E:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
5E61:  8ed8                 mov ds, ax
5E63:  c7062dfa0100         mov word ptr [0xfa2d], 1
5E69:  a118fa               mov ax, word ptr [0xfa18]
5E6C:  a32ffa               mov word ptr [0xfa2f], ax
5E6F:  c70633fa0800         mov word ptr [0xfa33], 8
5E75:  c70635fa0500         mov word ptr [0xfa35], 5
5E7B:  c70637fa0500         mov word ptr [0xfa37], 5
5E81:  81ebb23e             sub bx, 0x3eb2
5E85:  891e31fa             mov word ptr [0xfa31], bx
5E89:  1f                   pop ds
5E8A:  5b                   pop bx
5E8B:  5e                   pop si
5E8C:  58                   pop ax
5E8D:  cb                   retf 
