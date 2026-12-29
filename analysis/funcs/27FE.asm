FUNC 27FE  size=170
27FE:  50                   push ax
27FF:  56                   push si
2800:  53                   push bx
2801:  1e                   push ds
2802:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
2805:  8ed8                 mov ds, ax
2807:  833e41fa00           cmp word ptr [0xfa41], 0
280C:  7436                 je L0x2844
280E:  ff0e41fa             dec word ptr [0xfa41]
2812:  8b363bfa             mov si, word ptr [0xfa3b]
2816:  8b3e3dfa             mov di, word ptr [0xfa3d]
281A:  b300                 mov bl, 0
281C:  0e                   push cs
281D:  e87835               call L0x5d98
2820:  8b363bfa             mov si, word ptr [0xfa3b]
2824:  8b3e3dfa             mov di, word ptr [0xfa3d]
2828:  83c71e               add di, 0x1e
282B:  b300                 mov bl, 0
282D:  0e                   push cs
282E:  e86735               call L0x5d98
2831:  8b363bfa             mov si, word ptr [0xfa3b]
2835:  8b3e3dfa             mov di, word ptr [0xfa3d]
2839:  83c73c               add di, 0x3c
283C:  b300                 mov bl, 0
283E:  0e                   push cs
283F:  e85635               call L0x5d98
2842:  eb5f                 jmp L0x28a3
2844:  a143fa               mov ax, word ptr [0xfa43]
2847:  a341fa               mov word ptr [0xfa41], ax
284A:  8b363bfa             mov si, word ptr [0xfa3b]
284E:  8b3e3dfa             mov di, word ptr [0xfa3d]
2852:  b300                 mov bl, 0
2854:  0e                   push cs
2855:  e84035               call L0x5d98
2858:  8b363bfa             mov si, word ptr [0xfa3b]
285C:  8b3e3dfa             mov di, word ptr [0xfa3d]
2860:  83c71e               add di, 0x1e
2863:  b300                 mov bl, 0
2865:  0e                   push cs
2866:  e82f35               call L0x5d98
2869:  8b363bfa             mov si, word ptr [0xfa3b]
286D:  8b3e3dfa             mov di, word ptr [0xfa3d]
2871:  83c73c               add di, 0x3c
2874:  b300                 mov bl, 0
2876:  0e                   push cs
2877:  e81e35               call L0x5d98
287A:  89363bfa             mov word ptr [0xfa3b], si
287E:  ff0e3ffa             dec word ptr [0xfa3f]
2882:  833e3ffa06           cmp word ptr [0xfa3f], 6
2887:  7504                 jne L0x288d
2889:  0e                   push cs
288A:  e83e1c               call L0x44cb
288D:  833e3ffa00           cmp word ptr [0xfa3f], 0
2892:  750f                 jne L0x28a3
2894:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2897:  8ed8                 mov ds, ax
2899:  c7067df50000         mov word ptr [0xf57d], 0
289F:  0e                   push cs
28A0:  e8a5f7               call L0x2048
28A3:  1f                   pop ds
28A4:  5b                   pop bx
28A5:  5e                   pop si
28A6:  58                   pop ax
28A7:  cb                   retf 
