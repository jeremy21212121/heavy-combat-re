FUNC 57F5  size=172
57F5:  50                   push ax
57F6:  56                   push si
57F7:  51                   push cx
57F8:  52                   push dx
57F9:  53                   push bx
57FA:  1e                   push ds
57FB:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
57FE:  8ed8                 mov ds, ax
5800:  833e7ef600           cmp word ptr [0xf67e], 0
5805:  7406                 je L0x580d
5807:  ff0e7ef6             dec word ptr [0xf67e]
580B:  eb2f                 jmp L0x583c
580D:  a180f6               mov ax, word ptr [0xf680]
5810:  a37ef6               mov word ptr [0xf67e], ax
5813:  8b3684f6             mov si, word ptr [0xf684]
5817:  8b3e78f6             mov di, word ptr [0xf678]
581B:  0e                   push cs
581C:  e82e03               call L0x5b4d
581F:  893684f6             mov word ptr [0xf684], si
5823:  ff0e7af6             dec word ptr [0xf67a]
5827:  833e7af600           cmp word ptr [0xf67a], 0
582C:  751a                 jne L0x5848
582E:  a17cf6               mov ax, word ptr [0xf67c]
5831:  a37af6               mov word ptr [0xf67a], ax
5834:  a186f6               mov ax, word ptr [0xf686]
5837:  a384f6               mov word ptr [0xf684], ax
583A:  eb0c                 jmp L0x5848
583C:  8b3684f6             mov si, word ptr [0xf684]
5840:  8b3e78f6             mov di, word ptr [0xf678]
5844:  0e                   push cs
5845:  e80503               call L0x5b4d
5848:  810678f6c003         add word ptr [0xf678], 0x3c0
584E:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
5851:  8ed8                 mov ds, ax
5853:  8b1e10ae             mov bx, word ptr [0xae10]
5857:  8b0e1cae             mov cx, word ptr [0xae1c]
585B:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
585E:  8ed8                 mov ds, ax
5860:  83f900               cmp cx, 0
5863:  7423                 je L0x5888
5865:  8b1678f6             mov dx, word ptr [0xf678]
5869:  81fa4001             cmp dx, 0x140
586D:  7206                 jb L0x5875
586F:  81ea4001             sub dx, 0x140
5873:  ebf4                 jmp L0x5869
5875:  83c31e               add bx, 0x1e
5878:  3bda                 cmp bx, dx
587A:  7207                 jb L0x5883
587C:  830678f602           add word ptr [0xf678], 2
5881:  eb05                 jmp L0x5888
5883:  832e78f602           sub word ptr [0xf678], 2
5888:  813e78f614cd         cmp word ptr [0xf678], 0xcd14
588E:  720a                 jb L0x589a
5890:  0e                   push cs
5891:  e86ff5               call L0x4e03
5894:  c70682f60000         mov word ptr [0xf682], 0
589A:  1f                   pop ds
589B:  5b                   pop bx
589C:  5a                   pop dx
589D:  59                   pop cx
589E:  5e                   pop si
589F:  58                   pop ax
58A0:  cb                   retf 
