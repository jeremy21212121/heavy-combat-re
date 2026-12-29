FUNC 4F71  size=76
4F71:  50                   push ax
4F72:  1e                   push ds
4F73:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
4F76:  8ed8                 mov ds, ax
4F78:  c7061eae0100         mov word ptr [0xae1e], 1
4F7E:  c70604ae0400         mov word ptr [0xae04], 4
4F84:  c70608ae0600         mov word ptr [0xae08], 6
4F8A:  c7060aae1700         mov word ptr [0xae0a], 0x17
4F90:  833eacad00           cmp word ptr [0xadac], 0
4F95:  7405                 je L0x4f9c
4F97:  a1a0ad               mov ax, word ptr [0xada0]
4F9A:  eb03                 jmp L0x4f9f
4F9C:  a19ead               mov ax, word ptr [0xad9e]
4F9F:  a30cae               mov word ptr [0xae0c], ax
4FA2:  c70618ae0100         mov word ptr [0xae18], 1
4FA8:  c7062cae0100         mov word ptr [0xae2c], 1
4FAE:  a168ad               mov ax, word ptr [0xad68]
4FB1:  a30eae               mov word ptr [0xae0e], ax
4FB4:  c706aead4b00         mov word ptr [0xadae], 0x4b
4FBA:  1f                   pop ds
4FBB:  58                   pop ax
4FBC:  cb                   retf 
