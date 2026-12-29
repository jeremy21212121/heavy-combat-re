FUNC 522D  size=499
522D:  50                   push ax
522E:  53                   push bx
522F:  1e                   push ds
5230:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
5233:  8ed8                 mov ds, ax
5235:  833e6af600           cmp word ptr [0xf66a], 0
523A:  0f85de01             jne L0x541c
523E:  833e6cf600           cmp word ptr [0xf66c], 0
5243:  7578                 jne L0x52bd
5245:  c7066ef60300         mov word ptr [0xf66e], 3
524B:  c70670f60300         mov word ptr [0xf670], 3
5251:  c70672f60200         mov word ptr [0xf672], 2
5257:  c70674f60000         mov word ptr [0xf674], 0
525D:  c70666f60000         mov word ptr [0xf666], 0
5263:  c70668f60000         mov word ptr [0xf668], 0
5269:  c70656f60300         mov word ptr [0xf656], 3
526F:  c70658f60300         mov word ptr [0xf658], 3
5275:  c7065af60300         mov word ptr [0xf65a], 3
527B:  c7065cf60100         mov word ptr [0xf65c], 1
5281:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
5284:  8ed8                 mov ds, ax
5286:  8b1e66ad             mov bx, word ptr [0xad66]
528A:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
528D:  8ed8                 mov ds, ax
528F:  891e60f6             mov word ptr [0xf660], bx
5293:  891e62f6             mov word ptr [0xf662], bx
5297:  c70664f60100         mov word ptr [0xf664], 1
529D:  0e                   push cs
529E:  e842ff               call L0x51e3
52A1:  0e                   push cs
52A2:  e819f5               call L0x47be
52A5:  0e                   push cs
52A6:  e812fb               call L0x4dbb
52A9:  a18cf6               mov ax, word ptr [0xf68c]
52AC:  83e03f               and ax, 0x3f
52AF:  83f801               cmp ax, 1
52B2:  0f875a01             ja L0x5410
52B6:  0e                   push cs
52B7:  e88cf4               call L0x4746
52BA:  e95301               jmp L0x5410
52BD:  833e6cf601           cmp word ptr [0xf66c], 1
52C2:  7554                 jne L0x5318
52C4:  c7066ef60500         mov word ptr [0xf66e], 5
52CA:  c70670f60500         mov word ptr [0xf670], 5
52D0:  c70672f60800         mov word ptr [0xf672], 8
52D6:  c70674f60800         mov word ptr [0xf674], 8
52DC:  a1fef5               mov ax, word ptr [0xf5fe]
52DF:  a366f6               mov word ptr [0xf666], ax
52E2:  a368f6               mov word ptr [0xf668], ax
52E5:  c70676f61e00         mov word ptr [0xf676], 0x1e
52EB:  a14af6               mov ax, word ptr [0xf64a]
52EE:  05d403               add ax, 0x3d4
52F1:  a378f6               mov word ptr [0xf678], ax
52F4:  c7067af60400         mov word ptr [0xf67a], 4
52FA:  c7067cf60400         mov word ptr [0xf67c], 4
5300:  c7067ef60200         mov word ptr [0xf67e], 2
5306:  c70680f60200         mov word ptr [0xf680], 2
530C:  a100f6               mov ax, word ptr [0xf600]
530F:  a384f6               mov word ptr [0xf684], ax
5312:  a386f6               mov word ptr [0xf686], ax
5315:  e9f800               jmp L0x5410
5318:  833e6cf602           cmp word ptr [0xf66c], 2
531D:  7542                 jne L0x5361
531F:  833e3af600           cmp word ptr [0xf63a], 0
5324:  0f85f400             jne L0x541c
5328:  c7066ef60600         mov word ptr [0xf66e], 6
532E:  c70670f60600         mov word ptr [0xf670], 6
5334:  c70672f60a00         mov word ptr [0xf672], 0xa
533A:  c70674f60700         mov word ptr [0xf674], 7
5340:  a10af6               mov ax, word ptr [0xf60a]
5343:  a366f6               mov word ptr [0xf666], ax
5346:  a368f6               mov word ptr [0xf668], ax
5349:  c7063cf61900         mov word ptr [0xf63c], 0x19
534F:  a14af6               mov ax, word ptr [0xf64a]
5352:  83c000               add ax, 0
5355:  a33ef6               mov word ptr [0xf63e], ax
5358:  a10cf6               mov ax, word ptr [0xf60c]
535B:  a340f6               mov word ptr [0xf640], ax
535E:  e9af00               jmp L0x5410
5361:  833e6cf603           cmp word ptr [0xf66c], 3
5366:  7566                 jne L0x53ce
5368:  833e2cf600           cmp word ptr [0xf62c], 0
536D:  0f85ab00             jne L0x541c
5371:  c7066ef60200         mov word ptr [0xf66e], 2
5377:  c70670f60200         mov word ptr [0xf670], 2
537D:  c70672f60400         mov word ptr [0xf672], 4
5383:  c70674f63200         mov word ptr [0xf674], 0x32
5389:  a116f6               mov ax, word ptr [0xf616]
538C:  a366f6               mov word ptr [0xf666], ax
538F:  a368f6               mov word ptr [0xf668], ax
5392:  c7061cf60200         mov word ptr [0xf61c], 2
5398:  c7061ef60200         mov word ptr [0xf61e], 2
539E:  c70620f60300         mov word ptr [0xf620], 3
53A4:  c70622f60300         mov word ptr [0xf622], 3
53AA:  a118f6               mov ax, word ptr [0xf618]
53AD:  a324f6               mov word ptr [0xf624], ax
53B0:  a326f6               mov word ptr [0xf626], ax
53B3:  a14af6               mov ax, word ptr [0xf64a]
53B6:  05910c               add ax, 0xc91
53B9:  a328f6               mov word ptr [0xf628], ax
53BC:  c7062af60000         mov word ptr [0xf62a], 0
53C2:  c7062cf60100         mov word ptr [0xf62c], 1
53C8:  0e                   push cs
53C9:  e8abf0               call L0x4477
53CC:  eb42                 jmp L0x5410
53CE:  833e6cf604           cmp word ptr [0xf66c], 4
53D3:  7547                 jne L0x541c
53D5:  833e32f600           cmp word ptr [0xf632], 0
53DA:  7540                 jne L0x541c
53DC:  c7066ef60600         mov word ptr [0xf66e], 6
53E2:  c70670f60600         mov word ptr [0xf670], 6
53E8:  c70672f60600         mov word ptr [0xf672], 6
53EE:  c70674f60500         mov word ptr [0xf674], 5
53F4:  a112f6               mov ax, word ptr [0xf612]
53F7:  a366f6               mov word ptr [0xf666], ax
53FA:  a368f6               mov word ptr [0xf668], ax
53FD:  c70630f60f00         mov word ptr [0xf630], 0xf
5403:  a14af6               mov ax, word ptr [0xf64a]
5406:  056210               add ax, 0x1062
5409:  a32ef6               mov word ptr [0xf62e], ax
540C:  0e                   push cs
540D:  e8fef2               call L0x470e
5410:  c7066af60100         mov word ptr [0xf66a], 1
5416:  c70696f60000         mov word ptr [0xf696], 0
541C:  1f                   pop ds
541D:  5b                   pop bx
541E:  58                   pop ax
541F:  cb                   retf 
