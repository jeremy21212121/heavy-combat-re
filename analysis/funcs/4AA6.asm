FUNC 4AA6  size=33
4AA6:  50                   push ax
4AA7:  53                   push bx
4AA8:  1e                   push ds
4AA9:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
4AAC:  8ed8                 mov ds, ax
4AAE:  a150f6               mov ax, word ptr [0xf650]
4AB1:  8b1e52f6             mov bx, word ptr [0xf652]
4AB5:  83fb00               cmp bx, 0
4AB8:  7406                 je L0x4ac0
4ABA:  054001               add ax, 0x140
4ABD:  4b                   dec bx
4ABE:  ebf5                 jmp L0x4ab5
4AC0:  a354f6               mov word ptr [0xf654], ax
4AC3:  1f                   pop ds
4AC4:  5b                   pop bx
4AC5:  58                   pop ax
4AC6:  cb                   retf 
