FUNC 2AC9  size=67
2AC9:  50                   push ax
2ACA:  53                   push bx
2ACB:  52                   push dx
2ACC:  51                   push cx
2ACD:  1e                   push ds
2ACE:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2AD1:  8ed8                 mov ds, ax
2AD3:  833e39f500           cmp word ptr [0xf539], 0
2AD8:  752c                 jne L0x2b06
2ADA:  8b1e37f5             mov bx, word ptr [0xf537]
2ADE:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
2AE1:  8ed8                 mov ds, ax
2AE3:  83eb05               sub bx, 5
2AE6:  b94300               mov cx, 0x43
2AE9:  8b16d2ad             mov dx, word ptr [0xadd2]
2AED:  81fa4001             cmp dx, 0x140
2AF1:  7206                 jb L0x2af9
2AF3:  81ea4001             sub dx, 0x140
2AF7:  ebf4                 jmp L0x2aed
2AF9:  3bda                 cmp bx, dx
2AFB:  7405                 je L0x2b02
2AFD:  43                   inc bx
2AFE:  e2f9                 loop L0x2af9
2B00:  eb04                 jmp L0x2b06
2B02:  0e                   push cs
2B03:  e80600               call L0x2b0c
2B06:  1f                   pop ds
2B07:  59                   pop cx
2B08:  5a                   pop dx
2B09:  5b                   pop bx
2B0A:  58                   pop ax
2B0B:  cb                   retf 
