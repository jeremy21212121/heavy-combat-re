FUNC 5FF2  size=144
5FF2:  50                   push ax
5FF3:  56                   push si
5FF4:  53                   push bx
5FF5:  1e                   push ds
5FF6:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
5FF9:  8ed8                 mov ds, ax
5FFB:  833e29fa00           cmp word ptr [0xfa29], 0
6000:  7430                 je L0x6032
6002:  ff0e29fa             dec word ptr [0xfa29]
6006:  8b3623fa             mov si, word ptr [0xfa23]
600A:  8b3e25fa             mov di, word ptr [0xfa25]
600E:  8a1e20fa             mov bl, byte ptr [0xfa20]
6012:  0e                   push cs
6013:  e882fd               call L0x5d98
6016:  833e1efa00           cmp word ptr [0xfa1e], 0
601B:  7460                 je L0x607d
601D:  8b3623fa             mov si, word ptr [0xfa23]
6021:  8b3e25fa             mov di, word ptr [0xfa25]
6025:  83c71e               add di, 0x1e
6028:  8a1e20fa             mov bl, byte ptr [0xfa20]
602C:  0e                   push cs
602D:  e868fd               call L0x5d98
6030:  eb4b                 jmp L0x607d
6032:  a12bfa               mov ax, word ptr [0xfa2b]
6035:  a329fa               mov word ptr [0xfa29], ax
6038:  8b3623fa             mov si, word ptr [0xfa23]
603C:  8b3e25fa             mov di, word ptr [0xfa25]
6040:  8a1e20fa             mov bl, byte ptr [0xfa20]
6044:  0e                   push cs
6045:  e850fd               call L0x5d98
6048:  833e1efa00           cmp word ptr [0xfa1e], 0
604D:  7413                 je L0x6062
604F:  8b3623fa             mov si, word ptr [0xfa23]
6053:  8b3e25fa             mov di, word ptr [0xfa25]
6057:  83c71e               add di, 0x1e
605A:  8a1e20fa             mov bl, byte ptr [0xfa20]
605E:  0e                   push cs
605F:  e836fd               call L0x5d98
6062:  893623fa             mov word ptr [0xfa23], si
6066:  ff0e27fa             dec word ptr [0xfa27]
606A:  833e27fa00           cmp word ptr [0xfa27], 0
606F:  750c                 jne L0x607d
6071:  c70621fa0000         mov word ptr [0xfa21], 0
6077:  c7061efa0000         mov word ptr [0xfa1e], 0
607D:  1f                   pop ds
607E:  5b                   pop bx
607F:  5e                   pop si
6080:  58                   pop ax
6081:  cb                   retf 
