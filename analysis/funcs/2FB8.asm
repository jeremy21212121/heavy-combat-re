FUNC 2FB8  size=242
2FB8:  50                   push ax
2FB9:  56                   push si
2FBA:  57                   push di
2FBB:  53                   push bx
2FBC:  1e                   push ds
2FBD:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
2FC0:  8ed8                 mov ds, ax
2FC2:  833ebff500           cmp word ptr [0xf5bf], 0
2FC7:  0f85d900             jne L0x30a4
2FCB:  833ebdf500           cmp word ptr [0xf5bd], 0
2FD0:  7415                 je L0x2fe7
2FD2:  813eeff5c100         cmp word ptr [0xf5ef], 0xc1
2FD8:  0f87c800             ja L0x30a4
2FDC:  803ef5f564           cmp byte ptr [0xf5f5], 0x64
2FE1:  0f87bf00             ja L0x30a4
2FE5:  eb1b                 jmp L0x3002
2FE7:  833eeff501           cmp word ptr [0xf5ef], 1
2FEC:  720b                 jb L0x2ff9
2FEE:  803ef5f564           cmp byte ptr [0xf5f5], 0x64
2FF3:  0f87ad00             ja L0x30a4
2FF7:  eb09                 jmp L0x3002
2FF9:  803ef5f532           cmp byte ptr [0xf5f5], 0x32
2FFE:  0f87a200             ja L0x30a4
3002:  833ec7f500           cmp word ptr [0xf5c7], 0
3007:  7440                 je L0x3049
3009:  ff0ec7f5             dec word ptr [0xf5c7]
300D:  8b36cbf5             mov si, word ptr [0xf5cb]
3011:  0e                   push cs
3012:  e8f203               call L0x3407
3015:  8b3ef3f5             mov di, word ptr [0xf5f3]
3019:  833ebdf500           cmp word ptr [0xf5bd], 0
301E:  7406                 je L0x3026
3020:  81c7dfa2             add di, 0xa2df
3024:  eb04                 jmp L0x302a
3026:  81c74fa1             add di, 0xa14f
302A:  803ef5f500           cmp byte ptr [0xf5f5], 0
302F:  740e                 je L0x303f
3031:  833eeff500           cmp word ptr [0xf5ef], 0
3036:  7707                 ja L0x303f
3038:  b400                 mov ah, 0
303A:  a0f5f5               mov al, byte ptr [0xf5f5]
303D:  2bf8                 sub di, ax
303F:  893ecff5             mov word ptr [0xf5cf], di
3043:  0e                   push cs
3044:  e8b705               call L0x35fe
3047:  eb5b                 jmp L0x30a4
3049:  a1c9f5               mov ax, word ptr [0xf5c9]
304C:  a3c7f5               mov word ptr [0xf5c7], ax
304F:  8b36cbf5             mov si, word ptr [0xf5cb]
3053:  0e                   push cs
3054:  e8b003               call L0x3407
3057:  8b3ef3f5             mov di, word ptr [0xf5f3]
305B:  833ebdf500           cmp word ptr [0xf5bd], 0
3060:  7406                 je L0x3068
3062:  81c7dfa2             add di, 0xa2df
3066:  eb04                 jmp L0x306c
3068:  81c74fa1             add di, 0xa14f
306C:  803ef5f500           cmp byte ptr [0xf5f5], 0
3071:  740e                 je L0x3081
3073:  833eeff500           cmp word ptr [0xf5ef], 0
3078:  7707                 ja L0x3081
307A:  b400                 mov ah, 0
307C:  a0f5f5               mov al, byte ptr [0xf5f5]
307F:  2bf8                 sub di, ax
3081:  893ecff5             mov word ptr [0xf5cf], di
3085:  0e                   push cs
3086:  e87505               call L0x35fe
3089:  8936cbf5             mov word ptr [0xf5cb], si
308D:  ff0ec3f5             dec word ptr [0xf5c3]
3091:  833ec3f500           cmp word ptr [0xf5c3], 0
3096:  750c                 jne L0x30a4
3098:  a1c5f5               mov ax, word ptr [0xf5c5]
309B:  a3c3f5               mov word ptr [0xf5c3], ax
309E:  a1cdf5               mov ax, word ptr [0xf5cd]
30A1:  a3cbf5               mov word ptr [0xf5cb], ax
30A4:  1f                   pop ds
30A5:  5b                   pop bx
30A6:  5f                   pop di
30A7:  5e                   pop si
30A8:  58                   pop ax
30A9:  cb                   retf 
