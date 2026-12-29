FUNC 6787  size=180
6787:  50                   push ax
6788:  1e                   push ds
6789:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
678C:  8ed8                 mov ds, ax
678E:  c70646ad0000         mov word ptr [0xad46], 0
6794:  833e16ae00           cmp word ptr [0xae16], 0
6799:  7518                 jne L0x67b3
679B:  833e20ae00           cmp word ptr [0xae20], 0
67A0:  0f859400             jne L0x6838
67A4:  ff0616ae             inc word ptr [0xae16]
67A8:  ff0646ad             inc word ptr [0xad46]
67AC:  833e46ad05           cmp word ptr [0xad46], 5
67B1:  7479                 je L0x682c
67B3:  833e16ae01           cmp word ptr [0xae16], 1
67B8:  7516                 jne L0x67d0
67BA:  833e22ae00           cmp word ptr [0xae22], 0
67BF:  7577                 jne L0x6838
67C1:  ff0616ae             inc word ptr [0xae16]
67C5:  ff0646ad             inc word ptr [0xad46]
67C9:  833e46ad05           cmp word ptr [0xad46], 5
67CE:  745c                 je L0x682c
67D0:  833e16ae02           cmp word ptr [0xae16], 2
67D5:  7516                 jne L0x67ed
67D7:  833e24ae00           cmp word ptr [0xae24], 0
67DC:  755a                 jne L0x6838
67DE:  ff0616ae             inc word ptr [0xae16]
67E2:  ff0646ad             inc word ptr [0xad46]
67E6:  833e46ad05           cmp word ptr [0xad46], 5
67EB:  743f                 je L0x682c
67ED:  833e16ae03           cmp word ptr [0xae16], 3
67F2:  7516                 jne L0x680a
67F4:  833e26ae00           cmp word ptr [0xae26], 0
67F9:  753d                 jne L0x6838
67FB:  ff0616ae             inc word ptr [0xae16]
67FF:  ff0646ad             inc word ptr [0xad46]
6803:  833e46ad05           cmp word ptr [0xad46], 5
6808:  7422                 je L0x682c
680A:  833e16ae04           cmp word ptr [0xae16], 4
680F:  751b                 jne L0x682c
6811:  833e28ae00           cmp word ptr [0xae28], 0
6816:  7520                 jne L0x6838
6818:  c70616ae0000         mov word ptr [0xae16], 0
681E:  ff0646ad             inc word ptr [0xad46]
6822:  833e46ad05           cmp word ptr [0xad46], 5
6827:  7403                 je L0x682c
6829:  e968ff               jmp L0x6794
682C:  c70616ae0500         mov word ptr [0xae16], 5
6832:  c70644ad4b00         mov word ptr [0xad44], 0x4b
6838:  1f                   pop ds
6839:  58                   pop ax
683A:  cb                   retf 
