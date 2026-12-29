FUNC 314F  size=67
314F:  50                   push ax
3150:  53                   push bx
3151:  52                   push dx
3152:  51                   push cx
3153:  1e                   push ds
3154:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
3157:  8ed8                 mov ds, ax
3159:  833ec1f500           cmp word ptr [0xf5c1], 0
315E:  752c                 jne L0x318c
3160:  8b1eeff5             mov bx, word ptr [0xf5ef]
3164:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3167:  8ed8                 mov ds, ax
3169:  83eb05               sub bx, 5
316C:  b95a00               mov cx, 0x5a
316F:  8b16b0ad             mov dx, word ptr [0xadb0]
3173:  81fa4001             cmp dx, 0x140
3177:  7206                 jb L0x317f
3179:  81ea4001             sub dx, 0x140
317D:  ebf4                 jmp L0x3173
317F:  3bda                 cmp bx, dx
3181:  7405                 je L0x3188
3183:  43                   inc bx
3184:  e2f9                 loop L0x317f
3186:  eb04                 jmp L0x318c
3188:  0e                   push cs
3189:  e80600               call L0x3192
318C:  1f                   pop ds
318D:  59                   pop cx
318E:  5a                   pop dx
318F:  5b                   pop bx
3190:  58                   pop ax
3191:  cb                   retf 
