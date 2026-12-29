FUNC 4A85  size=33
4A85:  50                   push ax
4A86:  53                   push bx
4A87:  1e                   push ds
4A88:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4A8B:  8ed8                 mov ds, ax
4A8D:  a100ae               mov ax, word ptr [0xae00]
4A90:  8b1e02ae             mov bx, word ptr [0xae02]
4A94:  83fb00               cmp bx, 0
4A97:  7406                 je L0x4a9f
4A99:  054001               add ax, 0x140
4A9C:  4b                   dec bx
4A9D:  ebf5                 jmp L0x4a94
4A9F:  a3fead               mov word ptr [0xadfe], ax
4AA2:  1f                   pop ds
4AA3:  5b                   pop bx
4AA4:  58                   pop ax
4AA5:  cb                   retf 
