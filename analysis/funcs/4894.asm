FUNC 4894  size=33
4894:  50                   push ax
4895:  53                   push bx
4896:  1e                   push ds
4897:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
489A:  8ed8                 mov ds, ax
489C:  a110ae               mov ax, word ptr [0xae10]
489F:  8b1e12ae             mov bx, word ptr [0xae12]
48A3:  83fb00               cmp bx, 0
48A6:  7406                 je L0x48ae
48A8:  054001               add ax, 0x140
48AB:  4b                   dec bx
48AC:  ebf5                 jmp L0x48a3
48AE:  a314ae               mov word ptr [0xae14], ax
48B1:  1f                   pop ds
48B2:  5b                   pop bx
48B3:  58                   pop ax
48B4:  cb                   retf 
