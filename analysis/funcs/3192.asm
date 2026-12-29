FUNC 3192  size=119
3192:  50                   push ax
3193:  57                   push di
3194:  52                   push dx
3195:  1e                   push ds
3196:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
3199:  8ed8                 mov ds, ax
319B:  be0200               mov si, 2
319E:  bf2887               mov di, 0x8728
31A1:  833ebdf500           cmp word ptr [0xf5bd], 0
31A6:  7405                 je L0x31ad
31A8:  ba95f4               mov dx, 0xf495
31AB:  eb03                 jmp L0x31b0
31AD:  baa0f4               mov dx, 0xf4a0
31B0:  0e                   push cs
31B1:  e83333               call L0x64e7
31B4:  c706b1f50000         mov word ptr [0xf5b1], 0
31BA:  c706dff50800         mov word ptr [0xf5df], 8
31C0:  c706e3f50400         mov word ptr [0xf5e3], 4
31C6:  c706e5f50500         mov word ptr [0xf5e5], 5
31CC:  a1b1f5               mov ax, word ptr [0xf5b1]
31CF:  a3e7f5               mov word ptr [0xf5e7], ax
31D2:  c706bff50100         mov word ptr [0xf5bf], 1
31D8:  c706c1f50100         mov word ptr [0xf5c1], 1
31DE:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
31E1:  8ed8                 mov ds, ax
31E3:  ff064ffa             inc word ptr [0xfa4f]
31E7:  0e                   push cs
31E8:  e84510               call L0x4230
31EB:  0e                   push cs
31EC:  e88d10               call L0x427c
31EF:  ff064ffa             inc word ptr [0xfa4f]
31F3:  0e                   push cs
31F4:  e83910               call L0x4230
31F7:  0e                   push cs
31F8:  e88110               call L0x427c
31FB:  a153fa               mov ax, word ptr [0xfa53]
31FE:  05d007               add ax, 0x7d0
3201:  a353fa               mov word ptr [0xfa53], ax
3204:  1f                   pop ds
3205:  5a                   pop dx
3206:  5f                   pop di
3207:  58                   pop ax
3208:  cb                   retf 
