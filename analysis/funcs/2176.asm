FUNC 2176  size=120
2176:  50                   push ax
2177:  53                   push bx
2178:  57                   push di
2179:  56                   push si
217A:  52                   push dx
217B:  1e                   push ds
217C:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
217F:  8ed8                 mov ds, ax
2181:  833eedf400           cmp word ptr [0xf4ed], 0
2186:  7427                 je L0x21af
2188:  c706a1f50100         mov word ptr [0xf5a1], 1
218E:  be0000               mov si, 0
2191:  bf2887               mov di, 0x8728
2194:  badbf4               mov dx, 0xf4db
2197:  0e                   push cs
2198:  e84c43               call L0x64e7
219B:  c7069bf50000         mov word ptr [0xf59b], 0
21A1:  c70699f5df0e         mov word ptr [0xf599], 0xedf
21A7:  c70697f52b19         mov word ptr [0xf597], 0x192b
21AD:  eb27                 jmp L0x21d6
21AF:  c706a1f50000         mov word ptr [0xf5a1], 0
21B5:  be0000               mov si, 0
21B8:  bf2887               mov di, 0x8728
21BB:  bae4f4               mov dx, 0xf4e4
21BE:  0e                   push cs
21BF:  e82543               call L0x64e7
21C2:  c7069bf50000         mov word ptr [0xf59b], 0
21C8:  c70699f5dc0e         mov word ptr [0xf599], 0xedc
21CE:  c70697f52b19         mov word ptr [0xf597], 0x192b
21D4:  eb00                 jmp L0x21d6
21D6:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
21D9:  8ed8                 mov ds, ax
21DB:  33f6                 xor si, si
21DD:  bf3a0c               mov di, 0xc3a
21E0:  ba4d30               mov dx, 0x304d
21E3:  0e                   push cs
21E4:  e80043               call L0x64e7
21E7:  1f                   pop ds
21E8:  5a                   pop dx
21E9:  5e                   pop si
21EA:  5f                   pop di
21EB:  5b                   pop bx
21EC:  58                   pop ax
21ED:  cb                   retf 
