FUNC 5126  size=98
5126:  50                   push ax
5127:  53                   push bx
5128:  52                   push dx
5129:  51                   push cx
512A:  1e                   push ds
512B:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
512E:  8ed8                 mov ds, ax
5130:  833e38f600           cmp word ptr [0xf638], 0
5135:  754b                 jne L0x5182
5137:  833e88f600           cmp word ptr [0xf688], 0
513C:  7444                 je L0x5182
513E:  8b1e46f6             mov bx, word ptr [0xf646]
5142:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
5145:  8ed8                 mov ds, ax
5147:  83eb05               sub bx, 5
514A:  b94b00               mov cx, 0x4b
514D:  8b16b0ad             mov dx, word ptr [0xadb0]
5151:  81fa4001             cmp dx, 0x140
5155:  7206                 jb L0x515d
5157:  81ea4001             sub dx, 0x140
515B:  ebf4                 jmp L0x5151
515D:  3bda                 cmp bx, dx
515F:  7405                 je L0x5166
5161:  43                   inc bx
5162:  e2f9                 loop L0x515d
5164:  eb1c                 jmp L0x5182
5166:  0e                   push cs
5167:  e860f0               call L0x41ca
516A:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
516D:  8ed8                 mov ds, ax
516F:  83f928               cmp cx, 0x28
5172:  7208                 jb L0x517c
5174:  c70644f60000         mov word ptr [0xf644], 0
517A:  eb06                 jmp L0x5182
517C:  c70644f60100         mov word ptr [0xf644], 1
5182:  1f                   pop ds
5183:  59                   pop cx
5184:  5a                   pop dx
5185:  5b                   pop bx
5186:  58                   pop ax
5187:  cb                   retf 
