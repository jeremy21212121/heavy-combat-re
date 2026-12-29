FUNC 688C  size=1722
688C:  50                   push ax
688D:  53                   push bx
688E:  51                   push cx
688F:  52                   push dx
6890:  57                   push di
6891:  56                   push si
6892:  55                   push bp
6893:  06                   push es
6894:  1e                   push ds
6895:  0e                   push cs
6896:  e8cefb               call L0x6467
6899:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
689C:  8ed8                 mov ds, ax
689E:  833e14fa01           cmp word ptr [0xfa14], 1
68A3:  0f841b01             je L0x69c2
68A7:  833e57fa00           cmp word ptr [0xfa57], 0
68AC:  0f851201             jne L0x69c2
68B0:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
68B3:  8ed8                 mov ds, ax
68B5:  a1b6ad               mov ax, word ptr [0xadb6]
68B8:  83e03f               and ax, 0x3f
68BB:  83f81f               cmp ax, 0x1f
68BE:  7704                 ja L0x68c4
68C0:  0e                   push cs
68C1:  e8cfd0               call L0x3993
68C4:  833e44ad00           cmp word ptr [0xad44], 0
68C9:  7411                 je L0x68dc
68CB:  ff0e44ad             dec word ptr [0xad44]
68CF:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
68D2:  8ed8                 mov ds, ax
68D4:  c6065ffa00           mov byte ptr [0xfa5f], 0
68D9:  e9e500               jmp L0x69c1
68DC:  833e1eae00           cmp word ptr [0xae1e], 0
68E1:  0f85dc00             jne L0x69c1
68E5:  833e3ead00           cmp word ptr [0xad3e], 0
68EA:  7525                 jne L0x6911
68EC:  0e                   push cs
68ED:  e864fd               call L0x6654
68F0:  83e30e               and bx, 0xe
68F3:  8b8752ad             mov ax, word ptr [bx - 0x52ae]
68F7:  a316ae               mov word ptr [0xae16], ax
68FA:  0e                   push cs
68FB:  e889fe               call L0x6787
68FE:  c7063ead0100         mov word ptr [0xad3e], 1
6904:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6907:  8ed8                 mov ds, ax
6909:  c6065ffa48           mov byte ptr [0xfa5f], 0x48
690E:  e9b000               jmp L0x69c1
6911:  833e3ead01           cmp word ptr [0xad3e], 1
6916:  7522                 jne L0x693a
6918:  833e1cae00           cmp word ptr [0xae1c], 0
691D:  0f84a000             je L0x69c1
6921:  c70644ad2800         mov word ptr [0xad44], 0x28
6927:  c7063ead0200         mov word ptr [0xad3e], 2
692D:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6930:  8ed8                 mov ds, ax
6932:  c60655fa04           mov byte ptr [0xfa55], 4
6937:  e98700               jmp L0x69c1
693A:  833e3ead02           cmp word ptr [0xad3e], 2
693F:  7518                 jne L0x6959
6941:  c7063ead0300         mov word ptr [0xad3e], 3
6947:  c70644ad2800         mov word ptr [0xad44], 0x28
694D:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6950:  8ed8                 mov ds, ax
6952:  c6065ffa50           mov byte ptr [0xfa5f], 0x50
6957:  eb68                 jmp L0x69c1
6959:  833e3ead03           cmp word ptr [0xad3e], 3
695E:  7533                 jne L0x6993
6960:  c7063ead0400         mov word ptr [0xad3e], 4
6966:  c70640ad0a00         mov word ptr [0xad40], 0xa
696C:  0e                   push cs
696D:  e8e4fc               call L0x6654
6970:  83e301               and bx, 1
6973:  83fb00               cmp bx, 0
6976:  7509                 jne L0x6981
6978:  bb4b00               mov bx, 0x4b
697B:  891e42ad             mov word ptr [0xad42], bx
697F:  eb07                 jmp L0x6988
6981:  bb4d00               mov bx, 0x4d
6984:  891e42ad             mov word ptr [0xad42], bx
6988:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
698B:  8ed8                 mov ds, ax
698D:  881e5ffa             mov byte ptr [0xfa5f], bl
6991:  eb2e                 jmp L0x69c1
6993:  833e3ead04           cmp word ptr [0xad3e], 4
6998:  7527                 jne L0x69c1
699A:  c70644ad0400         mov word ptr [0xad44], 4
69A0:  8b1e42ad             mov bx, word ptr [0xad42]
69A4:  ff0e40ad             dec word ptr [0xad40]
69A8:  833e40ad00           cmp word ptr [0xad40], 0
69AD:  7509                 jne L0x69b8
69AF:  c7063ead0000         mov word ptr [0xad3e], 0
69B5:  bb0000               mov bx, 0
69B8:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
69BB:  8ed8                 mov ds, ax
69BD:  881e5ffa             mov byte ptr [0xfa5f], bl
69C1:  90                   nop 
69C2:  90                   nop 
69C3:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
69C6:  8ed8                 mov ds, ax
69C8:  ff0645fa             inc word ptr [0xfa45]
69CC:  833e4bfa00           cmp word ptr [0xfa4b], 0
69D1:  7413                 je L0x69e6
69D3:  a145fa               mov ax, word ptr [0xfa45]
69D6:  83e003               and ax, 3
69D9:  83f800               cmp ax, 0
69DC:  7504                 jne L0x69e2
69DE:  0e                   push cs
69DF:  e885fd               call L0x6767
69E2:  ff0e4bfa             dec word ptr [0xfa4b]
69E6:  833e47fa00           cmp word ptr [0xfa47], 0
69EB:  7408                 je L0x69f5
69ED:  0e                   push cs
69EE:  e883fc               call L0x6674
69F1:  ff0e47fa             dec word ptr [0xfa47]
69F5:  833e49fa00           cmp word ptr [0xfa49], 0
69FA:  7408                 je L0x6a04
69FC:  0e                   push cs
69FD:  e816fd               call L0x6716
6A00:  ff0e49fa             dec word ptr [0xfa49]
6A04:  90                   nop 
6A05:  833e57fa00           cmp word ptr [0xfa57], 0
6A0A:  7422                 je L0x6a2e
6A0C:  833e57fa03           cmp word ptr [0xfa57], 3
6A11:  7507                 jne L0x6a1a
6A13:  0e                   push cs
6A14:  e899b1               call L0x1bb0
6A17:  e91805               jmp L0x6f32
6A1A:  833e57fa02           cmp word ptr [0xfa57], 2
6A1F:  0f850f05             jne L0x6f32
6A23:  0e                   push cs
6A24:  e8fcb4               call L0x1f23
6A27:  0e                   push cs
6A28:  e8c8b2               call L0x1cf3
6A2B:  e90405               jmp L0x6f32
6A2E:  833e21fa00           cmp word ptr [0xfa21], 0
6A33:  7404                 je L0x6a39
6A35:  0e                   push cs
6A36:  e8b9f5               call L0x5ff2
6A39:  90                   nop 
6A3A:  bb0300               mov bx, 3
6A3D:  833e4ffa06           cmp word ptr [0xfa4f], 6
6A42:  7213                 jb L0x6a57
6A44:  4b                   dec bx
6A45:  833e4ffa1a           cmp word ptr [0xfa4f], 0x1a
6A4A:  720b                 jb L0x6a57
6A4C:  4b                   dec bx
6A4D:  833e4ffa33           cmp word ptr [0xfa4f], 0x33
6A52:  7203                 jb L0x6a57
6A54:  bb0000               mov bx, 0
6A57:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
6A5A:  8ed8                 mov ds, ax
6A5C:  891e90f6             mov word ptr [0xf690], bx
6A60:  833e34f600           cmp word ptr [0xf634], 0
6A65:  740f                 je L0x6a76
6A67:  ff0e34f6             dec word ptr [0xf634]
6A6B:  833e34f600           cmp word ptr [0xf634], 0
6A70:  7504                 jne L0x6a76
6A72:  0e                   push cs
6A73:  e86cdd               call L0x47e2
6A76:  833e42f600           cmp word ptr [0xf642], 0
6A7B:  7404                 je L0x6a81
6A7D:  0e                   push cs
6A7E:  e8f0d4               call L0x3f71
6A81:  ff068cf6             inc word ptr [0xf68c]
6A85:  833e6af600           cmp word ptr [0xf66a], 0
6A8A:  0f85f700             jne L0x6b85
6A8E:  833e88f600           cmp word ptr [0xf688], 0
6A93:  7419                 je L0x6aae
6A95:  ff0e8ef6             dec word ptr [0xf68e]
6A99:  833e8ef600           cmp word ptr [0xf68e], 0
6A9E:  7407                 je L0x6aa7
6AA0:  0e                   push cs
6AA1:  e889e7               call L0x522d
6AA4:  e9de00               jmp L0x6b85
6AA7:  0e                   push cs
6AA8:  e8e9e0               call L0x4b94
6AAB:  e9d700               jmp L0x6b85
6AAE:  833e96f600           cmp word ptr [0xf696], 0
6AB3:  0f85aa00             jne L0x6b61
6AB7:  c70696f60100         mov word ptr [0xf696], 1
6ABD:  0e                   push cs
6ABE:  e893fb               call L0x6654
6AC1:  83e30e               and bx, 0xe
6AC4:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6AC7:  8ed8                 mov ds, ax
6AC9:  8b164ffa             mov dx, word ptr [0xfa4f]
6ACD:  8b0e14fa             mov cx, word ptr [0xfa14]
6AD1:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
6AD4:  8ed8                 mov ds, ax
6AD6:  83f900               cmp cx, 0
6AD9:  7405                 je L0x6ae0
6ADB:  83fa14               cmp dx, 0x14
6ADE:  722a                 jb L0x6b0a
6AE0:  8b87e0f6             mov ax, word ptr [bx - 0x920]
6AE4:  8b1648f7             mov dx, word ptr [0xf748]
6AE8:  3bc2                 cmp ax, dx
6AEA:  750f                 jne L0x6afb
6AEC:  83c302               add bx, 2
6AEF:  83fb10               cmp bx, 0x10
6AF2:  7203                 jb L0x6af7
6AF4:  bb0000               mov bx, 0
6AF7:  8b87e0f6             mov ax, word ptr [bx - 0x920]
6AFB:  a348f7               mov word ptr [0xf748], ax
6AFE:  a36cf6               mov word ptr [0xf66c], ax
6B01:  8b87f2f6             mov ax, word ptr [bx - 0x90e]
6B05:  a38ef6               mov word ptr [0xf68e], ax
6B08:  eb57                 jmp L0x6b61
6B0A:  83fa0a               cmp dx, 0xa
6B0D:  722a                 jb L0x6b39
6B0F:  8b87bcf6             mov ax, word ptr [bx - 0x944]
6B13:  8b1648f7             mov dx, word ptr [0xf748]
6B17:  3bc2                 cmp ax, dx
6B19:  750f                 jne L0x6b2a
6B1B:  83c302               add bx, 2
6B1E:  83fb10               cmp bx, 0x10
6B21:  7203                 jb L0x6b26
6B23:  bb0000               mov bx, 0
6B26:  8b87bcf6             mov ax, word ptr [bx - 0x944]
6B2A:  a348f7               mov word ptr [0xf748], ax
6B2D:  a36cf6               mov word ptr [0xf66c], ax
6B30:  8b87cef6             mov ax, word ptr [bx - 0x932]
6B34:  a38ef6               mov word ptr [0xf68e], ax
6B37:  eb28                 jmp L0x6b61
6B39:  8b8798f6             mov ax, word ptr [bx - 0x968]
6B3D:  8b1648f7             mov dx, word ptr [0xf748]
6B41:  3bc2                 cmp ax, dx
6B43:  750f                 jne L0x6b54
6B45:  83c302               add bx, 2
6B48:  83fb10               cmp bx, 0x10
6B4B:  7203                 jb L0x6b50
6B4D:  bb0000               mov bx, 0
6B50:  8b8798f6             mov ax, word ptr [bx - 0x968]
6B54:  a348f7               mov word ptr [0xf748], ax
6B57:  a36cf6               mov word ptr [0xf66c], ax
6B5A:  8b87aaf6             mov ax, word ptr [bx - 0x956]
6B5E:  a38ef6               mov word ptr [0xf68e], ax
6B61:  833e4cf600           cmp word ptr [0xf64c], 0
6B66:  740a                 je L0x6b72
6B68:  ff0e4cf6             dec word ptr [0xf64c]
6B6C:  0e                   push cs
6B6D:  e84bd5               call L0x40bb
6B70:  eb13                 jmp L0x6b85
6B72:  833e94f600           cmp word ptr [0xf694], 0
6B77:  7406                 je L0x6b7f
6B79:  ff0e94f6             dec word ptr [0xf694]
6B7D:  eb06                 jmp L0x6b85
6B7F:  0e                   push cs
6B80:  e844df               call L0x4ac7
6B83:  eb00                 jmp L0x6b85
6B85:  833e6af600           cmp word ptr [0xf66a], 0
6B8A:  7406                 je L0x6b92
6B8C:  0e                   push cs
6B8D:  e8daeb               call L0x576a
6B90:  eb04                 jmp L0x6b96
6B92:  0e                   push cs
6B93:  e8fbd6               call L0x4291
6B96:  90                   nop 
6B97:  833e83f500           cmp word ptr [0xf583], 0
6B9C:  7407                 je L0x6ba5
6B9E:  0e                   push cs
6B9F:  e89fb9               call L0x2541
6BA2:  e99900               jmp L0x6c3e
6BA5:  833e85f500           cmp word ptr [0xf585], 0
6BAA:  7413                 je L0x6bbf
6BAC:  ff0e85f5             dec word ptr [0xf585]
6BB0:  833e85f500           cmp word ptr [0xf585], 0
6BB5:  0f858500             jne L0x6c3e
6BB9:  0e                   push cs
6BBA:  e85db9               call L0x251a
6BBD:  eb7f                 jmp L0x6c3e
6BBF:  833e7df500           cmp word ptr [0xf57d], 0
6BC4:  7406                 je L0x6bcc
6BC6:  0e                   push cs
6BC7:  e834bc               call L0x27fe
6BCA:  eb72                 jmp L0x6c3e
6BCC:  833e7bf500           cmp word ptr [0xf57b], 0
6BD1:  7404                 je L0x6bd7
6BD3:  0e                   push cs
6BD4:  e8ddba               call L0x26b4
6BD7:  833e79f500           cmp word ptr [0xf579], 0
6BDC:  7411                 je L0x6bef
6BDE:  ff0e79f5             dec word ptr [0xf579]
6BE2:  833e79f500           cmp word ptr [0xf579], 0
6BE7:  7555                 jne L0x6c3e
6BE9:  0e                   push cs
6BEA:  e848ba               call L0x2635
6BED:  eb4f                 jmp L0x6c3e
6BEF:  833e31f500           cmp word ptr [0xf531], 0
6BF4:  7404                 je L0x6bfa
6BF6:  0e                   push cs
6BF7:  e866bd               call L0x2960
6BFA:  833e33f500           cmp word ptr [0xf533], 0
6BFF:  7411                 je L0x6c12
6C01:  ff0e33f5             dec word ptr [0xf533]
6C05:  833e33f500           cmp word ptr [0xf533], 0
6C0A:  7506                 jne L0x6c12
6C0C:  0e                   push cs
6C0D:  e8d9bc               call L0x28e9
6C10:  eb2c                 jmp L0x6c3e
6C12:  90                   nop 
6C13:  833eebf500           cmp word ptr [0xf5eb], 0
6C18:  740e                 je L0x6c28
6C1A:  0e                   push cs
6C1B:  e82dc2               call L0x2e4b
6C1E:  0e                   push cs
6C1F:  e8cfc2               call L0x2ef1
6C22:  0e                   push cs
6C23:  e892c3               call L0x2fb8
6C26:  eb4e                 jmp L0x6c76
6C28:  833eedf500           cmp word ptr [0xf5ed], 0
6C2D:  740f                 je L0x6c3e
6C2F:  ff0eedf5             dec word ptr [0xf5ed]
6C33:  833eedf500           cmp word ptr [0xf5ed], 0
6C38:  7504                 jne L0x6c3e
6C3A:  0e                   push cs
6C3B:  e838c1               call L0x2d76
6C3E:  90                   nop 
6C3F:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6C42:  8ed8                 mov ds, ax
6C44:  833e39fa00           cmp word ptr [0xfa39], 0
6C49:  7404                 je L0x6c4f
6C4B:  0e                   push cs
6C4C:  e834b7               call L0x2383
6C4F:  90                   nop 
6C50:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
6C53:  8ed8                 mov ds, ax
6C55:  833e9ff500           cmp word ptr [0xf59f], 0
6C5A:  7404                 je L0x6c60
6C5C:  0e                   push cs
6C5D:  e88eb5               call L0x21ee
6C60:  833e9df500           cmp word ptr [0xf59d], 0
6C65:  740f                 je L0x6c76
6C67:  ff0e9df5             dec word ptr [0xf59d]
6C6B:  833e9df500           cmp word ptr [0xf59d], 0
6C70:  7504                 jne L0x6c76
6C72:  0e                   push cs
6C73:  e8a1b4               call L0x2117
6C76:  90                   nop 
6C77:  833e64f600           cmp word ptr [0xf664], 0
6C7C:  7404                 je L0x6c82
6C7E:  0e                   push cs
6C7F:  e83ff7               call L0x63c1
6C82:  90                   nop 
6C83:  833e2cf600           cmp word ptr [0xf62c], 0
6C88:  7404                 je L0x6c8e
6C8A:  0e                   push cs
6C8B:  e8a8ec               call L0x5936
6C8E:  833e32f600           cmp word ptr [0xf632], 0
6C93:  7404                 je L0x6c99
6C95:  0e                   push cs
6C96:  e8b0ed               call L0x5a49
6C99:  833e30f600           cmp word ptr [0xf630], 0
6C9E:  7411                 je L0x6cb1
6CA0:  ff0e30f6             dec word ptr [0xf630]
6CA4:  833e30f600           cmp word ptr [0xf630], 0
6CA9:  7506                 jne L0x6cb1
6CAB:  c70632f60100         mov word ptr [0xf632], 1
6CB1:  833e3cf600           cmp word ptr [0xf63c], 0
6CB6:  7411                 je L0x6cc9
6CB8:  ff0e3cf6             dec word ptr [0xf63c]
6CBC:  833e3cf600           cmp word ptr [0xf63c], 0
6CC1:  7506                 jne L0x6cc9
6CC3:  c7063af64b00         mov word ptr [0xf63a], 0x4b
6CC9:  833e3af600           cmp word ptr [0xf63a], 0
6CCE:  7404                 je L0x6cd4
6CD0:  0e                   push cs
6CD1:  e8cdeb               call L0x58a1
6CD4:  833e76f600           cmp word ptr [0xf676], 0
6CD9:  7415                 je L0x6cf0
6CDB:  ff0e76f6             dec word ptr [0xf676]
6CDF:  833e76f600           cmp word ptr [0xf676], 0
6CE4:  7515                 jne L0x6cfb
6CE6:  c70682f60100         mov word ptr [0xf682], 1
6CEC:  0e                   push cs
6CED:  e833d7               call L0x4423
6CF0:  833e82f601           cmp word ptr [0xf682], 1
6CF5:  7504                 jne L0x6cfb
6CF7:  0e                   push cs
6CF8:  e8faea               call L0x57f5
6CFB:  90                   nop 
6CFC:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6CFF:  8ed8                 mov ds, ax
6D01:  a145fa               mov ax, word ptr [0xfa45]
6D04:  83e001               and ax, 1
6D07:  83f800               cmp ax, 0
6D0A:  755e                 jne L0x6d6a
6D0C:  803e55fa00           cmp byte ptr [0xfa55], 0
6D11:  7412                 je L0x6d25
6D13:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
6D16:  8ed8                 mov ds, ax
6D18:  833e1cae00           cmp word ptr [0xae1c], 0
6D1D:  7406                 je L0x6d25
6D1F:  0e                   push cs
6D20:  e8fde6               call L0x5420
6D23:  eb45                 jmp L0x6d6a
6D25:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6D28:  8ed8                 mov ds, ax
6D2A:  803e56fa00           cmp byte ptr [0xfa56], 0
6D2F:  7439                 je L0x6d6a
6D31:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
6D34:  8ed8                 mov ds, ax
6D36:  833e1cae00           cmp word ptr [0xae1c], 0
6D3B:  752d                 jne L0x6d6a
6D3D:  833e2cae00           cmp word ptr [0xae2c], 0
6D42:  7526                 jne L0x6d6a
6D44:  833e2eae00           cmp word ptr [0xae2e], 0
6D49:  751f                 jne L0x6d6a
6D4B:  ff0616ae             inc word ptr [0xae16]
6D4F:  833e16ae06           cmp word ptr [0xae16], 6
6D54:  7206                 jb L0x6d5c
6D56:  c70616ae0000         mov word ptr [0xae16], 0
6D5C:  0e                   push cs
6D5D:  e8dbfa               call L0x683b
6D60:  0e                   push cs
6D61:  e820cb               call L0x3884
6D64:  c7062eae0c00         mov word ptr [0xae2e], 0xc
6D6A:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
6D6D:  8ed8                 mov ds, ax
6D6F:  ff06b6ad             inc word ptr [0xadb6]
6D73:  a1b6ad               mov ax, word ptr [0xadb6]
6D76:  83e01f               and ax, 0x1f
6D79:  83f80c               cmp ax, 0xc
6D7C:  720f                 jb L0x6d8d
6D7E:  833e4ead00           cmp word ptr [0xad4e], 0
6D83:  7408                 je L0x6d8d
6D85:  ff0e4ead             dec word ptr [0xad4e]
6D89:  0e                   push cs
6D8A:  e81fcd               call L0x3aac
6D8D:  833ed8ad00           cmp word ptr [0xadd8], 0
6D92:  7415                 je L0x6da9
6D94:  ff0ed8ad             dec word ptr [0xadd8]
6D98:  833ed8ad00           cmp word ptr [0xadd8], 0
6D9D:  7515                 jne L0x6db4
6D9F:  c706daad0100         mov word ptr [0xadda], 1
6DA5:  0e                   push cs
6DA6:  e87ad6               call L0x4423
6DA9:  833edaad01           cmp word ptr [0xadda], 1
6DAE:  7504                 jne L0x6db4
6DB0:  0e                   push cs
6DB1:  e820ef               call L0x5cd4
6DB4:  90                   nop 
6DB5:  833ecead00           cmp word ptr [0xadce], 0
6DBA:  7417                 je L0x6dd3
6DBC:  ff0ecead             dec word ptr [0xadce]
6DC0:  833ecead00           cmp word ptr [0xadce], 0
6DC5:  750c                 jne L0x6dd3
6DC7:  c706d0ad5a00         mov word ptr [0xadd0], 0x5a
6DCD:  c7060aae1400         mov word ptr [0xae0a], 0x14
6DD3:  833ed0ad00           cmp word ptr [0xadd0], 0
6DD8:  7404                 je L0x6dde
6DDA:  0e                   push cs
6DDB:  e844f3               call L0x6122
6DDE:  833ebead00           cmp word ptr [0xadbe], 0
6DE3:  7404                 je L0x6de9
6DE5:  0e                   push cs
6DE6:  e875f4               call L0x625e
6DE9:  833eb4ad00           cmp word ptr [0xadb4], 0
6DEE:  7404                 je L0x6df4
6DF0:  0e                   push cs
6DF1:  e8d3f3               call L0x61c7
6DF4:  833eb2ad00           cmp word ptr [0xadb2], 0
6DF9:  7411                 je L0x6e0c
6DFB:  ff0eb2ad             dec word ptr [0xadb2]
6DFF:  833eb2ad00           cmp word ptr [0xadb2], 0
6E04:  7506                 jne L0x6e0c
6E06:  c706b4ad0100         mov word ptr [0xadb4], 1
6E0C:  833eaead00           cmp word ptr [0xadae], 0
6E11:  7404                 je L0x6e17
6E13:  0e                   push cs
6E14:  e8a6e1               call L0x4fbd
6E17:  90                   nop 
6E18:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
6E1B:  8ed8                 mov ds, ax
6E1D:  833eaaad00           cmp word ptr [0xadaa], 0
6E22:  740f                 je L0x6e33
6E24:  ff0eaaad             dec word ptr [0xadaa]
6E28:  833eaaad00           cmp word ptr [0xadaa], 0
6E2D:  7504                 jne L0x6e33
6E2F:  0e                   push cs
6E30:  e8f7d8               call L0x472a
6E33:  833eeaad00           cmp word ptr [0xadea], 0
6E38:  7423                 je L0x6e5d
6E3A:  ff0eeaad             dec word ptr [0xadea]
6E3E:  813eeaad5e01         cmp word ptr [0xadea], 0x15e
6E44:  7504                 jne L0x6e4a
6E46:  0e                   push cs
6E47:  e8c7d6               call L0x4511
6E4A:  833eeaad32           cmp word ptr [0xadea], 0x32
6E4F:  750c                 jne L0x6e5d
6E51:  c706b8ad8c00         mov word ptr [0xadb8], 0x8c
6E57:  c706baad0100         mov word ptr [0xadba], 1
6E5D:  833ebaad00           cmp word ptr [0xadba], 0
6E62:  741d                 je L0x6e81
6E64:  833ebaad02           cmp word ptr [0xadba], 2
6E69:  7406                 je L0x6e71
6E6B:  0e                   push cs
6E6C:  e8edc8               call L0x375c
6E6F:  eb10                 jmp L0x6e81
6E71:  0e                   push cs
6E72:  e81cc9               call L0x3791
6E75:  8b368cad             mov si, word ptr [0xad8c]
6E79:  8b3eb8ad             mov di, word ptr [0xadb8]
6E7D:  0e                   push cs
6E7E:  e889ca               call L0x390a
6E81:  833e2eae00           cmp word ptr [0xae2e], 0
6E86:  7404                 je L0x6e8c
6E88:  ff0e2eae             dec word ptr [0xae2e]
6E8C:  833ea8ad00           cmp word ptr [0xada8], 0
6E91:  7406                 je L0x6e99
6E93:  ff0ea8ad             dec word ptr [0xada8]
6E97:  eb34                 jmp L0x6ecd
6E99:  833e1cae01           cmp word ptr [0xae1c], 1
6E9E:  752d                 jne L0x6ecd
6EA0:  833e16ae00           cmp word ptr [0xae16], 0
6EA5:  7526                 jne L0x6ecd
6EA7:  833e1eae00           cmp word ptr [0xae1e], 0
6EAC:  751f                 jne L0x6ecd
6EAE:  a1b6ad               mov ax, word ptr [0xadb6]
6EB1:  83e007               and ax, 7
6EB4:  83f803               cmp ax, 3
6EB7:  7714                 ja L0x6ecd
6EB9:  8b36a4ad             mov si, word ptr [0xada4]
6EBD:  0e                   push cs
6EBE:  e8c4db               call L0x4a85
6EC1:  8b3efead             mov di, word ptr [0xadfe]
6EC5:  81ef8202             sub di, 0x282
6EC9:  0e                   push cs
6ECA:  e81bd0               call L0x3ee8
6ECD:  833e1aae00           cmp word ptr [0xae1a], 0
6ED2:  7404                 je L0x6ed8
6ED4:  0e                   push cs
6ED5:  e89df4               call L0x6375
6ED8:  833e18ae00           cmp word ptr [0xae18], 0
6EDD:  7406                 je L0x6ee5
6EDF:  0e                   push cs
6EE0:  e8f3ec               call L0x5bd6
6EE3:  eb04                 jmp L0x6ee9
6EE5:  0e                   push cs
6EE6:  e8ccd9               call L0x48b5
6EE9:  90                   nop 
6EEA:  0e                   push cs
6EEB:  e896c9               call L0x3884
6EEE:  8b36ecad             mov si, word ptr [0xadec]
6EF2:  bf26eb               mov di, 0xeb26
6EF5:  0e                   push cs
6EF6:  e843cc               call L0x3b3c
6EF9:  833eeead00           cmp word ptr [0xadee], 0
6EFE:  7516                 jne L0x6f16
6F00:  a1b6ad               mov ax, word ptr [0xadb6]
6F03:  83e00f               and ax, 0xf
6F06:  83f807               cmp ax, 7
6F09:  770b                 ja L0x6f16
6F0B:  bf26e6               mov di, 0xe626
6F0E:  8b368aad             mov si, word ptr [0xad8a]
6F12:  0e                   push cs
6F13:  e826cc               call L0x3b3c
6F16:  0e                   push cs
6F17:  e818cf               call L0x3e32
6F1A:  0e                   push cs
6F1B:  e8d8cd               call L0x3cf6
6F1E:  0e                   push cs
6F1F:  e860cd               call L0x3c82
6F22:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
6F25:  8ed8                 mov ds, ax
6F27:  833e2dfa00           cmp word ptr [0xfa2d], 0
6F2C:  7404                 je L0x6f32
6F2E:  0e                   push cs
6F2F:  e8ebef               call L0x5f1d
6F32:  90                   nop 
6F33:  0e                   push cs
6F34:  e8d5f6               call L0x660c
6F37:  0e                   push cs
6F38:  e80af5               call L0x6445
6F3B:  90                   nop 
6F3C:  1f                   pop ds
6F3D:  07                   pop es
6F3E:  5d                   pop bp
6F3F:  5e                   pop si
6F40:  5f                   pop di
6F41:  5a                   pop dx
6F42:  59                   pop cx
6F43:  5b                   pop bx
6F44:  58                   pop ax
6F45:  cb                   retf 
