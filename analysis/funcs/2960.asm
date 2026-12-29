FUNC 2960  size=227
2960:  50                   push ax
2961:  56                   push si
2962:  57                   push di
2963:  53                   push bx
2964:  1e                   push ds
2965:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2968:  8ed8                 mov ds, ax
296A:  833e29f500           cmp word ptr [0xf529], 0
296F:  7416                 je L0x2987
2971:  ff0e29f5             dec word ptr [0xf529]
2975:  8b362df5             mov si, word ptr [0xf52d]
2979:  8b3e37f5             mov di, word ptr [0xf537]
297D:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
2980:  0e                   push cs
2981:  e8e002               call L0x2c64
2984:  e9b600               jmp L0x2a3d
2987:  a12bf5               mov ax, word ptr [0xf52b]
298A:  a329f5               mov word ptr [0xf529], ax
298D:  8b362df5             mov si, word ptr [0xf52d]
2991:  8b3e37f5             mov di, word ptr [0xf537]
2995:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
2998:  0e                   push cs
2999:  e8c802               call L0x2c64
299C:  89362df5             mov word ptr [0xf52d], si
29A0:  ff0e25f5             dec word ptr [0xf525]
29A4:  833e25f500           cmp word ptr [0xf525], 0
29A9:  0f859000             jne L0x2a3d
29AD:  833e39f500           cmp word ptr [0xf539], 0
29B2:  7517                 jne L0x29cb
29B4:  ff0e31f5             dec word ptr [0xf531]
29B8:  833e31f500           cmp word ptr [0xf531], 0
29BD:  7518                 jne L0x29d7
29BF:  0e                   push cs
29C0:  e81e1c               call L0x45e1
29C3:  c70685f5fa00         mov word ptr [0xf585], 0xfa
29C9:  eb72                 jmp L0x2a3d
29CB:  c70631f50000         mov word ptr [0xf531], 0
29D1:  0e                   push cs
29D2:  e873f6               call L0x2048
29D5:  eb66                 jmp L0x2a3d
29D7:  a127f5               mov ax, word ptr [0xf527]
29DA:  a325f5               mov word ptr [0xf525], ax
29DD:  a12ff5               mov ax, word ptr [0xf52f]
29E0:  a32df5               mov word ptr [0xf52d], ax
29E3:  833e31f508           cmp word ptr [0xf531], 8
29E8:  742a                 je L0x2a14
29EA:  833e31f501           cmp word ptr [0xf531], 1
29EF:  7548                 jne L0x2a39
29F1:  c70625f50700         mov word ptr [0xf525], 7
29F7:  c70627f50700         mov word ptr [0xf527], 7
29FD:  c70629f50500         mov word ptr [0xf529], 5
2A03:  c7062bf50500         mov word ptr [0xf52b], 5
2A09:  a13df5               mov ax, word ptr [0xf53d]
2A0C:  a32df5               mov word ptr [0xf52d], ax
2A0F:  a32ff5               mov word ptr [0xf52f], ax
2A12:  eb29                 jmp L0x2a3d
2A14:  c70625f50300         mov word ptr [0xf525], 3
2A1A:  c70627f50300         mov word ptr [0xf527], 3
2A20:  c70629f50500         mov word ptr [0xf529], 5
2A26:  c7062bf50400         mov word ptr [0xf52b], 4
2A2C:  a13ff5               mov ax, word ptr [0xf53f]
2A2F:  a32df5               mov word ptr [0xf52d], ax
2A32:  a32ff5               mov word ptr [0xf52f], ax
2A35:  0e                   push cs
2A36:  e86a1b               call L0x45a3
2A39:  0e                   push cs
2A3A:  e81e1a               call L0x445b
2A3D:  1f                   pop ds
2A3E:  5b                   pop bx
2A3F:  5f                   pop di
2A40:  5e                   pop si
2A41:  58                   pop ax
2A42:  cb                   retf 
