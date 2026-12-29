FUNC 384F  size=53
384F:  50                   push ax
3850:  1e                   push ds
3851:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3854:  8ed8                 mov ds, ax
3856:  833e16ae01           cmp word ptr [0xae16], 1
385B:  7508                 jne L0x3865
385D:  a16ead               mov ax, word ptr [0xad6e]
3860:  a30cae               mov word ptr [0xae0c], ax
3863:  eb1c                 jmp L0x3881
3865:  833e16ae02           cmp word ptr [0xae16], 2
386A:  7508                 jne L0x3874
386C:  a17aad               mov ax, word ptr [0xad7a]
386F:  a30cae               mov word ptr [0xae0c], ax
3872:  eb0d                 jmp L0x3881
3874:  833e16ae03           cmp word ptr [0xae16], 3
3879:  7506                 jne L0x3881
387B:  a182ad               mov ax, word ptr [0xad82]
387E:  a30cae               mov word ptr [0xae0c], ax
3881:  1f                   pop ds
3882:  58                   pop ax
3883:  cb                   retf 
