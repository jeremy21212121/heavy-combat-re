FUNC 390A  size=137
390A:  50                   push ax
390B:  51                   push cx
390C:  57                   push di
390D:  06                   push es
390E:  55                   push bp
390F:  52                   push dx
3910:  53                   push bx
3911:  1e                   push ds
3912:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3915:  8ed8                 mov ds, ax
3917:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
391A:  8ec0                 mov es, ax
391C:  33c9                 xor cx, cx
391E:  bd7206               mov bp, 0x672
3921:  b232                 mov dl, 0x32
3923:  8a840000             mov al, byte ptr [si]
3927:  46                   inc si
3928:  3cfe                 cmp al, 0xfe
392A:  7526                 jne L0x3952
392C:  8a8c0000             mov cl, byte ptr [si]
3930:  46                   inc si
3931:  8a840000             mov al, byte ptr [si]
3935:  46                   inc si
3936:  3cff                 cmp al, 0xff
3938:  7535                 jne L0x396f
393A:  47                   inc di
393B:  4d                   dec bp
393C:  feca                 dec dl
393E:  80fa00               cmp dl, 0
3941:  7506                 jne L0x3949
3943:  b232                 mov dl, 0x32
3945:  81c70e01             add di, 0x10e
3949:  83fd00               cmp bp, 0
394C:  743c                 je L0x398a
394E:  e2ea                 loop L0x393a
3950:  ebd1                 jmp L0x3923
3952:  3cff                 cmp al, 0xff
3954:  7403                 je L0x3959
3956:  268805               mov byte ptr es:[di], al
3959:  47                   inc di
395A:  4d                   dec bp
395B:  feca                 dec dl
395D:  80fa00               cmp dl, 0
3960:  7506                 jne L0x3968
3962:  b232                 mov dl, 0x32
3964:  81c70e01             add di, 0x10e
3968:  83fd00               cmp bp, 0
396B:  75b6                 jne L0x3923
396D:  eb1b                 jmp L0x398a
396F:  268805               mov byte ptr es:[di], al
3972:  47                   inc di
3973:  4d                   dec bp
3974:  feca                 dec dl
3976:  80fa00               cmp dl, 0
3979:  7506                 jne L0x3981
397B:  b232                 mov dl, 0x32
397D:  81c70e01             add di, 0x10e
3981:  83fd00               cmp bp, 0
3984:  7404                 je L0x398a
3986:  e2e7                 loop L0x396f
3988:  eb99                 jmp L0x3923
398A:  1f                   pop ds
398B:  5b                   pop bx
398C:  5a                   pop dx
398D:  5d                   pop bp
398E:  07                   pop es
398F:  5f                   pop di
3990:  59                   pop cx
3991:  58                   pop ax
3992:  cb                   retf 
