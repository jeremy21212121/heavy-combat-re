FUNC 4C7F  size=179
4C7F:  50                   push ax
4C80:  1e                   push ds
4C81:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4C84:  8ed8                 mov ds, ax
4C86:  c7062cae0300         mov word ptr [0xae2c], 3
4C8C:  833e18ae00           cmp word ptr [0xae18], 0
4C91:  0f859a00             jne L0x4d2f
4C95:  c70604ae0600         mov word ptr [0xae04], 6
4C9B:  c70606ae0600         mov word ptr [0xae06], 6
4CA1:  c70608ae0300         mov word ptr [0xae08], 3
4CA7:  c7060aae0300         mov word ptr [0xae0a], 3
4CAD:  a168ad               mov ax, word ptr [0xad68]
4CB0:  a30cae               mov word ptr [0xae0c], ax
4CB3:  833e16ae00           cmp word ptr [0xae16], 0
4CB8:  7508                 jne L0x4cc2
4CBA:  a164ad               mov ax, word ptr [0xad64]
4CBD:  a30eae               mov word ptr [0xae0e], ax
4CC0:  eb67                 jmp L0x4d29
4CC2:  833e16ae01           cmp word ptr [0xae16], 1
4CC7:  7512                 jne L0x4cdb
4CC9:  a16ead               mov ax, word ptr [0xad6e]
4CCC:  833e22ae00           cmp word ptr [0xae22], 0
4CD1:  7503                 jne L0x4cd6
4CD3:  a194ad               mov ax, word ptr [0xad94]
4CD6:  a30eae               mov word ptr [0xae0e], ax
4CD9:  eb4e                 jmp L0x4d29
4CDB:  833e16ae02           cmp word ptr [0xae16], 2
4CE0:  7512                 jne L0x4cf4
4CE2:  a17aad               mov ax, word ptr [0xad7a]
4CE5:  833e24ae00           cmp word ptr [0xae24], 0
4CEA:  7503                 jne L0x4cef
4CEC:  a196ad               mov ax, word ptr [0xad96]
4CEF:  a30eae               mov word ptr [0xae0e], ax
4CF2:  eb35                 jmp L0x4d29
4CF4:  833e16ae03           cmp word ptr [0xae16], 3
4CF9:  7512                 jne L0x4d0d
4CFB:  a182ad               mov ax, word ptr [0xad82]
4CFE:  833e26ae00           cmp word ptr [0xae26], 0
4D03:  7503                 jne L0x4d08
4D05:  a198ad               mov ax, word ptr [0xad98]
4D08:  a30eae               mov word ptr [0xae0e], ax
4D0B:  eb1c                 jmp L0x4d29
4D0D:  833e16ae04           cmp word ptr [0xae16], 4
4D12:  7508                 jne L0x4d1c
4D14:  a18ead               mov ax, word ptr [0xad8e]
4D17:  a30eae               mov word ptr [0xae0e], ax
4D1A:  eb0d                 jmp L0x4d29
4D1C:  833e16ae05           cmp word ptr [0xae16], 5
4D21:  750c                 jne L0x4d2f
4D23:  a17ead               mov ax, word ptr [0xad7e]
4D26:  a30eae               mov word ptr [0xae0e], ax
4D29:  c70618ae0100         mov word ptr [0xae18], 1
4D2F:  1f                   pop ds
4D30:  58                   pop ax
4D31:  cb                   retf 
