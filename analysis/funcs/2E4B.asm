FUNC 2E4B  size=166
2E4B:  50                   push ax
2E4C:  56                   push si
2E4D:  57                   push di
2E4E:  53                   push bx
2E4F:  1e                   push ds
2E50:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2E53:  8ed8                 mov ds, ax
2E55:  833ee3f500           cmp word ptr [0xf5e3], 0
2E5A:  741a                 je L0x2e76
2E5C:  0e                   push cs
2E5D:  e8ff04               call L0x335f
2E60:  ff0ee3f5             dec word ptr [0xf5e3]
2E64:  8b36e7f5             mov si, word ptr [0xf5e7]
2E68:  0e                   push cs
2E69:  e89b05               call L0x3407
2E6C:  8b3ef3f5             mov di, word ptr [0xf5f3]
2E70:  0e                   push cs
2E71:  e87e04               call L0x32f2
2E74:  eb75                 jmp L0x2eeb
2E76:  a1e5f5               mov ax, word ptr [0xf5e5]
2E79:  a3e3f5               mov word ptr [0xf5e3], ax
2E7C:  0e                   push cs
2E7D:  e8df04               call L0x335f
2E80:  8b36e7f5             mov si, word ptr [0xf5e7]
2E84:  0e                   push cs
2E85:  e87f05               call L0x3407
2E88:  8b3ef3f5             mov di, word ptr [0xf5f3]
2E8C:  0e                   push cs
2E8D:  e86204               call L0x32f2
2E90:  8936e7f5             mov word ptr [0xf5e7], si
2E94:  ff0edff5             dec word ptr [0xf5df]
2E98:  833ec1f500           cmp word ptr [0xf5c1], 0
2E9D:  7420                 je L0x2ebf
2E9F:  833edff504           cmp word ptr [0xf5df], 4
2EA4:  7508                 jne L0x2eae
2EA6:  c706e3f52800         mov word ptr [0xf5e3], 0x28
2EAC:  eb3d                 jmp L0x2eeb
2EAE:  833edff501           cmp word ptr [0xf5df], 1
2EB3:  750a                 jne L0x2ebf
2EB5:  c706e3f53c00         mov word ptr [0xf5e3], 0x3c
2EBB:  0e                   push cs
2EBC:  e8f015               call L0x44af
2EBF:  833edff500           cmp word ptr [0xf5df], 0
2EC4:  7525                 jne L0x2eeb
2EC6:  833ec1f500           cmp word ptr [0xf5c1], 0
2ECB:  7412                 je L0x2edf
2ECD:  c706ebf50000         mov word ptr [0xf5eb], 0
2ED3:  c706edf50000         mov word ptr [0xf5ed], 0
2ED9:  0e                   push cs
2EDA:  e86bf1               call L0x2048
2EDD:  eb0c                 jmp L0x2eeb
2EDF:  a1e1f5               mov ax, word ptr [0xf5e1]
2EE2:  a3dff5               mov word ptr [0xf5df], ax
2EE5:  a1e9f5               mov ax, word ptr [0xf5e9]
2EE8:  a3e7f5               mov word ptr [0xf5e7], ax
2EEB:  1f                   pop ds
2EEC:  5b                   pop bx
2EED:  5f                   pop di
2EEE:  5e                   pop si
2EEF:  58                   pop ax
2EF0:  cb                   retf 
