FUNC 44E7  size=21
44E7:  50                   push ax
44E8:  52                   push dx
44E9:  1e                   push ds
44EA:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
44ED:  8ed8                 mov ds, ax
44EF:  1e                   push ds
44F0:  68adfc               push 0xfcad
44F3:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
44F8:  1f                   pop ds
44F9:  5a                   pop dx
44FA:  58                   pop ax
44FB:  cb                   retf 
