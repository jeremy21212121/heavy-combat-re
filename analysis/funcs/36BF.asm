FUNC 36BF  size=88
36BF:  50                   push ax
36C0:  1e                   push ds
36C1:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
36C4:  8ed8                 mov ds, ax
36C6:  833e1cae00           cmp word ptr [0xae1c], 0
36CB:  7447                 je L0x3714
36CD:  833e1eae00           cmp word ptr [0xae1e], 0
36D2:  7540                 jne L0x3714
36D4:  c7061eae0100         mov word ptr [0xae1e], 1
36DA:  c70604ae0800         mov word ptr [0xae04], 8
36E0:  c70608ae0c00         mov word ptr [0xae08], 0xc
36E6:  c7060aae0c00         mov word ptr [0xae0a], 0xc
36EC:  a19aad               mov ax, word ptr [0xad9a]
36EF:  a30cae               mov word ptr [0xae0c], ax
36F2:  c70618ae0100         mov word ptr [0xae18], 1
36F8:  c7062cae0100         mov word ptr [0xae2c], 1
36FE:  a168ad               mov ax, word ptr [0xad68]
3701:  a30eae               mov word ptr [0xae0e], ax
3704:  0e                   push cs
3705:  e85a10               call L0x4762
3708:  c706aaad1600         mov word ptr [0xadaa], 0x16
370E:  c7061eae0100         mov word ptr [0xae1e], 1
3714:  1f                   pop ds
3715:  58                   pop ax
3716:  cb                   retf 
