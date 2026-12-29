FUNC 656F  size=11
656F:  50                   push ax
6570:  52                   push dx
6571:  b0ff                 mov al, 0xff
6573:  bac603               mov dx, 0x3c6
6576:  ee                   out dx, al
6577:  5a                   pop dx
6578:  58                   pop ax
6579:  cb                   retf 
