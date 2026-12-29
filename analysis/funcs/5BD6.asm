FUNC 5BD6  size=117
5BD6:  50                   push ax
5BD7:  56                   push si
5BD8:  53                   push bx
5BD9:  1e                   push ds
5BDA:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
5BDD:  8ed8                 mov ds, ax
5BDF:  833e08ae00           cmp word ptr [0xae08], 0
5BE4:  740a                 je L0x5bf0
5BE6:  ff0e08ae             dec word ptr [0xae08]
5BEA:  0e                   push cs
5BEB:  e8c7ec               call L0x48b5
5BEE:  eb56                 jmp L0x5c46
5BF0:  a10aae               mov ax, word ptr [0xae0a]
5BF3:  a308ae               mov word ptr [0xae08], ax
5BF6:  0e                   push cs
5BF7:  e8bbec               call L0x48b5
5BFA:  89360cae             mov word ptr [0xae0c], si
5BFE:  ff0e04ae             dec word ptr [0xae04]
5C02:  833e04ae00           cmp word ptr [0xae04], 0
5C07:  753d                 jne L0x5c46
5C09:  c70618ae0000         mov word ptr [0xae18], 0
5C0F:  a10eae               mov ax, word ptr [0xae0e]
5C12:  a30cae               mov word ptr [0xae0c], ax
5C15:  833e1eae00           cmp word ptr [0xae1e], 0
5C1A:  7415                 je L0x5c31
5C1C:  0e                   push cs
5C1D:  e867da               call L0x3687
5C20:  ff0ef0ad             dec word ptr [0xadf0]
5C24:  833ef0ad00           cmp word ptr [0xadf0], 0
5C29:  751b                 jne L0x5c46
5C2B:  0e                   push cs
5C2C:  e8fabe               call L0x1b29
5C2F:  eb15                 jmp L0x5c46
5C31:  833e2cae00           cmp word ptr [0xae2c], 0
5C36:  740e                 je L0x5c46
5C38:  a12cae               mov ax, word ptr [0xae2c]
5C3B:  d1e8                 shr ax, 1
5C3D:  a31cae               mov word ptr [0xae1c], ax
5C40:  c7062cae0000         mov word ptr [0xae2c], 0
5C46:  1f                   pop ds
5C47:  5b                   pop bx
5C48:  5e                   pop si
5C49:  58                   pop ax
5C4A:  cb                   retf 
