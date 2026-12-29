FUNC 6716  size=81
6716:  50                   push ax
6717:  51                   push cx
6718:  56                   push si
6719:  57                   push di
671A:  06                   push es
671B:  1e                   push ds
671C:  b800a0               mov ax, 0xa000
671F:  8ec0                 mov es, ax
6721:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6724:  8ed8                 mov ds, ax
6726:  a145fa               mov ax, word ptr [0xfa45]
6729:  83e00f               and ax, 0xf
672C:  83f800               cmp ax, 0
672F:  7407                 je L0x6738
6731:  83f808               cmp ax, 8
6734:  7417                 je L0x674d
6736:  eb28                 jmp L0x6760
6738:  be4001               mov si, 0x140
673B:  bf0000               mov di, 0
673E:  b92ce2               mov cx, 0xe22c
6741:  268a04               mov al, byte ptr es:[si]
6744:  268805               mov byte ptr es:[di], al
6747:  46                   inc si
6748:  47                   inc di
6749:  e2f6                 loop L0x6741
674B:  eb13                 jmp L0x6760
674D:  be2ce2               mov si, 0xe22c
6750:  bf6ce3               mov di, 0xe36c
6753:  b92ce2               mov cx, 0xe22c
6756:  268a04               mov al, byte ptr es:[si]
6759:  268805               mov byte ptr es:[di], al
675C:  4e                   dec si
675D:  4f                   dec di
675E:  e2f6                 loop L0x6756
6760:  1f                   pop ds
6761:  07                   pop es
6762:  5f                   pop di
6763:  5e                   pop si
6764:  59                   pop cx
6765:  58                   pop ax
6766:  cb                   retf 
