FUNC 1BB0  size=178
1BB0:  50                   push ax
1BB1:  56                   push si
1BB2:  53                   push bx
1BB3:  1e                   push ds
1BB4:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
1BB7:  8ed8                 mov ds, ax
1BB9:  833e93f500           cmp word ptr [0xf593], 0
1BBE:  740b                 je L0x1bcb
1BC0:  ff0e93f5             dec word ptr [0xf593]
1BC4:  0e                   push cs
1BC5:  e89a00               call L0x1c62
1BC8:  e99200               jmp L0x1c5d
1BCB:  a195f5               mov ax, word ptr [0xf595]
1BCE:  a393f5               mov word ptr [0xf593], ax
1BD1:  0e                   push cs
1BD2:  e88d00               call L0x1c62
1BD5:  89368df5             mov word ptr [0xf58d], si
1BD9:  0e                   push cs
1BDA:  e8682c               call L0x4845
1BDD:  ff0e91f5             dec word ptr [0xf591]
1BE1:  833e91f504           cmp word ptr [0xf591], 4
1BE6:  7505                 jne L0x1bed
1BE8:  83068ff50a           add word ptr [0xf58f], 0xa
1BED:  83068ff50f           add word ptr [0xf58f], 0xf
1BF2:  833e91f501           cmp word ptr [0xf591], 1
1BF7:  752c                 jne L0x1c25
1BF9:  c70693f57d00         mov word ptr [0xf593], 0x7d
1BFF:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
1C02:  8ed8                 mov ds, ax
1C04:  33f6                 xor si, si
1C06:  bf0000               mov di, 0
1C09:  ba0ffc               mov dx, 0xfc0f
1C0C:  0e                   push cs
1C0D:  e8d748               call L0x64e7
1C10:  0e                   push cs
1C11:  e8e828               call L0x44fc
1C14:  0e                   push cs
1C15:  e82728               call L0x443f
1C18:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1C1B:  8ed8                 mov ds, ax
1C1D:  c70647fa4b00         mov word ptr [0xfa47], 0x4b
1C23:  eb38                 jmp L0x1c5d
1C25:  833e91f500           cmp word ptr [0xf591], 0
1C2A:  7531                 jne L0x1c5d
1C2C:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1C2F:  8ed8                 mov ds, ax
1C31:  c70657fa0200         mov word ptr [0xfa57], 2
1C37:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1C3A:  8ed8                 mov ds, ax
1C3C:  33f6                 xor si, si
1C3E:  bf0000               mov di, 0
1C41:  ba20f8               mov dx, 0xf820
1C44:  0e                   push cs
1C45:  e89f48               call L0x64e7
1C48:  0e                   push cs
1C49:  e82e49               call L0x657a
1C4C:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
1C4F:  8ed8                 mov ds, ax
1C51:  33f6                 xor si, si
1C53:  bf4015               mov di, 0x1540
1C56:  ba8430               mov dx, 0x3084
1C59:  0e                   push cs
1C5A:  e88a48               call L0x64e7
1C5D:  1f                   pop ds
1C5E:  5b                   pop bx
1C5F:  5e                   pop si
1C60:  58                   pop ax
1C61:  cb                   retf 
