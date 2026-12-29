FUNC 0C90  size=939
0C90:  50                   push ax
0C91:  1e                   push ds
0C92:  51                   push cx
0C93:  56                   push si
0C94:  06                   push es
0C95:  53                   push bx
0C96:  52                   push dx
0C97:  57                   push di
0C98:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
0C9B:  8ed8                 mov ds, ax
0C9D:  0e                   push cs
0C9E:  e8aafa               call L0x74b
0CA1:  0e                   push cs
0CA2:  e86759               call L0x660c
0CA5:  0e                   push cs
0CA6:  e89c57               call L0x6445
0CA9:  be0200               mov si, 2
0CAC:  ba32e7               mov dx, 0xe732
0CAF:  bf0000               mov di, 0
0CB2:  0e                   push cs
0CB3:  e83158               call L0x64e7
0CB6:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0CB9:  8ed8                 mov ds, ax
0CBB:  0e                   push cs
0CBC:  e8da08               call L0x1599
0CBF:  0e                   push cs
0CC0:  e89cfb               call L0x85f
0CC3:  c7060efaed53         mov word ptr [0xfa0e], 0x53ed
0CC9:  0e                   push cs
0CCA:  e83b08               call L0x1508
0CCD:  bb0000               mov bx, 0
0CD0:  b400                 mov ah, 0
0CD2:  cd16                 int 0x16
0CD4:  80fc01               cmp ah, 1
0CD7:  0f845303             je L0x102e
0CDB:  80fc48               cmp ah, 0x48
0CDE:  7531                 jne L0xd11
0CE0:  0e                   push cs
0CE1:  e87438               call L0x4558
0CE4:  83fb00               cmp bx, 0
0CE7:  7509                 jne L0xcf2
0CE9:  bb0400               mov bx, 4
0CEC:  c7060efaeda8         mov word ptr [0xfa0e], 0xa8ed
0CF2:  812e0efa4015         sub word ptr [0xfa0e], 0x1540
0CF8:  83eb01               sub bx, 1
0CFB:  0e                   push cs
0CFC:  e80d59               call L0x660c
0CFF:  0e                   push cs
0D00:  e84257               call L0x6445
0D03:  0e                   push cs
0D04:  e89208               call L0x1599
0D07:  0e                   push cs
0D08:  e854fb               call L0x85f
0D0B:  0e                   push cs
0D0C:  e8f907               call L0x1508
0D0F:  ebbf                 jmp L0xcd0
0D11:  80fc50               cmp ah, 0x50
0D14:  7533                 jne L0xd49
0D16:  0e                   push cs
0D17:  e83e38               call L0x4558
0D1A:  83fb03               cmp bx, 3
0D1D:  750b                 jne L0xd2a
0D1F:  c7060efaed53         mov word ptr [0xfa0e], 0x53ed
0D25:  bb0000               mov bx, 0
0D28:  eb09                 jmp L0xd33
0D2A:  81060efa4015         add word ptr [0xfa0e], 0x1540
0D30:  83c301               add bx, 1
0D33:  0e                   push cs
0D34:  e8d558               call L0x660c
0D37:  0e                   push cs
0D38:  e80a57               call L0x6445
0D3B:  0e                   push cs
0D3C:  e85a08               call L0x1599
0D3F:  0e                   push cs
0D40:  e81cfb               call L0x85f
0D43:  0e                   push cs
0D44:  e8c107               call L0x1508
0D47:  eb87                 jmp L0xcd0
0D49:  80fc1c               cmp ah, 0x1c
0D4C:  7582                 jne L0xcd0
0D4E:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0D51:  8ed8                 mov ds, ax
0D53:  891e05fa             mov word ptr [0xfa05], bx
0D57:  be0000               mov si, 0
0D5A:  ba84f8               mov dx, 0xf884
0D5D:  8b1e05fa             mov bx, word ptr [0xfa05]
0D61:  83fb00               cmp bx, 0
0D64:  7406                 je L0xd6c
0D66:  83c20a               add dx, 0xa
0D69:  4b                   dec bx
0D6A:  ebf5                 jmp L0xd61
0D6C:  bf0000               mov di, 0
0D6F:  0e                   push cs
0D70:  e87457               call L0x64e7
0D73:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0D76:  8ed8                 mov ds, ax
0D78:  be0000               mov si, 0
0D7B:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0D7E:  8ec0                 mov es, ax
0D80:  a105fa               mov ax, word ptr [0xfa05]
0D83:  bf92f9               mov di, 0xf992
0D86:  b91700               mov cx, 0x17
0D89:  83f800               cmp ax, 0
0D8C:  7406                 je L0xd94
0D8E:  83c717               add di, 0x17
0D91:  48                   dec ax
0D92:  ebf5                 jmp L0xd89
0D94:  268a04               mov al, byte ptr es:[si]
0D97:  888592f9             mov byte ptr [di - 0x66e], al
0D9B:  46                   inc si
0D9C:  47                   inc di
0D9D:  e2f5                 loop L0xd94
0D9F:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
0DA2:  8ed8                 mov ds, ax
0DA4:  bf0000               mov di, 0
0DA7:  b94400               mov cx, 0x44
0DAA:  268b04               mov ax, word ptr es:[si]
0DAD:  8985a8ad             mov word ptr [di - 0x5258], ax
0DB1:  83c602               add si, 2
0DB4:  83c702               add di, 2
0DB7:  e2f1                 loop L0xdaa
0DB9:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
0DBC:  8ed8                 mov ds, ax
0DBE:  bf0000               mov di, 0
0DC1:  b93e00               mov cx, 0x3e
0DC4:  268b04               mov ax, word ptr es:[si]
0DC7:  89851cf6             mov word ptr [di - 0x9e4], ax
0DCB:  83c602               add si, 2
0DCE:  83c702               add di, 2
0DD1:  e2f1                 loop L0xdc4
0DD3:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0DD6:  8ed8                 mov ds, ax
0DD8:  bf0000               mov di, 0
0DDB:  b91d00               mov cx, 0x1d
0DDE:  268b04               mov ax, word ptr es:[si]
0DE1:  89851cfa             mov word ptr [di - 0x5e4], ax
0DE5:  83c602               add si, 2
0DE8:  83c702               add di, 2
0DEB:  e2f1                 loop L0xdde
0DED:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
0DF0:  8ed8                 mov ds, ax
0DF2:  268b04               mov ax, word ptr es:[si]
0DF5:  83c602               add si, 2
0DF8:  83f800               cmp ax, 0
0DFB:  0f842001             je L0xf1f
0DFF:  83f801               cmp ax, 1
0E02:  0f84d601             je L0xfdc
0E06:  83f802               cmp ax, 2
0E09:  0f845201             je L0xf5f
0E0D:  83f803               cmp ax, 3
0E10:  0f84b600             je L0xeca
0E14:  83f804               cmp ax, 4
0E17:  745c                 je L0xe75
0E19:  83f805               cmp ax, 5
0E1C:  0f85ff00             jne L0xf1f
0E20:  268b04               mov ax, word ptr es:[si]
0E23:  83c602               add si, 2
0E26:  a3edf4               mov word ptr [0xf4ed], ax
0E29:  bf0000               mov di, 0
0E2C:  b90d00               mov cx, 0xd
0E2F:  268b04               mov ax, word ptr es:[si]
0E32:  898567f5             mov word ptr [di - 0xa99], ax
0E36:  83c602               add si, 2
0E39:  83c702               add di, 2
0E3C:  e2f1                 loop L0xe2f
0E3E:  0e                   push cs
0E3F:  e8d617               call L0x2618
0E42:  c7069ff50000         mov word ptr [0xf59f], 0
0E48:  c7069df50000         mov word ptr [0xf59d], 0
0E4E:  c706ebf50000         mov word ptr [0xf5eb], 0
0E54:  c706edf50000         mov word ptr [0xf5ed], 0
0E5A:  c70631f50000         mov word ptr [0xf531], 0
0E60:  c70633f50000         mov word ptr [0xf533], 0
0E66:  c70683f50000         mov word ptr [0xf583], 0
0E6C:  c70685f50000         mov word ptr [0xf585], 0
0E72:  e9b901               jmp L0x102e
0E75:  268b04               mov ax, word ptr es:[si]
0E78:  83c602               add si, 2
0E7B:  a3edf4               mov word ptr [0xf4ed], ax
0E7E:  bf0000               mov di, 0
0E81:  b90600               mov cx, 6
0E84:  268b04               mov ax, word ptr es:[si]
0E87:  898581f5             mov word ptr [di - 0xa7f], ax
0E8B:  83c602               add si, 2
0E8E:  83c702               add di, 2
0E91:  e2f1                 loop L0xe84
0E93:  0e                   push cs
0E94:  e86616               call L0x24fd
0E97:  c7069ff50000         mov word ptr [0xf59f], 0
0E9D:  c7069df50000         mov word ptr [0xf59d], 0
0EA3:  c706ebf50000         mov word ptr [0xf5eb], 0
0EA9:  c706edf50000         mov word ptr [0xf5ed], 0
0EAF:  c7067bf50000         mov word ptr [0xf57b], 0
0EB5:  c70679f50000         mov word ptr [0xf579], 0
0EBB:  c70631f50000         mov word ptr [0xf531], 0
0EC1:  c70633f50000         mov word ptr [0xf533], 0
0EC7:  e96401               jmp L0x102e
0ECA:  268b04               mov ax, word ptr es:[si]
0ECD:  83c602               add si, 2
0ED0:  a3edf4               mov word ptr [0xf4ed], ax
0ED3:  bf0000               mov di, 0
0ED6:  b90b00               mov cx, 0xb
0ED9:  268b04               mov ax, word ptr es:[si]
0EDC:  898525f5             mov word ptr [di - 0xadb], ax
0EE0:  83c602               add si, 2
0EE3:  83c702               add di, 2
0EE6:  e2f1                 loop L0xed9
0EE8:  0e                   push cs
0EE9:  e8bc19               call L0x28a8
0EEC:  c7069ff50000         mov word ptr [0xf59f], 0
0EF2:  c7069df50000         mov word ptr [0xf59d], 0
0EF8:  c706ebf50000         mov word ptr [0xf5eb], 0
0EFE:  c706edf50000         mov word ptr [0xf5ed], 0
0F04:  c70683f50000         mov word ptr [0xf583], 0
0F0A:  c70685f50000         mov word ptr [0xf585], 0
0F10:  c7067bf50000         mov word ptr [0xf57b], 0
0F16:  c70679f50000         mov word ptr [0xf579], 0
0F1C:  e90f01               jmp L0x102e
0F1F:  90                   nop 
0F20:  c7069ff50000         mov word ptr [0xf59f], 0
0F26:  c7069df50000         mov word ptr [0xf59d], 0
0F2C:  c70631f50000         mov word ptr [0xf531], 0
0F32:  c70633f50000         mov word ptr [0xf533], 0
0F38:  c70683f50000         mov word ptr [0xf583], 0
0F3E:  c70685f50000         mov word ptr [0xf585], 0
0F44:  c7067bf50000         mov word ptr [0xf57b], 0
0F4A:  c70679f50000         mov word ptr [0xf579], 0
0F50:  c706ebf50000         mov word ptr [0xf5eb], 0
0F56:  c706edf50000         mov word ptr [0xf5ed], 0
0F5C:  e9cf00               jmp L0x102e
0F5F:  268b04               mov ax, word ptr es:[si]
0F62:  83c602               add si, 2
0F65:  a3edf4               mov word ptr [0xf4ed], ax
0F68:  bf0000               mov di, 0
0F6B:  b91c00               mov cx, 0x1c
0F6E:  268b04               mov ax, word ptr es:[si]
0F71:  8985bdf5             mov word ptr [di - 0xa43], ax
0F75:  83c602               add si, 2
0F78:  83c702               add di, 2
0F7B:  e2f1                 loop L0xf6e
0F7D:  268a04               mov al, byte ptr es:[si]
0F80:  a2f5f5               mov byte ptr [0xf5f5], al
0F83:  46                   inc si
0F84:  833ec1f500           cmp word ptr [0xf5c1], 0
0F89:  741b                 je L0xfa6
0F8B:  be0200               mov si, 2
0F8E:  bf2887               mov di, 0x8728
0F91:  833ebdf500           cmp word ptr [0xf5bd], 0
0F96:  7405                 je L0xf9d
0F98:  ba95f4               mov dx, 0xf495
0F9B:  eb03                 jmp L0xfa0
0F9D:  baa0f4               mov dx, 0xf4a0
0FA0:  0e                   push cs
0FA1:  e84355               call L0x64e7
0FA4:  eb04                 jmp L0xfaa
0FA6:  0e                   push cs
0FA7:  e8401d               call L0x2cea
0FAA:  c7069ff50000         mov word ptr [0xf59f], 0
0FB0:  c7069df50000         mov word ptr [0xf59d], 0
0FB6:  c70631f50000         mov word ptr [0xf531], 0
0FBC:  c70633f50000         mov word ptr [0xf533], 0
0FC2:  c70683f50000         mov word ptr [0xf583], 0
0FC8:  c70685f50000         mov word ptr [0xf585], 0
0FCE:  c7067bf50000         mov word ptr [0xf57b], 0
0FD4:  c70679f50000         mov word ptr [0xf579], 0
0FDA:  eb52                 jmp L0x102e
0FDC:  268b04               mov ax, word ptr es:[si]
0FDF:  83c602               add si, 2
0FE2:  a3edf4               mov word ptr [0xf4ed], ax
0FE5:  bf0000               mov di, 0
0FE8:  b90a00               mov cx, 0xa
0FEB:  268b04               mov ax, word ptr es:[si]
0FEE:  89859df5             mov word ptr [di - 0xa63], ax
0FF2:  83c602               add si, 2
0FF5:  83c702               add di, 2
0FF8:  e2f1                 loop L0xfeb
0FFA:  0e                   push cs
0FFB:  e87811               call L0x2176
0FFE:  c706ebf50000         mov word ptr [0xf5eb], 0
1004:  c706edf50000         mov word ptr [0xf5ed], 0
100A:  c70631f50000         mov word ptr [0xf531], 0
1010:  c70633f50000         mov word ptr [0xf533], 0
1016:  c70683f50000         mov word ptr [0xf583], 0
101C:  c70685f50000         mov word ptr [0xf585], 0
1022:  c7067bf50000         mov word ptr [0xf57b], 0
1028:  c70679f50000         mov word ptr [0xf579], 0
102E:  0e                   push cs
102F:  e8faf6               call L0x72c
1032:  5f                   pop di
1033:  5a                   pop dx
1034:  5b                   pop bx
1035:  07                   pop es
1036:  5e                   pop si
1037:  59                   pop cx
1038:  1f                   pop ds
1039:  58                   pop ax
103A:  cb                   retf 
