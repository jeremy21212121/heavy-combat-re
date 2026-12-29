FUNC 61C7  size=151
61C7:  50                   push ax
61C8:  56                   push si
61C9:  53                   push bx
61CA:  1e                   push ds
61CB:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
61CE:  8ed8                 mov ds, ax
61D0:  8b3692ad             mov si, word ptr [0xad92]
61D4:  8b3eb0ad             mov di, word ptr [0xadb0]
61D8:  0e                   push cs
61D9:  e86ffa               call L0x5c4b
61DC:  812eb0adc003         sub word ptr [0xadb0], 0x3c0
61E2:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
61E5:  8ed8                 mov ds, ax
61E7:  833eebf500           cmp word ptr [0xf5eb], 0
61EC:  7424                 je L0x6212
61EE:  833ec1f500           cmp word ptr [0xf5c1], 0
61F3:  751d                 jne L0x6212
61F5:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
61F8:  8ed8                 mov ds, ax
61FA:  813eb0adc030         cmp word ptr [0xadb0], 0x30c0
6200:  7757                 ja L0x6259
6202:  c706b4ad0000         mov word ptr [0xadb4], 0
6208:  0e                   push cs
6209:  e8bfe2               call L0x44cb
620C:  0e                   push cs
620D:  e88bd0               call L0x329b
6210:  eb1b                 jmp L0x622d
6212:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
6215:  8ed8                 mov ds, ax
6217:  813eb0adc017         cmp word ptr [0xadb0], 0x17c0
621D:  773a                 ja L0x6259
621F:  c706b4ad0000         mov word ptr [0xadb4], 0
6225:  0e                   push cs
6226:  e816e2               call L0x443f
6229:  0e                   push cs
622A:  e855fe               call L0x6082
622D:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
6230:  8ed8                 mov ds, ax
6232:  833eebf500           cmp word ptr [0xf5eb], 0
6237:  7511                 jne L0x624a
6239:  0e                   push cs
623A:  e8e9ee               call L0x5126
623D:  833e31f500           cmp word ptr [0xf531], 0
6242:  740a                 je L0x624e
6244:  0e                   push cs
6245:  e8fbc7               call L0x2a43
6248:  eb04                 jmp L0x624e
624A:  0e                   push cs
624B:  e801cf               call L0x314f
624E:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6251:  8ed8                 mov ds, ax
6253:  c70649fa1400         mov word ptr [0xfa49], 0x14
6259:  1f                   pop ds
625A:  5b                   pop bx
625B:  5e                   pop si
625C:  58                   pop ax
625D:  cb                   retf 
