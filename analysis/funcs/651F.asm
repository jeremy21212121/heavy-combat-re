FUNC 651F  size=80
651F:  50                   push ax
6520:  53                   push bx
6521:  51                   push cx
6522:  52                   push dx
6523:  1e                   push ds
6524:  56                   push si
6525:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6528:  8ed8                 mov ds, ax
652A:  8b365dfa             mov si, word ptr [0xfa5d]
652E:  81ee0003             sub si, 0x300
6532:  33c0                 xor ax, ax
6534:  bb0001               mov bx, 0x100
6537:  0e                   push cs
6538:  e83400               call L0x656f
653B:  b000                 mov al, 0
653D:  bac803               mov dx, 0x3c8
6540:  ee                   out dx, al
6541:  bac903               mov dx, 0x3c9
6544:  8a840000             mov al, byte ptr [si]
6548:  d0e8                 shr al, 1
654A:  d0e8                 shr al, 1
654C:  ee                   out dx, al
654D:  46                   inc si
654E:  8a840000             mov al, byte ptr [si]
6552:  d0e8                 shr al, 1
6554:  d0e8                 shr al, 1
6556:  ee                   out dx, al
6557:  46                   inc si
6558:  8a840000             mov al, byte ptr [si]
655C:  d0e8                 shr al, 1
655E:  d0e8                 shr al, 1
6560:  ee                   out dx, al
6561:  46                   inc si
6562:  4b                   dec bx
6563:  83fb00               cmp bx, 0
6566:  75dc                 jne L0x6544
6568:  5e                   pop si
6569:  1f                   pop ds
656A:  5a                   pop dx
656B:  59                   pop cx
656C:  5b                   pop bx
656D:  58                   pop ax
656E:  cb                   retf 
