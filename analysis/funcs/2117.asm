FUNC 2117  size=95
2117:  50                   push ax
2118:  1e                   push ds
2119:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
211C:  8ed8                 mov ds, ax
211E:  0e                   push cs
211F:  e85400               call L0x2176
2122:  c706a5f50400         mov word ptr [0xf5a5], 4
2128:  c706a7f50400         mov word ptr [0xf5a7], 4
212E:  c706a9f50800         mov word ptr [0xf5a9], 8
2134:  c706abf50800         mov word ptr [0xf5ab], 8
213A:  a19bf5               mov ax, word ptr [0xf59b]
213D:  a3adf5               mov word ptr [0xf5ad], ax
2140:  a3aff5               mov word ptr [0xf5af], ax
2143:  c7069ff50100         mov word ptr [0xf59f], 1
2149:  833ea1f500           cmp word ptr [0xf5a1], 0
214E:  7508                 jne L0x2158
2150:  c706a3f55811         mov word ptr [0xf5a3], 0x1158
2156:  eb06                 jmp L0x215e
2158:  c706a3f58e12         mov word ptr [0xf5a3], 0x128e
215E:  a190f6               mov ax, word ptr [0xf690]
2161:  83f800               cmp ax, 0
2164:  7409                 je L0x216f
2166:  812ea3f50005         sub word ptr [0xf5a3], 0x500
216C:  48                   dec ax
216D:  ebf2                 jmp L0x2161
216F:  0e                   push cs
2170:  e8ba23               call L0x452d
2173:  1f                   pop ds
2174:  58                   pop ax
2175:  cb                   retf 
