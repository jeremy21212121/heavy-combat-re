FUNC 2276  size=191
2276:  50                   push ax
2277:  53                   push bx
2278:  1e                   push ds
2279:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
227C:  8ed8                 mov ds, ax
227E:  833e9ff503           cmp word ptr [0xf59f], 3
2283:  7509                 jne L0x228e
2285:  812ea3f54001         sub word ptr [0xf5a3], 0x140
228B:  e9a300               jmp L0x2331
228E:  a1a3f5               mov ax, word ptr [0xf5a3]
2291:  833ea1f500           cmp word ptr [0xf5a1], 0
2296:  7515                 jne L0x22ad
2298:  8b1e8cf6             mov bx, word ptr [0xf68c]
229C:  83e301               and bx, 1
229F:  83fb00               cmp bx, 0
22A2:  7501                 jne L0x22a5
22A4:  40                   inc ax
22A5:  054001               add ax, 0x140
22A8:  a3a3f5               mov word ptr [0xf5a3], ax
22AB:  eb13                 jmp L0x22c0
22AD:  8b1e8cf6             mov bx, word ptr [0xf68c]
22B1:  83e301               and bx, 1
22B4:  83fb00               cmp bx, 0
22B7:  7501                 jne L0x22ba
22B9:  48                   dec ax
22BA:  054001               add ax, 0x140
22BD:  a3a3f5               mov word ptr [0xf5a3], ax
22C0:  833e9ff502           cmp word ptr [0xf59f], 2
22C5:  7537                 jne L0x22fe
22C7:  3d209e               cmp ax, 0x9e20
22CA:  7265                 jb L0x2331
22CC:  0e                   push cs
22CD:  e86500               call L0x2335
22D0:  0e                   push cs
22D1:  e8f721               call L0x44cb
22D4:  0e                   push cs
22D5:  e81f01               call L0x23f7
22D8:  c7069ff50300         mov word ptr [0xf59f], 3
22DE:  c706a5f50500         mov word ptr [0xf5a5], 5
22E4:  c706a7f50500         mov word ptr [0xf5a7], 5
22EA:  c706a9f50500         mov word ptr [0xf5a9], 5
22F0:  c706abf50500         mov word ptr [0xf5ab], 5
22F6:  a197f5               mov ax, word ptr [0xf597]
22F9:  a3adf5               mov word ptr [0xf5ad], ax
22FC:  eb33                 jmp L0x2331
22FE:  3d6086               cmp ax, 0x8660
2301:  722e                 jb L0x2331
2303:  c7069ff50200         mov word ptr [0xf59f], 2
2309:  c706a5f50300         mov word ptr [0xf5a5], 3
230F:  c706a7f50300         mov word ptr [0xf5a7], 3
2315:  c706a9f50900         mov word ptr [0xf5a9], 9
231B:  c706abf50900         mov word ptr [0xf5ab], 9
2321:  a199f5               mov ax, word ptr [0xf599]
2324:  a3adf5               mov word ptr [0xf5ad], ax
2327:  812ea3f54006         sub word ptr [0xf5a3], 0x640
232D:  0e                   push cs
232E:  e8b223               call L0x46e3
2331:  1f                   pop ds
2332:  5b                   pop bx
2333:  58                   pop ax
2334:  cb                   retf 
