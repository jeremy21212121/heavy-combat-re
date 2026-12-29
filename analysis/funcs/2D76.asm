FUNC 2D76  size=213
2D76:  50                   push ax
2D77:  53                   push bx
2D78:  1e                   push ds
2D79:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2D7C:  8ed8                 mov ds, ax
2D7E:  833eedf402           cmp word ptr [0xf4ed], 2
2D83:  7408                 je L0x2d8d
2D85:  c706bdf50100         mov word ptr [0xf5bd], 1
2D8B:  eb06                 jmp L0x2d93
2D8D:  c706bdf50000         mov word ptr [0xf5bd], 0
2D93:  0e                   push cs
2D94:  e853ff               call L0x2cea
2D97:  c706bff50000         mov word ptr [0xf5bf], 0
2D9D:  c706c1f50000         mov word ptr [0xf5c1], 0
2DA3:  c706c3f50500         mov word ptr [0xf5c3], 5
2DA9:  c706c5f50500         mov word ptr [0xf5c5], 5
2DAF:  c706c7f50100         mov word ptr [0xf5c7], 1
2DB5:  c706c9f50100         mov word ptr [0xf5c9], 1
2DBB:  a1b7f5               mov ax, word ptr [0xf5b7]
2DBE:  a3cbf5               mov word ptr [0xf5cb], ax
2DC1:  a3cdf5               mov word ptr [0xf5cd], ax
2DC4:  c706d1f50400         mov word ptr [0xf5d1], 4
2DCA:  c706d3f50400         mov word ptr [0xf5d3], 4
2DD0:  c706d5f50100         mov word ptr [0xf5d5], 1
2DD6:  c706d7f50100         mov word ptr [0xf5d7], 1
2DDC:  a1b5f5               mov ax, word ptr [0xf5b5]
2DDF:  a3d9f5               mov word ptr [0xf5d9], ax
2DE2:  a3dbf5               mov word ptr [0xf5db], ax
2DE5:  c706dff50400         mov word ptr [0xf5df], 4
2DEB:  c706e1f50400         mov word ptr [0xf5e1], 4
2DF1:  c706e3f50800         mov word ptr [0xf5e3], 8
2DF7:  c706e5f50800         mov word ptr [0xf5e5], 8
2DFD:  a1b3f5               mov ax, word ptr [0xf5b3]
2E00:  a3e7f5               mov word ptr [0xf5e7], ax
2E03:  a3e9f5               mov word ptr [0xf5e9], ax
2E06:  833ebdf500           cmp word ptr [0xf5bd], 0
2E0B:  7419                 je L0x2e26
2E0D:  c706eff54001         mov word ptr [0xf5ef], 0x140
2E13:  c706f1f50000         mov word ptr [0xf5f1], 0
2E19:  c706cff51fa4         mov word ptr [0xf5cf], 0xa41f
2E1F:  c606f5f500           mov byte ptr [0xf5f5], 0
2E24:  eb17                 jmp L0x2e3d
2E26:  c706eff50000         mov word ptr [0xf5ef], 0
2E2C:  c706f1f50000         mov word ptr [0xf5f1], 0
2E32:  c706cff5f8a2         mov word ptr [0xf5cf], 0xa2f8
2E38:  c606f5f596           mov byte ptr [0xf5f5], 0x96
2E3D:  c706ebf50100         mov word ptr [0xf5eb], 1
2E43:  0e                   push cs
2E44:  e8b719               call L0x47fe
2E47:  1f                   pop ds
2E48:  5b                   pop bx
2E49:  58                   pop ax
2E4A:  cb                   retf 
