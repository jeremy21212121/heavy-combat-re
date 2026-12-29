FUNC 660C  size=18
660C:  50                   push ax
660D:  52                   push dx
660E:  bada03               mov dx, 0x3da
6611:  ec                   in al, dx
6612:  a808                 test al, 8
6614:  75fb                 jne L0x6611
6616:  ec                   in al, dx
6617:  a808                 test al, 8
6619:  74fb                 je L0x6616
661B:  5a                   pop dx
661C:  58                   pop ax
661D:  cb                   retf 
