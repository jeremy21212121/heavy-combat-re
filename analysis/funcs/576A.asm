FUNC 576A  size=139
576A:  50                   push ax
576B:  56                   push si
576C:  53                   push bx
576D:  1e                   push ds
576E:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
5771:  8ed8                 mov ds, ax
5773:  833e92f600           cmp word ptr [0xf692], 0
5778:  740a                 je L0x5784
577A:  ff0e92f6             dec word ptr [0xf692]
577E:  0e                   push cs
577F:  e80feb               call L0x4291
5782:  eb6c                 jmp L0x57f0
5784:  833e72f600           cmp word ptr [0xf672], 0
5789:  740a                 je L0x5795
578B:  ff0e72f6             dec word ptr [0xf672]
578F:  0e                   push cs
5790:  e8feea               call L0x4291
5793:  eb5b                 jmp L0x57f0
5795:  a174f6               mov ax, word ptr [0xf674]
5798:  a372f6               mov word ptr [0xf672], ax
579B:  0e                   push cs
579C:  e8f2ea               call L0x4291
579F:  893666f6             mov word ptr [0xf666], si
57A3:  ff0e6ef6             dec word ptr [0xf66e]
57A7:  833e6ef600           cmp word ptr [0xf66e], 0
57AC:  7542                 jne L0x57f0
57AE:  a190f6               mov ax, word ptr [0xf690]
57B1:  a392f6               mov word ptr [0xf692], ax
57B4:  83f800               cmp ax, 0
57B7:  7503                 jne L0x57bc
57B9:  b80100               mov ax, 1
57BC:  c1e006               shl ax, 6
57BF:  a394f6               mov word ptr [0xf694], ax
57C2:  c7066af60000         mov word ptr [0xf66a], 0
57C8:  a168f6               mov ax, word ptr [0xf668]
57CB:  a366f6               mov word ptr [0xf666], ax
57CE:  833e38f600           cmp word ptr [0xf638], 0
57D3:  7406                 je L0x57db
57D5:  0e                   push cs
57D6:  e853ff               call L0x572c
57D9:  eb15                 jmp L0x57f0
57DB:  833e8af600           cmp word ptr [0xf68a], 0
57E0:  740e                 je L0x57f0
57E2:  a18af6               mov ax, word ptr [0xf68a]
57E5:  d1e8                 shr ax, 1
57E7:  a388f6               mov word ptr [0xf688], ax
57EA:  c7068af60000         mov word ptr [0xf68a], 0
57F0:  1f                   pop ds
57F1:  5b                   pop bx
57F2:  5e                   pop si
57F3:  58                   pop ax
57F4:  cb                   retf 
