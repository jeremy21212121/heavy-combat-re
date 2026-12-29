FUNC 4D32  size=79
4D32:  50                   push ax
4D33:  1e                   push ds
4D34:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4D37:  8ed8                 mov ds, ax
4D39:  833e1eae00           cmp word ptr [0xae1e], 0
4D3E:  753e                 jne L0x4d7e
4D40:  833e04ae02           cmp word ptr [0xae04], 2
4D45:  7737                 ja L0x4d7e
4D47:  833e2cae00           cmp word ptr [0xae2c], 0
4D4C:  7530                 jne L0x4d7e
4D4E:  c7062cae0100         mov word ptr [0xae2c], 1
4D54:  c70604ae0500         mov word ptr [0xae04], 5
4D5A:  c70606ae0500         mov word ptr [0xae06], 5
4D60:  c70608ae0300         mov word ptr [0xae08], 3
4D66:  c7060aae0300         mov word ptr [0xae0a], 3
4D6C:  a16aad               mov ax, word ptr [0xad6a]
4D6F:  a30cae               mov word ptr [0xae0c], ax
4D72:  a1a2ad               mov ax, word ptr [0xada2]
4D75:  a30eae               mov word ptr [0xae0e], ax
4D78:  c70618ae0100         mov word ptr [0xae18], 1
4D7E:  1f                   pop ds
4D7F:  58                   pop ax
4D80:  cb                   retf 
