FUNC 5420  size=780
5420:  50                   push ax
5421:  53                   push bx
5422:  1e                   push ds
5423:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
5426:  8ed8                 mov ds, ax
5428:  833e18ae00           cmp word ptr [0xae18], 0
542D:  0f85f702             jne L0x5728
5431:  833e16ae00           cmp word ptr [0xae16], 0
5436:  0f85a200             jne L0x54dc
543A:  833e20ae00           cmp word ptr [0xae20], 0
543F:  0f84e502             je L0x5728
5443:  ff0e20ae             dec word ptr [0xae20]
5447:  c70604ae0300         mov word ptr [0xae04], 3
544D:  c70606ae0300         mov word ptr [0xae06], 3
5453:  c70608ae0200         mov word ptr [0xae08], 2
5459:  c7060aae0000         mov word ptr [0xae0a], 0
545F:  c7060cae0000         mov word ptr [0xae0c], 0
5465:  c7060eae0000         mov word ptr [0xae0e], 0
546B:  c706f6ad0300         mov word ptr [0xadf6], 3
5471:  c706f8ad0300         mov word ptr [0xadf8], 3
5477:  c706faad0300         mov word ptr [0xadfa], 3
547D:  c706fcad0100         mov word ptr [0xadfc], 1
5483:  a166ad               mov ax, word ptr [0xad66]
5486:  a3f2ad               mov word ptr [0xadf2], ax
5489:  a3f4ad               mov word ptr [0xadf4], ax
548C:  c7061aae0100         mov word ptr [0xae1a], 1
5492:  c706a8ad1400         mov word ptr [0xada8], 0x14
5498:  0e                   push cs
5499:  e8fef2               call L0x479a
549C:  a1b6ad               mov ax, word ptr [0xadb6]
549F:  83e03f               and ax, 0x3f
54A2:  83f801               cmp ax, 1
54A5:  7708                 ja L0x54af
54A7:  0e                   push cs
54A8:  e8b7f2               call L0x4762
54AB:  0e                   push cs
54AC:  e897f2               call L0x4746
54AF:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
54B2:  8ed8                 mov ds, ax
54B4:  833eebf500           cmp word ptr [0xf5eb], 0
54B9:  7511                 jne L0x54cc
54BB:  0e                   push cs
54BC:  e8c2f8               call L0x4d81
54BF:  833e31f500           cmp word ptr [0xf531], 0
54C4:  740e                 je L0x54d4
54C6:  0e                   push cs
54C7:  e817d7               call L0x2be1
54CA:  eb08                 jmp L0x54d4
54CC:  0e                   push cs
54CD:  e82edc               call L0x30fe
54D0:  0e                   push cs
54D1:  e8adf8               call L0x4d81
54D4:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
54D7:  8ed8                 mov ds, ax
54D9:  e94602               jmp L0x5722
54DC:  833e16ae01           cmp word ptr [0xae16], 1
54E1:  7574                 jne L0x5557
54E3:  833edaad00           cmp word ptr [0xadda], 0
54E8:  0f853c02             jne L0x5728
54EC:  833e22ae00           cmp word ptr [0xae22], 0
54F1:  0f843302             je L0x5728
54F5:  ff0e22ae             dec word ptr [0xae22]
54F9:  c70604ae0800         mov word ptr [0xae04], 8
54FF:  c70606ae0800         mov word ptr [0xae06], 8
5505:  c70608ae0100         mov word ptr [0xae08], 1
550B:  c7060aae0600         mov word ptr [0xae0a], 6
5511:  a16ead               mov ax, word ptr [0xad6e]
5514:  a30cae               mov word ptr [0xae0c], ax
5517:  833e22ae00           cmp word ptr [0xae22], 0
551C:  7503                 jne L0x5521
551E:  a194ad               mov ax, word ptr [0xad94]
5521:  a30eae               mov word ptr [0xae0e], ax
5524:  c706d8ad1800         mov word ptr [0xadd8], 0x18
552A:  a114ae               mov ax, word ptr [0xae14]
552D:  056310               add ax, 0x1063
5530:  a3dcad               mov word ptr [0xaddc], ax
5533:  c706dead0400         mov word ptr [0xadde], 4
5539:  c706e0ad0400         mov word ptr [0xade0], 4
553F:  c706e2ad0200         mov word ptr [0xade2], 2
5545:  c706e4ad0200         mov word ptr [0xade4], 2
554B:  a176ad               mov ax, word ptr [0xad76]
554E:  a3e6ad               mov word ptr [0xade6], ax
5551:  a3e8ad               mov word ptr [0xade8], ax
5554:  e9cb01               jmp L0x5722
5557:  833e16ae02           cmp word ptr [0xae16], 2
555C:  755c                 jne L0x55ba
555E:  833ed0ad00           cmp word ptr [0xadd0], 0
5563:  0f85c101             jne L0x5728
5567:  833e24ae00           cmp word ptr [0xae24], 0
556C:  0f84b801             je L0x5728
5570:  ff0e24ae             dec word ptr [0xae24]
5574:  c70604ae0600         mov word ptr [0xae04], 6
557A:  c70606ae0600         mov word ptr [0xae06], 6
5580:  c70608ae0200         mov word ptr [0xae08], 2
5586:  c7060aae0300         mov word ptr [0xae0a], 3
558C:  a17aad               mov ax, word ptr [0xad7a]
558F:  a30cae               mov word ptr [0xae0c], ax
5592:  833e24ae00           cmp word ptr [0xae24], 0
5597:  7503                 jne L0x559c
5599:  a196ad               mov ax, word ptr [0xad96]
559C:  a30eae               mov word ptr [0xae0e], ax
559F:  c706cead0c00         mov word ptr [0xadce], 0xc
55A5:  a114ae               mov ax, word ptr [0xae14]
55A8:  056310               add ax, 0x1063
55AB:  a3d2ad               mov word ptr [0xadd2], ax
55AE:  a17cad               mov ax, word ptr [0xad7c]
55B1:  a3d4ad               mov word ptr [0xadd4], ax
55B4:  a3d6ad               mov word ptr [0xadd6], ax
55B7:  e96801               jmp L0x5722
55BA:  833e16ae03           cmp word ptr [0xae16], 3
55BF:  757e                 jne L0x563f
55C1:  833ebead00           cmp word ptr [0xadbe], 0
55C6:  0f855e01             jne L0x5728
55CA:  833e26ae00           cmp word ptr [0xae26], 0
55CF:  0f845501             je L0x5728
55D3:  ff0e26ae             dec word ptr [0xae26]
55D7:  c70604ae0200         mov word ptr [0xae04], 2
55DD:  c70606ae0200         mov word ptr [0xae06], 2
55E3:  c70608ae0200         mov word ptr [0xae08], 2
55E9:  c7060aae3200         mov word ptr [0xae0a], 0x32
55EF:  a182ad               mov ax, word ptr [0xad82]
55F2:  a30cae               mov word ptr [0xae0c], ax
55F5:  833e26ae00           cmp word ptr [0xae26], 0
55FA:  7503                 jne L0x55ff
55FC:  a198ad               mov ax, word ptr [0xad98]
55FF:  a30eae               mov word ptr [0xae0e], ax
5602:  c706c0ad0200         mov word ptr [0xadc0], 2
5608:  c706c2ad0200         mov word ptr [0xadc2], 2
560E:  c706c4ad0300         mov word ptr [0xadc4], 3
5614:  c706c6ad0300         mov word ptr [0xadc6], 3
561A:  a186ad               mov ax, word ptr [0xad86]
561D:  a3c8ad               mov word ptr [0xadc8], ax
5620:  a3caad               mov word ptr [0xadca], ax
5623:  a114ae               mov ax, word ptr [0xae14]
5626:  05d717               add ax, 0x17d7
5629:  a3ccad               mov word ptr [0xadcc], ax
562C:  c706bcad0000         mov word ptr [0xadbc], 0
5632:  c706bead0100         mov word ptr [0xadbe], 1
5638:  0e                   push cs
5639:  e83bee               call L0x4477
563C:  e9e300               jmp L0x5722
563F:  833e16ae04           cmp word ptr [0xae16], 4
5644:  754d                 jne L0x5693
5646:  833eb4ad00           cmp word ptr [0xadb4], 0
564B:  0f85d900             jne L0x5728
564F:  833e28ae00           cmp word ptr [0xae28], 0
5654:  0f84d000             je L0x5728
5658:  ff0e28ae             dec word ptr [0xae28]
565C:  c70604ae0700         mov word ptr [0xae04], 7
5662:  c70606ae0700         mov word ptr [0xae06], 7
5668:  c70608ae0300         mov word ptr [0xae08], 3
566E:  c7060aae0300         mov word ptr [0xae0a], 3
5674:  a18ead               mov ax, word ptr [0xad8e]
5677:  a30cae               mov word ptr [0xae0c], ax
567A:  a30eae               mov word ptr [0xae0e], ax
567D:  c706b2ad0a00         mov word ptr [0xadb2], 0xa
5683:  a114ae               mov ax, word ptr [0xae14]
5686:  055710               add ax, 0x1057
5689:  a3b0ad               mov word ptr [0xadb0], ax
568C:  0e                   push cs
568D:  e87ef0               call L0x470e
5690:  e98f00               jmp L0x5722
5693:  833e16ae05           cmp word ptr [0xae16], 5
5698:  0f858600             jne L0x5722
569C:  833eeaad00           cmp word ptr [0xadea], 0
56A1:  0f858300             jne L0x5728
56A5:  833e20ae00           cmp word ptr [0xae20], 0
56AA:  7550                 jne L0x56fc
56AC:  833e22ae00           cmp word ptr [0xae22], 0
56B1:  7549                 jne L0x56fc
56B3:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
56B6:  8ed8                 mov ds, ax
56B8:  8b1e4ffa             mov bx, word ptr [0xfa4f]
56BC:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
56BF:  8ed8                 mov ds, ax
56C1:  83fb0a               cmp bx, 0xa
56C4:  721f                 jb L0x56e5
56C6:  833e24ae00           cmp word ptr [0xae24], 0
56CB:  752f                 jne L0x56fc
56CD:  83fb14               cmp bx, 0x14
56D0:  7213                 jb L0x56e5
56D2:  833e26ae00           cmp word ptr [0xae26], 0
56D7:  7523                 jne L0x56fc
56D9:  83fb1e               cmp bx, 0x1e
56DC:  7207                 jb L0x56e5
56DE:  833e28ae00           cmp word ptr [0xae28], 0
56E3:  7517                 jne L0x56fc
56E5:  ff0e2aae             dec word ptr [0xae2a]
56E9:  833e2aae00           cmp word ptr [0xae2a], 0
56EE:  750d                 jne L0x56fd
56F0:  c706eaadbc02         mov word ptr [0xadea], 0x2bc
56F6:  0e                   push cs
56F7:  e87eee               call L0x4578
56FA:  eb2c                 jmp L0x5728
56FC:  90                   nop 
56FD:  c70604ae0300         mov word ptr [0xae04], 3
5703:  c70606ae0300         mov word ptr [0xae06], 3
5709:  c70608ae0300         mov word ptr [0xae08], 3
570F:  c7060aae0300         mov word ptr [0xae0a], 3
5715:  a17ead               mov ax, word ptr [0xad7e]
5718:  a30cae               mov word ptr [0xae0c], ax
571B:  a30eae               mov word ptr [0xae0e], ax
571E:  0e                   push cs
571F:  e839ed               call L0x445b
5722:  c70618ae0100         mov word ptr [0xae18], 1
5728:  1f                   pop ds
5729:  5b                   pop bx
572A:  58                   pop ax
572B:  cb                   retf 
