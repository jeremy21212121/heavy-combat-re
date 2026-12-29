FUNC 4AC7  size=205
4AC7:  50                   push ax
4AC8:  51                   push cx
4AC9:  1e                   push ds
4ACA:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
4ACD:  8ed8                 mov ds, ax
4ACF:  833e6af600           cmp word ptr [0xf66a], 0
4AD4:  0f85b800             jne L0x4b90
4AD8:  833e31f500           cmp word ptr [0xf531], 0
4ADD:  7425                 je L0x4b04
4ADF:  a137f5               mov ax, word ptr [0xf537]
4AE2:  83e814               sub ax, 0x14
4AE5:  b92800               mov cx, 0x28
4AE8:  3b0646f6             cmp ax, word ptr [0xf646]
4AEC:  7405                 je L0x4af3
4AEE:  40                   inc ax
4AEF:  e2f7                 loop L0x4ae8
4AF1:  eb11                 jmp L0x4b04
4AF3:  a137f5               mov ax, word ptr [0xf537]
4AF6:  83f878               cmp ax, 0x78
4AF9:  7703                 ja L0x4afe
4AFB:  83c03c               add ax, 0x3c
4AFE:  83e81e               sub ax, 0x1e
4B01:  a346f6               mov word ptr [0xf646], ax
4B04:  c70648f60000         mov word ptr [0xf648], 0
4B0A:  0e                   push cs
4B0B:  e8e8f5               call L0x40f6
4B0E:  c70638f60000         mov word ptr [0xf638], 0
4B14:  c7066ef60800         mov word ptr [0xf66e], 8
4B1A:  c70670f60800         mov word ptr [0xf670], 8
4B20:  c70672f60300         mov word ptr [0xf672], 3
4B26:  c70674f60300         mov word ptr [0xf674], 3
4B2C:  a1f8f5               mov ax, word ptr [0xf5f8]
4B2F:  a366f6               mov word ptr [0xf666], ax
4B32:  a146f6               mov ax, word ptr [0xf646]
4B35:  83c019               add ax, 0x19
4B38:  a350f6               mov word ptr [0xf650], ax
4B3B:  833e6cf600           cmp word ptr [0xf66c], 0
4B40:  7508                 jne L0x4b4a
4B42:  a1f6f5               mov ax, word ptr [0xf5f6]
4B45:  a368f6               mov word ptr [0xf668], ax
4B48:  eb3a                 jmp L0x4b84
4B4A:  833e6cf601           cmp word ptr [0xf66c], 1
4B4F:  7508                 jne L0x4b59
4B51:  a1fef5               mov ax, word ptr [0xf5fe]
4B54:  a368f6               mov word ptr [0xf668], ax
4B57:  eb2b                 jmp L0x4b84
4B59:  833e6cf602           cmp word ptr [0xf66c], 2
4B5E:  7508                 jne L0x4b68
4B60:  a10af6               mov ax, word ptr [0xf60a]
4B63:  a368f6               mov word ptr [0xf668], ax
4B66:  eb1c                 jmp L0x4b84
4B68:  833e6cf603           cmp word ptr [0xf66c], 3
4B6D:  7508                 jne L0x4b77
4B6F:  a116f6               mov ax, word ptr [0xf616]
4B72:  a368f6               mov word ptr [0xf668], ax
4B75:  eb0d                 jmp L0x4b84
4B77:  833e6cf604           cmp word ptr [0xf66c], 4
4B7C:  7506                 jne L0x4b84
4B7E:  a112f6               mov ax, word ptr [0xf612]
4B81:  a368f6               mov word ptr [0xf668], ax
4B84:  c7066af60100         mov word ptr [0xf66a], 1
4B8A:  c7068af60300         mov word ptr [0xf68a], 3
4B90:  1f                   pop ds
4B91:  59                   pop cx
4B92:  58                   pop ax
4B93:  cb                   retf 
