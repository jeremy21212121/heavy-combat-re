FUNC 16C4  size=15
16C4:  50                   push ax
16C5:  b401                 mov ah, 1
16C7:  cd16                 int 0x16
16C9:  7406                 je L0x16d1
16CB:  b400                 mov ah, 0
16CD:  cd16                 int 0x16
16CF:  ebf4                 jmp L0x16c5
16D1:  58                   pop ax
16D2:  cb                   retf 
