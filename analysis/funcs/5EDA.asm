FUNC 5EDA  size=67
5EDA:  50                   push ax
5EDB:  56                   push si
5EDC:  53                   push bx
5EDD:  1e                   push ds
5EDE:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
5EE1:  8ed8                 mov ds, ax
5EE3:  8b1e28f6             mov bx, word ptr [0xf628]
5EE7:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
5EEA:  8ed8                 mov ds, ax
5EEC:  c7062dfa0100         mov word ptr [0xfa2d], 1
5EF2:  a118fa               mov ax, word ptr [0xfa18]
5EF5:  a32ffa               mov word ptr [0xfa2f], ax
5EF8:  c70633fa0800         mov word ptr [0xfa33], 8
5EFE:  c70635fa0500         mov word ptr [0xfa35], 5
5F04:  c70637fa0400         mov word ptr [0xfa37], 4
5F0A:  81eb3223             sub bx, 0x2332
5F0E:  891e31fa             mov word ptr [0xfa31], bx
5F12:  c7061cfa0100         mov word ptr [0xfa1c], 1
5F18:  1f                   pop ds
5F19:  5b                   pop bx
5F1A:  5e                   pop si
5F1B:  58                   pop ax
5F1C:  cb                   retf 
