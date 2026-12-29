FUNC 44CB  size=28
44CB:  50                   push ax
44CC:  52                   push dx
44CD:  1e                   push ds
44CE:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
44D1:  8ed8                 mov ds, ax
44D3:  a1b3fc               mov ax, word ptr [0xfcb3]
44D6:  40                   inc ax
44D7:  a3b3fc               mov word ptr [0xfcb3], ax
44DA:  1e                   push ds
44DB:  68adfc               push 0xfcad
44DE:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
44E3:  1f                   pop ds
44E4:  5a                   pop dx
44E5:  58                   pop ax
44E6:  cb                   retf 
