FUNC 4DBB  size=72
4DBB:  50                   push ax
4DBC:  53                   push bx
4DBD:  51                   push cx
4DBE:  1e                   push ds
4DBF:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4DC2:  8ed8                 mov ds, ax
4DC4:  833e1cae00           cmp word ptr [0xae1c], 0
4DC9:  7433                 je L0x4dfe
4DCB:  833e2cae00           cmp word ptr [0xae2c], 0
4DD0:  7407                 je L0x4dd9
4DD2:  833e04ae05           cmp word ptr [0xae04], 5
4DD7:  7225                 jb L0x4dfe
4DD9:  833e1eae00           cmp word ptr [0xae1e], 0
4DDE:  751e                 jne L0x4dfe
4DE0:  8b1e10ae             mov bx, word ptr [0xae10]
4DE4:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
4DE7:  8ed8                 mov ds, ax
4DE9:  83c30a               add bx, 0xa
4DEC:  b91900               mov cx, 0x19
4DEF:  3b1e50f6             cmp bx, word ptr [0xf650]
4DF3:  7405                 je L0x4dfa
4DF5:  43                   inc bx
4DF6:  e2f7                 loop L0x4def
4DF8:  eb04                 jmp L0x4dfe
4DFA:  0e                   push cs
4DFB:  e8c1e8               call L0x36bf
4DFE:  1f                   pop ds
4DFF:  59                   pop cx
4E00:  5b                   pop bx
4E01:  58                   pop ax
4E02:  cb                   retf 
