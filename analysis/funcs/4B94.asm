FUNC 4B94  size=235
4B94:  50                   push ax
4B95:  1e                   push ds
4B96:  53                   push bx
4B97:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
4B9A:  8ed8                 mov ds, ax
4B9C:  833e6af600           cmp word ptr [0xf66a], 0
4BA1:  0f85d600             jne L0x4c7b
4BA5:  8b1e4af7             mov bx, word ptr [0xf74a]
4BA9:  a146f6               mov ax, word ptr [0xf646]
4BAC:  89874cf7             mov word ptr [bx - 0x8b4], ax
4BB0:  83064af702           add word ptr [0xf74a], 2
4BB5:  833e4af708           cmp word ptr [0xf74a], 8
4BBA:  7506                 jne L0x4bc2
4BBC:  c7064af70000         mov word ptr [0xf74a], 0
4BC2:  bb0000               mov bx, 0
4BC5:  8b874cf7             mov ax, word ptr [bx - 0x8b4]
4BC9:  83f800               cmp ax, 0
4BCC:  7442                 je L0x4c10
4BCE:  83f85f               cmp ax, 0x5f
4BD1:  7216                 jb L0x4be9
4BD3:  83c302               add bx, 2
4BD6:  83fb08               cmp bx, 8
4BD9:  72ea                 jb L0x4bc5
4BDB:  c7064ef60100         mov word ptr [0xf64e], 1
4BE1:  c7064cf62300         mov word ptr [0xf64c], 0x23
4BE7:  eb5c                 jmp L0x4c45
4BE9:  bb0000               mov bx, 0
4BEC:  8b874cf7             mov ax, word ptr [bx - 0x8b4]
4BF0:  83f800               cmp ax, 0
4BF3:  741b                 je L0x4c10
4BF5:  83f85f               cmp ax, 0x5f
4BF8:  7716                 ja L0x4c10
4BFA:  83c302               add bx, 2
4BFD:  83fb08               cmp bx, 8
4C00:  72ea                 jb L0x4bec
4C02:  c7064ef60200         mov word ptr [0xf64e], 2
4C08:  c7064cf62300         mov word ptr [0xf64c], 0x23
4C0E:  eb35                 jmp L0x4c45
4C10:  0e                   push cs
4C11:  e8401a               call L0x6654
4C14:  83e31e               and bx, 0x1e
4C17:  813e46f69100         cmp word ptr [0xf646], 0x91
4C1D:  7208                 jb L0x4c27
4C1F:  c7064ef60100         mov word ptr [0xf64e], 1
4C25:  eb17                 jmp L0x4c3e
4C27:  833e46f614           cmp word ptr [0xf646], 0x14
4C2C:  7708                 ja L0x4c36
4C2E:  c7064ef60200         mov word ptr [0xf64e], 2
4C34:  eb08                 jmp L0x4c3e
4C36:  8b8726f7             mov ax, word ptr [bx - 0x8da]
4C3A:  891e4ef6             mov word ptr [0xf64e], bx
4C3E:  8b8704f7             mov ax, word ptr [bx - 0x8fc]
4C42:  a34cf6               mov word ptr [0xf64c], ax
4C45:  c7068af60100         mov word ptr [0xf68a], 1
4C4B:  c7066ef60800         mov word ptr [0xf66e], 8
4C51:  c70670f60800         mov word ptr [0xf670], 8
4C57:  c70672f60300         mov word ptr [0xf672], 3
4C5D:  c70674f60300         mov word ptr [0xf674], 3
4C63:  a1faf5               mov ax, word ptr [0xf5fa]
4C66:  a366f6               mov word ptr [0xf666], ax
4C69:  a1fcf5               mov ax, word ptr [0xf5fc]
4C6C:  a368f6               mov word ptr [0xf668], ax
4C6F:  c7068ef60000         mov word ptr [0xf68e], 0
4C75:  c7066af60100         mov word ptr [0xf66a], 1
4C7B:  5b                   pop bx
4C7C:  1f                   pop ds
4C7D:  58                   pop ax
4C7E:  cb                   retf 
