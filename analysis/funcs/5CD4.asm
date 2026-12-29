FUNC 5CD4  size=196
5CD4:  50                   push ax
5CD5:  56                   push si
5CD6:  53                   push bx
5CD7:  1e                   push ds
5CD8:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
5CDB:  8ed8                 mov ds, ax
5CDD:  803e5ffa4d           cmp byte ptr [0xfa5f], 0x4d
5CE2:  7419                 je L0x5cfd
5CE4:  803e5ffa4b           cmp byte ptr [0xfa5f], 0x4b
5CE9:  7522                 jne L0x5d0d
5CEB:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
5CEE:  8ed8                 mov ds, ax
5CF0:  833e16ae01           cmp word ptr [0xae16], 1
5CF5:  7516                 jne L0x5d0d
5CF7:  0e                   push cs
5CF8:  e813ed               call L0x4a0e
5CFB:  eb10                 jmp L0x5d0d
5CFD:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
5D00:  8ed8                 mov ds, ax
5D02:  833e16ae01           cmp word ptr [0xae16], 1
5D07:  7504                 jne L0x5d0d
5D09:  0e                   push cs
5D0A:  e822ed               call L0x4a2f
5D0D:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
5D10:  8ed8                 mov ds, ax
5D12:  833ee2ad00           cmp word ptr [0xade2], 0
5D17:  7406                 je L0x5d1f
5D19:  ff0ee2ad             dec word ptr [0xade2]
5D1D:  eb2f                 jmp L0x5d4e
5D1F:  a1e4ad               mov ax, word ptr [0xade4]
5D22:  a3e2ad               mov word ptr [0xade2], ax
5D25:  8b36e6ad             mov si, word ptr [0xade6]
5D29:  8b3edcad             mov di, word ptr [0xaddc]
5D2D:  0e                   push cs
5D2E:  e81aff               call L0x5c4b
5D31:  8936e6ad             mov word ptr [0xade6], si
5D35:  ff0edead             dec word ptr [0xadde]
5D39:  833edead00           cmp word ptr [0xadde], 0
5D3E:  751a                 jne L0x5d5a
5D40:  a1e0ad               mov ax, word ptr [0xade0]
5D43:  a3dead               mov word ptr [0xadde], ax
5D46:  a1e8ad               mov ax, word ptr [0xade8]
5D49:  a3e6ad               mov word ptr [0xade6], ax
5D4C:  eb0c                 jmp L0x5d5a
5D4E:  8b36e6ad             mov si, word ptr [0xade6]
5D52:  8b3edcad             mov di, word ptr [0xaddc]
5D56:  0e                   push cs
5D57:  e8f1fe               call L0x5c4b
5D5A:  812edcadc003         sub word ptr [0xaddc], 0x3c0
5D60:  813edcad0019         cmp word ptr [0xaddc], 0x1900
5D66:  772b                 ja L0x5d93
5D68:  c706daad0000         mov word ptr [0xadda], 0
5D6E:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
5D71:  8ed8                 mov ds, ax
5D73:  833eebf500           cmp word ptr [0xf5eb], 0
5D78:  740a                 je L0x5d84
5D7A:  0e                   push cs
5D7B:  e82cd3               call L0x30aa
5D7E:  0e                   push cs
5D7F:  e801f3               call L0x5083
5D82:  eb0f                 jmp L0x5d93
5D84:  833e31f500           cmp word ptr [0xf531], 0
5D89:  7404                 je L0x5d8f
5D8B:  0e                   push cs
5D8C:  e8c7cd               call L0x2b56
5D8F:  0e                   push cs
5D90:  e8f0f2               call L0x5083
5D93:  1f                   pop ds
5D94:  5b                   pop bx
5D95:  5e                   pop si
5D96:  58                   pop ax
5D97:  cb                   retf 
