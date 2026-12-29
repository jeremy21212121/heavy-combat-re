FUNC 572C  size=62
572C:  50                   push ax
572D:  56                   push si
572E:  53                   push bx
572F:  1e                   push ds
5730:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
5733:  8ed8                 mov ds, ax
5735:  0e                   push cs
5736:  e81b0f               call L0x6654
5739:  81e38f00             and bx, 0x8f
573D:  83fb23               cmp bx, 0x23
5740:  7703                 ja L0x5745
5742:  bb2300               mov bx, 0x23
5745:  891e46f6             mov word ptr [0xf646], bx
5749:  c70648f60100         mov word ptr [0xf648], 1
574F:  0e                   push cs
5750:  e8a3e9               call L0x40f6
5753:  c70688f60000         mov word ptr [0xf688], 0
5759:  c7068af60000         mov word ptr [0xf68a], 0
575F:  a1f8f5               mov ax, word ptr [0xf5f8]
5762:  a366f6               mov word ptr [0xf666], ax
5765:  1f                   pop ds
5766:  5b                   pop bx
5767:  5e                   pop si
5768:  58                   pop ax
5769:  cb                   retf 
