FUNC 2383  size=116
2383:  50                   push ax
2384:  56                   push si
2385:  53                   push bx
2386:  1e                   push ds
2387:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
238A:  8ed8                 mov ds, ax
238C:  833e41fa00           cmp word ptr [0xfa41], 0
2391:  7425                 je L0x23b8
2393:  ff0e41fa             dec word ptr [0xfa41]
2397:  8b363bfa             mov si, word ptr [0xfa3b]
239B:  8b3e3dfa             mov di, word ptr [0xfa3d]
239F:  b300                 mov bl, 0
23A1:  0e                   push cs
23A2:  e8f339               call L0x5d98
23A5:  8b363bfa             mov si, word ptr [0xfa3b]
23A9:  8b3e3dfa             mov di, word ptr [0xfa3d]
23AD:  83c71e               add di, 0x1e
23B0:  b300                 mov bl, 0
23B2:  0e                   push cs
23B3:  e8e239               call L0x5d98
23B6:  eb3a                 jmp L0x23f2
23B8:  a143fa               mov ax, word ptr [0xfa43]
23BB:  a341fa               mov word ptr [0xfa41], ax
23BE:  8b363bfa             mov si, word ptr [0xfa3b]
23C2:  8b3e3dfa             mov di, word ptr [0xfa3d]
23C6:  b300                 mov bl, 0
23C8:  0e                   push cs
23C9:  e8cc39               call L0x5d98
23CC:  8b363bfa             mov si, word ptr [0xfa3b]
23D0:  8b3e3dfa             mov di, word ptr [0xfa3d]
23D4:  83c71e               add di, 0x1e
23D7:  b300                 mov bl, 0
23D9:  0e                   push cs
23DA:  e8bb39               call L0x5d98
23DD:  89363bfa             mov word ptr [0xfa3b], si
23E1:  ff0e3ffa             dec word ptr [0xfa3f]
23E5:  833e3ffa00           cmp word ptr [0xfa3f], 0
23EA:  7506                 jne L0x23f2
23EC:  c70639fa0000         mov word ptr [0xfa39], 0
23F2:  1f                   pop ds
23F3:  5b                   pop bx
23F4:  5e                   pop si
23F5:  58                   pop ax
23F6:  cb                   retf 
