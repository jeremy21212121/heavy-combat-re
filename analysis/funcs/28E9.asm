FUNC 28E9  size=119
28E9:  50                   push ax
28EA:  53                   push bx
28EB:  51                   push cx
28EC:  1e                   push ds
28ED:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
28F0:  8ed8                 mov ds, ax
28F2:  0e                   push cs
28F3:  e8b2ff               call L0x28a8
28F6:  c70639f50000         mov word ptr [0xf539], 0
28FC:  c70631f50900         mov word ptr [0xf531], 9
2902:  c70625f50700         mov word ptr [0xf525], 7
2908:  c70627f50700         mov word ptr [0xf527], 7
290E:  c70629f50500         mov word ptr [0xf529], 5
2914:  c7062bf50500         mov word ptr [0xf52b], 5
291A:  a13bf5               mov ax, word ptr [0xf53b]
291D:  a32df5               mov word ptr [0xf52d], ax
2920:  a13ff5               mov ax, word ptr [0xf53f]
2923:  a32ff5               mov word ptr [0xf52f], ax
2926:  0e                   push cs
2927:  e82a3d               call L0x6654
292A:  83e30e               and bx, 0xe
292D:  8b8747f5             mov ax, word ptr [bx - 0xab9]
2931:  833e88f600           cmp word ptr [0xf688], 0
2936:  7420                 je L0x2958
2938:  8bd8                 mov bx, ax
293A:  83eb14               sub bx, 0x14
293D:  b92800               mov cx, 0x28
2940:  3b1e46f6             cmp bx, word ptr [0xf646]
2944:  7405                 je L0x294b
2946:  43                   inc bx
2947:  e2f7                 loop L0x2940
2949:  eb0d                 jmp L0x2958
294B:  833e46f678           cmp word ptr [0xf646], 0x78
2950:  7703                 ja L0x2955
2952:  83c023               add ax, 0x23
2955:  83e846               sub ax, 0x46
2958:  a337f5               mov word ptr [0xf537], ax
295B:  1f                   pop ds
295C:  59                   pop cx
295D:  5b                   pop bx
295E:  58                   pop ax
295F:  cb                   retf 
