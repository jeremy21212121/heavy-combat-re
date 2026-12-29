FUNC 1E20  size=259
1E20:  50                   push ax
1E21:  52                   push dx
1E22:  56                   push si
1E23:  1e                   push ds
1E24:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1E27:  8ed8                 mov ds, ax
1E29:  8b164dfa             mov dx, word ptr [0xfa4d]
1E2D:  83fa64               cmp dx, 0x64
1E30:  7233                 jb L0x1e65
1E32:  b80000               mov ax, 0
1E35:  83fa64               cmp dx, 0x64
1E38:  7206                 jb L0x1e40
1E3A:  83ea64               sub dx, 0x64
1E3D:  40                   inc ax
1E3E:  ebf5                 jmp L0x1e35
1E40:  a3cbfa               mov word ptr [0xfacb], ax
1E43:  b80000               mov ax, 0
1E46:  83fa0a               cmp dx, 0xa
1E49:  7206                 jb L0x1e51
1E4B:  83ea0a               sub dx, 0xa
1E4E:  40                   inc ax
1E4F:  ebf5                 jmp L0x1e46
1E51:  a3cdfa               mov word ptr [0xfacd], ax
1E54:  b80000               mov ax, 0
1E57:  83fa00               cmp dx, 0
1E5A:  7404                 je L0x1e60
1E5C:  4a                   dec dx
1E5D:  40                   inc ax
1E5E:  ebf7                 jmp L0x1e57
1E60:  a3cffa               mov word ptr [0xfacf], ax
1E63:  eb36                 jmp L0x1e9b
1E65:  83fa0a               cmp dx, 0xa
1E68:  7222                 jb L0x1e8c
1E6A:  b80000               mov ax, 0
1E6D:  83fa0a               cmp dx, 0xa
1E70:  7206                 jb L0x1e78
1E72:  83ea0a               sub dx, 0xa
1E75:  40                   inc ax
1E76:  ebf5                 jmp L0x1e6d
1E78:  a3cbfa               mov word ptr [0xfacb], ax
1E7B:  b80000               mov ax, 0
1E7E:  83fa00               cmp dx, 0
1E81:  7404                 je L0x1e87
1E83:  4a                   dec dx
1E84:  40                   inc ax
1E85:  ebf7                 jmp L0x1e7e
1E87:  a3cdfa               mov word ptr [0xfacd], ax
1E8A:  eb0f                 jmp L0x1e9b
1E8C:  b80000               mov ax, 0
1E8F:  83fa00               cmp dx, 0
1E92:  7404                 je L0x1e98
1E94:  4a                   dec dx
1E95:  40                   inc ax
1E96:  ebf7                 jmp L0x1e8f
1E98:  a3cbfa               mov word ptr [0xfacb], ax
1E9B:  833e4dfa64           cmp word ptr [0xfa4d], 0x64
1EA0:  721e                 jb L0x1ec0
1EA2:  8b36cffa             mov si, word ptr [0xfacf]
1EA6:  83fe00               cmp si, 0
1EA9:  7402                 je L0x1ead
1EAB:  d1e6                 shl si, 1
1EAD:  8b84a9fa             mov ax, word ptr [si - 0x557]
1EB1:  8b36c9fa             mov si, word ptr [0xfac9]
1EB5:  8936bdfa             mov word ptr [0xfabd], si
1EB9:  a3bffa               mov word ptr [0xfabf], ax
1EBC:  0e                   push cs
1EBD:  e8cdfe               call L0x1d8d
1EC0:  833e4dfa0a           cmp word ptr [0xfa4d], 0xa
1EC5:  721e                 jb L0x1ee5
1EC7:  8b36cdfa             mov si, word ptr [0xfacd]
1ECB:  83fe00               cmp si, 0
1ECE:  7402                 je L0x1ed2
1ED0:  d1e6                 shl si, 1
1ED2:  8b84a9fa             mov ax, word ptr [si - 0x557]
1ED6:  8b36c7fa             mov si, word ptr [0xfac7]
1EDA:  8936bdfa             mov word ptr [0xfabd], si
1EDE:  a3bffa               mov word ptr [0xfabf], ax
1EE1:  0e                   push cs
1EE2:  e8a8fe               call L0x1d8d
1EE5:  8b36cbfa             mov si, word ptr [0xfacb]
1EE9:  83fe00               cmp si, 0
1EEC:  7402                 je L0x1ef0
1EEE:  d1e6                 shl si, 1
1EF0:  8b84a9fa             mov ax, word ptr [si - 0x557]
1EF4:  8b36c5fa             mov si, word ptr [0xfac5]
1EF8:  8936bdfa             mov word ptr [0xfabd], si
1EFC:  a3bffa               mov word ptr [0xfabf], ax
1EFF:  0e                   push cs
1F00:  e88afe               call L0x1d8d
1F03:  c70645fa0000         mov word ptr [0xfa45], 0
1F09:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
1F0C:  8ed8                 mov ds, ax
1F0E:  33f6                 xor si, si
1F10:  bf0000               mov di, 0
1F13:  ba04fc               mov dx, 0xfc04
1F16:  0e                   push cs
1F17:  e8cd45               call L0x64e7
1F1A:  0e                   push cs
1F1B:  e8c925               call L0x44e7
1F1E:  1f                   pop ds
1F1F:  5e                   pop si
1F20:  5a                   pop dx
1F21:  58                   pop ax
1F22:  cb                   retf 
