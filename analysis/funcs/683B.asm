FUNC 683B  size=81
683B:  50                   push ax
683C:  1e                   push ds
683D:  53                   push bx
683E:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
6841:  8ed8                 mov ds, ax
6843:  8b1e16ae             mov bx, word ptr [0xae16]
6847:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
684A:  8ed8                 mov ds, ax
684C:  83fb04               cmp bx, 4
684F:  750c                 jne L0x685d
6851:  833e4ffa1d           cmp word ptr [0xfa4f], 0x1d
6856:  7727                 ja L0x687f
6858:  bb0500               mov bx, 5
685B:  eb22                 jmp L0x687f
685D:  83fb03               cmp bx, 3
6860:  750c                 jne L0x686e
6862:  833e4ffa13           cmp word ptr [0xfa4f], 0x13
6867:  7716                 ja L0x687f
6869:  bb0500               mov bx, 5
686C:  eb11                 jmp L0x687f
686E:  83fb02               cmp bx, 2
6871:  750c                 jne L0x687f
6873:  833e4ffa09           cmp word ptr [0xfa4f], 9
6878:  7705                 ja L0x687f
687A:  bb0500               mov bx, 5
687D:  eb00                 jmp L0x687f
687F:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
6882:  8ed8                 mov ds, ax
6884:  891e16ae             mov word ptr [0xae16], bx
6888:  5b                   pop bx
6889:  1f                   pop ds
688A:  58                   pop ax
688B:  cb                   retf 
