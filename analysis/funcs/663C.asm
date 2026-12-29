FUNC 663C  size=24
663C:  50                   push ax
663D:  51                   push cx
663E:  52                   push dx
663F:  b8ffff               mov ax, 0xffff
6642:  90                   nop 
6643:  48                   dec ax
6644:  83f800               cmp ax, 0
6647:  75f9                 jne L0x6642
6649:  feca                 dec dl
664B:  80fa00               cmp dl, 0
664E:  75f2                 jne L0x6642
6650:  5a                   pop dx
6651:  59                   pop cx
6652:  58                   pop ax
6653:  cb                   retf 
