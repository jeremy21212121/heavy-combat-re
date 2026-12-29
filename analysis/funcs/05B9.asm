FUNC 05B9  size=371
05B9:  1e                   push ds
05BA:  51                   push cx
05BB:  56                   push si
05BC:  06                   push es
05BD:  55                   push bp
05BE:  53                   push bx
05BF:  52                   push dx
05C0:  9a900ff406           lcall L0x6f4, 0xf90  ; RELOC (seg += load_seg)
05C5:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
05C8:  8ed8                 mov ds, ax
05CA:  b80100               mov ax, 1
05CD:  a3f1fc               mov word ptr [0xfcf1], ax
05D0:  33f6                 xor si, si
05D2:  bf8c87               mov di, 0x878c
05D5:  ba43fc               mov dx, 0xfc43
05D8:  0e                   push cs
05D9:  e80b5f               call L0x64e7
05DC:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
05DF:  8ed8                 mov ds, ax
05E1:  be0200               mov si, 2
05E4:  baacf8               mov dx, 0xf8ac
05E7:  bf10a4               mov di, 0xa410
05EA:  0e                   push cs
05EB:  e8f95e               call L0x64e7
05EE:  8bfd                 mov di, bp
05F0:  be0200               mov si, 2
05F3:  893e0cfa             mov word ptr [0xfa0c], di
05F7:  81c710a4             add di, 0xa410
05FB:  bab6f8               mov dx, 0xf8b6
05FE:  0e                   push cs
05FF:  e8e55e               call L0x64e7
0602:  0e                   push cs
0603:  e80660               call L0x660c
0606:  0e                   push cs
0607:  e83b5e               call L0x6445
060A:  0e                   push cs
060B:  e86b0e               call L0x1479
060E:  c7060efa3741         mov word ptr [0xfa0e], 0x4137
0614:  0e                   push cs
0615:  e8f00e               call L0x1508
0618:  bb0000               mov bx, 0
061B:  b400                 mov ah, 0
061D:  cd16                 int 0x16
061F:  80fc01               cmp ah, 1
0622:  7505                 jne L0x629
0624:  b400                 mov ah, 0
0626:  e9de00               jmp L0x707
0629:  80fc48               cmp ah, 0x48
062C:  7525                 jne L0x653
062E:  0e                   push cs
062F:  e8263f               call L0x4558
0632:  83fb00               cmp bx, 0
0635:  7503                 jne L0x63a
0637:  bb0400               mov bx, 4
063A:  83eb01               sub bx, 1
063D:  0e                   push cs
063E:  e856ff               call L0x597
0641:  0e                   push cs
0642:  e8c75f               call L0x660c
0645:  0e                   push cs
0646:  e8fc5d               call L0x6445
0649:  0e                   push cs
064A:  e82c0e               call L0x1479
064D:  0e                   push cs
064E:  e8b70e               call L0x1508
0651:  ebc8                 jmp L0x61b
0653:  80fc50               cmp ah, 0x50
0656:  7527                 jne L0x67f
0658:  0e                   push cs
0659:  e8fc3e               call L0x4558
065C:  83fb03               cmp bx, 3
065F:  7505                 jne L0x666
0661:  bb0000               mov bx, 0
0664:  eb03                 jmp L0x669
0666:  83c301               add bx, 1
0669:  0e                   push cs
066A:  e82aff               call L0x597
066D:  0e                   push cs
066E:  e89b5f               call L0x660c
0671:  0e                   push cs
0672:  e8d05d               call L0x6445
0675:  0e                   push cs
0676:  e8000e               call L0x1479
0679:  0e                   push cs
067A:  e88b0e               call L0x1508
067D:  eb9c                 jmp L0x61b
067F:  80fc1c               cmp ah, 0x1c
0682:  7597                 jne L0x61b
0684:  83fb00               cmp bx, 0
0687:  7522                 jne L0x6ab
0689:  803ee0fa00           cmp byte ptr [0xfae0], 0
068E:  750c                 jne L0x69c
0690:  0e                   push cs
0691:  e8be0c               call L0x1352
0694:  0e                   push cs
0695:  e82c10               call L0x16c4
0698:  b400                 mov ah, 0
069A:  cd16                 int 0x16
069C:  0e                   push cs
069D:  e8f25d               call L0x6492
06A0:  b2fa                 mov dl, 0xfa
06A2:  0e                   push cs
06A3:  e8965f               call L0x663c
06A6:  b80100               mov ax, 1
06A9:  eb5c                 jmp L0x707
06AB:  83fb01               cmp bx, 1
06AE:  7517                 jne L0x6c7
06B0:  0e                   push cs
06B1:  e81f10               call L0x16d3
06B4:  0e                   push cs
06B5:  e8545f               call L0x660c
06B8:  0e                   push cs
06B9:  e8895d               call L0x6445
06BC:  0e                   push cs
06BD:  e8b90d               call L0x1479
06C0:  0e                   push cs
06C1:  e8440e               call L0x1508
06C4:  e954ff               jmp L0x61b
06C7:  83fb02               cmp bx, 2
06CA:  751b                 jne L0x6e7
06CC:  0e                   push cs
06CD:  e8c005               call L0xc90
06D0:  0e                   push cs
06D1:  e8385f               call L0x660c
06D4:  0e                   push cs
06D5:  e86d5d               call L0x6445
06D8:  0e                   push cs
06D9:  e89d0d               call L0x1479
06DC:  0e                   push cs
06DD:  e8b7fe               call L0x597
06E0:  0e                   push cs
06E1:  e8240e               call L0x1508
06E4:  e934ff               jmp L0x61b
06E7:  83fb03               cmp bx, 3
06EA:  751b                 jne L0x707
06EC:  0e                   push cs
06ED:  e8da01               call L0x8ca
06F0:  0e                   push cs
06F1:  e8185f               call L0x660c
06F4:  0e                   push cs
06F5:  e84d5d               call L0x6445
06F8:  0e                   push cs
06F9:  e87d0d               call L0x1479
06FC:  0e                   push cs
06FD:  e897fe               call L0x597
0700:  0e                   push cs
0701:  e8040e               call L0x1508
0704:  e914ff               jmp L0x61b
0707:  be0200               mov si, 2
070A:  bf10a4               mov di, 0xa410
070D:  ba63f8               mov dx, 0xf863
0710:  0e                   push cs
0711:  e8d35d               call L0x64e7
0714:  8bfd                 mov di, bp
0716:  be0200               mov si, 2
0719:  81c710a4             add di, 0xa410
071D:  ba6cf8               mov dx, 0xf86c
0720:  0e                   push cs
0721:  e8c35d               call L0x64e7
0724:  5a                   pop dx
0725:  5b                   pop bx
0726:  5d                   pop bp
0727:  07                   pop es
0728:  5e                   pop si
0729:  59                   pop cx
072A:  1f                   pop ds
072B:  cb                   retf 
