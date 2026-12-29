FUNC 2EF1  size=199
2EF1:  50                   push ax
2EF2:  56                   push si
2EF3:  57                   push di
2EF4:  53                   push bx
2EF5:  1e                   push ds
2EF6:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2EF9:  8ed8                 mov ds, ax
2EFB:  833ec1f500           cmp word ptr [0xf5c1], 0
2F00:  0f85ae00             jne L0x2fb2
2F04:  833ebff500           cmp word ptr [0xf5bf], 0
2F09:  741a                 je L0x2f25
2F0B:  833ed1f500           cmp word ptr [0xf5d1], 0
2F10:  7513                 jne L0x2f25
2F12:  8b36d9f5             mov si, word ptr [0xf5d9]
2F16:  0e                   push cs
2F17:  e8ed04               call L0x3407
2F1A:  8b3ef3f5             mov di, word ptr [0xf5f3]
2F1E:  0e                   push cs
2F1F:  e8d003               call L0x32f2
2F22:  e98d00               jmp L0x2fb2
2F25:  833ed5f500           cmp word ptr [0xf5d5], 0
2F2A:  7416                 je L0x2f42
2F2C:  ff0ed5f5             dec word ptr [0xf5d5]
2F30:  8b36d9f5             mov si, word ptr [0xf5d9]
2F34:  0e                   push cs
2F35:  e8cf04               call L0x3407
2F38:  8b3ef3f5             mov di, word ptr [0xf5f3]
2F3C:  0e                   push cs
2F3D:  e8b203               call L0x32f2
2F40:  eb70                 jmp L0x2fb2
2F42:  a1d7f5               mov ax, word ptr [0xf5d7]
2F45:  a3d5f5               mov word ptr [0xf5d5], ax
2F48:  8b36d9f5             mov si, word ptr [0xf5d9]
2F4C:  0e                   push cs
2F4D:  e8b704               call L0x3407
2F50:  8b3ef3f5             mov di, word ptr [0xf5f3]
2F54:  0e                   push cs
2F55:  e89a03               call L0x32f2
2F58:  8936d9f5             mov word ptr [0xf5d9], si
2F5C:  ff0ed1f5             dec word ptr [0xf5d1]
2F60:  833ed1f500           cmp word ptr [0xf5d1], 0
2F65:  754b                 jne L0x2fb2
2F67:  833ebff500           cmp word ptr [0xf5bf], 0
2F6C:  7544                 jne L0x2fb2
2F6E:  a1d3f5               mov ax, word ptr [0xf5d3]
2F71:  a3d1f5               mov word ptr [0xf5d1], ax
2F74:  a1dbf5               mov ax, word ptr [0xf5db]
2F77:  a3d9f5               mov word ptr [0xf5d9], ax
2F7A:  833ebdf500           cmp word ptr [0xf5bd], 0
2F7F:  7412                 je L0x2f93
2F81:  813eeff50401         cmp word ptr [0xf5ef], 0x104
2F87:  7729                 ja L0x2fb2
2F89:  0e                   push cs
2F8A:  e88b18               call L0x4818
2F8D:  0e                   push cs
2F8E:  e89c04               call L0x342d
2F91:  eb1f                 jmp L0x2fb2
2F93:  833eeff500           cmp word ptr [0xf5ef], 0
2F98:  7709                 ja L0x2fa3
2F9A:  803ef5f532           cmp byte ptr [0xf5f5], 0x32
2F9F:  7711                 ja L0x2fb2
2FA1:  eb07                 jmp L0x2faa
2FA3:  803ef5f564           cmp byte ptr [0xf5f5], 0x64
2FA8:  7708                 ja L0x2fb2
2FAA:  0e                   push cs
2FAB:  e86a18               call L0x4818
2FAE:  0e                   push cs
2FAF:  e87b04               call L0x342d
2FB2:  1f                   pop ds
2FB3:  5b                   pop bx
2FB4:  5f                   pop di
2FB5:  5e                   pop si
2FB6:  58                   pop ax
2FB7:  cb                   retf 
