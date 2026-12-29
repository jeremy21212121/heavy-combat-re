FUNC 4230  size=76
4230:  50                   push ax
4231:  1e                   push ds
4232:  53                   push bx
4233:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
4236:  8ed8                 mov ds, ax
4238:  8b1e4ffa             mov bx, word ptr [0xfa4f]
423C:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
423F:  8ed8                 mov ds, ax
4241:  83fb0a               cmp bx, 0xa
4244:  750e                 jne L0x4254
4246:  c7064ead9600         mov word ptr [0xad4e], 0x96
424C:  a148ad               mov ax, word ptr [0xad48]
424F:  a350ad               mov word ptr [0xad50], ax
4252:  eb24                 jmp L0x4278
4254:  83fb14               cmp bx, 0x14
4257:  750e                 jne L0x4267
4259:  c7064ead9600         mov word ptr [0xad4e], 0x96
425F:  a14aad               mov ax, word ptr [0xad4a]
4262:  a350ad               mov word ptr [0xad50], ax
4265:  eb11                 jmp L0x4278
4267:  83fb1e               cmp bx, 0x1e
426A:  750c                 jne L0x4278
426C:  c7064ead9600         mov word ptr [0xad4e], 0x96
4272:  a14cad               mov ax, word ptr [0xad4c]
4275:  a350ad               mov word ptr [0xad50], ax
4278:  5b                   pop bx
4279:  1f                   pop ds
427A:  58                   pop ax
427B:  cb                   retf 
