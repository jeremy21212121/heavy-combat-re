FUNC 3717  size=69
3717:  50                   push ax
3718:  1e                   push ds
3719:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
371C:  8ed8                 mov ds, ax
371E:  833e1cae00           cmp word ptr [0xae1c], 0
3723:  7434                 je L0x3759
3725:  c70604ae0800         mov word ptr [0xae04], 8
372B:  c70608ae0c00         mov word ptr [0xae08], 0xc
3731:  c7060aae0a00         mov word ptr [0xae0a], 0xa
3737:  a19cad               mov ax, word ptr [0xad9c]
373A:  a30cae               mov word ptr [0xae0c], ax
373D:  c70618ae0100         mov word ptr [0xae18], 1
3743:  c7062cae0100         mov word ptr [0xae2c], 1
3749:  a168ad               mov ax, word ptr [0xad68]
374C:  a30eae               mov word ptr [0xae0e], ax
374F:  0e                   push cs
3750:  e82b10               call L0x477e
3753:  c7061eae0100         mov word ptr [0xae1e], 1
3759:  1f                   pop ds
375A:  58                   pop ax
375B:  cb                   retf 
