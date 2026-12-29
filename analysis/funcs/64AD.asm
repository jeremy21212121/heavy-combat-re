FUNC 64AD  size=27
64AD:  50                   push ax
64AE:  57                   push di
64AF:  06                   push es
64B0:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
64B3:  8ec0                 mov es, ax
64B5:  33ff                 xor di, di
64B7:  33c0                 xor ax, ax
64B9:  268905               mov word ptr es:[di], ax
64BC:  47                   inc di
64BD:  47                   inc di
64BE:  81ff00fa             cmp di, 0xfa00
64C2:  76f5                 jbe L0x64b9
64C4:  07                   pop es
64C5:  5f                   pop di
64C6:  58                   pop ax
64C7:  cb                   retf 
