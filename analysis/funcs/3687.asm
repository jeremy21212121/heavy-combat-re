FUNC 3687  size=56
3687:  50                   push ax
3688:  1e                   push ds
3689:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
368C:  8ed8                 mov ds, ax
368E:  c70610ae7d00         mov word ptr [0xae10], 0x7d
3694:  c70612ae7800         mov word ptr [0xae12], 0x78
369A:  0e                   push cs
369B:  e8f611               call L0x4894
369E:  c7061eae0000         mov word ptr [0xae1e], 0
36A4:  c7061cae0000         mov word ptr [0xae1c], 0
36AA:  c7062cae0000         mov word ptr [0xae2c], 0
36B0:  a1a2ad               mov ax, word ptr [0xada2]
36B3:  a30cae               mov word ptr [0xae0c], ax
36B6:  c7063ead0000         mov word ptr [0xad3e], 0
36BC:  1f                   pop ds
36BD:  58                   pop ax
36BE:  cb                   retf 
