FUNC 1ABB  size=110
1ABB:  50                   push ax
1ABC:  1e                   push ds
1ABD:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1AC0:  8ed8                 mov ds, ax
1AC2:  b800a0               mov ax, 0xa000
1AC5:  8ec0                 mov es, ax
1AC7:  a116fa               mov ax, word ptr [0xfa16]
1ACA:  83f800               cmp ax, 0
1ACD:  7505                 jne L0x1ad4
1ACF:  bfbf6a               mov di, 0x6abf
1AD2:  eb30                 jmp L0x1b04
1AD4:  83f801               cmp ax, 1
1AD7:  7505                 jne L0x1ade
1AD9:  bf3f81               mov di, 0x813f
1ADC:  eb26                 jmp L0x1b04
1ADE:  83f802               cmp ax, 2
1AE1:  7505                 jne L0x1ae8
1AE3:  bfbf97               mov di, 0x97bf
1AE6:  eb1c                 jmp L0x1b04
1AE8:  83f803               cmp ax, 3
1AEB:  7505                 jne L0x1af2
1AED:  bf3fae               mov di, 0xae3f
1AF0:  eb12                 jmp L0x1b04
1AF2:  83f804               cmp ax, 4
1AF5:  7505                 jne L0x1afc
1AF7:  bf9ac4               mov di, 0xc49a
1AFA:  eb08                 jmp L0x1b04
1AFC:  83f805               cmp ax, 5
1AFF:  7525                 jne L0x1b26
1B01:  bf3fdb               mov di, 0xdb3f
1B04:  b40f                 mov ah, 0xf
1B06:  b90a00               mov cx, 0xa
1B09:  ba8200               mov dx, 0x82
1B0C:  268a05               mov al, byte ptr es:[di]
1B0F:  3caa                 cmp al, 0xaa
1B11:  7503                 jne L0x1b16
1B13:  268825               mov byte ptr es:[di], ah
1B16:  47                   inc di
1B17:  4a                   dec dx
1B18:  83fa00               cmp dx, 0
1B1B:  75ef                 jne L0x1b0c
1B1D:  81c7be00             add di, 0xbe
1B21:  ba8200               mov dx, 0x82
1B24:  e2e6                 loop L0x1b0c
1B26:  1f                   pop ds
1B27:  58                   pop ax
1B28:  cb                   retf 
