FUNC 329B  size=87
329B:  50                   push ax
329C:  56                   push si
329D:  53                   push bx
329E:  1e                   push ds
329F:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
32A2:  8ed8                 mov ds, ax
32A4:  8b1eb0ad             mov bx, word ptr [0xadb0]
32A8:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
32AB:  8ed8                 mov ds, ax
32AD:  c70621fa0100         mov word ptr [0xfa21], 1
32B3:  a118fa               mov ax, word ptr [0xfa18]
32B6:  a323fa               mov word ptr [0xfa23], ax
32B9:  c70627fa0800         mov word ptr [0xfa27], 8
32BF:  c70629fa0500         mov word ptr [0xfa29], 5
32C5:  c7062bfa0400         mov word ptr [0xfa2b], 4
32CB:  81fb4001             cmp bx, 0x140
32CF:  7206                 jb L0x32d7
32D1:  81eb4001             sub bx, 0x140
32D5:  ebf4                 jmp L0x32cb
32D7:  83eb4b               sub bx, 0x4b
32DA:  81c3800c             add bx, 0xc80
32DE:  891e25fa             mov word ptr [0xfa25], bx
32E2:  c60620fa00           mov byte ptr [0xfa20], 0
32E7:  c7061efa0100         mov word ptr [0xfa1e], 1
32ED:  1f                   pop ds
32EE:  5b                   pop bx
32EF:  5e                   pop si
32F0:  58                   pop ax
32F1:  cb                   retf 
