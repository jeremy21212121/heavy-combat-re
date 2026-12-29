FUNC 37D8  size=119
37D8:  50                   push ax
37D9:  1e                   push ds
37DA:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
37DD:  8ed8                 mov ds, ax
37DF:  c70620ae4600         mov word ptr [0xae20], 0x46
37E5:  c70622ae0400         mov word ptr [0xae22], 4
37EB:  c70624ae0400         mov word ptr [0xae24], 4
37F1:  c70626ae0200         mov word ptr [0xae26], 2
37F7:  c70628ae0400         mov word ptr [0xae28], 4
37FD:  c7062aae0c00         mov word ptr [0xae2a], 0xc
3803:  0e                   push cs
3804:  e88c0c               call L0x4493
3807:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
380A:  8ed8                 mov ds, ax
380C:  833e14fa00           cmp word ptr [0xfa14], 0
3811:  741e                 je L0x3831
3813:  803ee0fa01           cmp byte ptr [0xfae0], 1
3818:  7417                 je L0x3831
381A:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
381D:  8ed8                 mov ds, ax
381F:  c70624ae0000         mov word ptr [0xae24], 0
3825:  c70626ae0000         mov word ptr [0xae26], 0
382B:  c70628ae0000         mov word ptr [0xae28], 0
3831:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3834:  8ed8                 mov ds, ax
3836:  833ef0ad06           cmp word ptr [0xadf0], 6
383B:  7304                 jae L0x3841
383D:  ff06f0ad             inc word ptr [0xadf0]
3841:  833e18ae00           cmp word ptr [0xae18], 0
3846:  7504                 jne L0x384c
3848:  0e                   push cs
3849:  e80300               call L0x384f
384C:  1f                   pop ds
384D:  58                   pop ax
384E:  cb                   retf 
