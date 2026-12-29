FUNC 4832  size=19
4832:  50                   push ax
4833:  1e                   push ds
4834:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
4837:  8ed8                 mov ds, ax
4839:  1e                   push ds
483A:  68b130               push 0x30b1
483D:  9aa00df406           lcall L0x6f4, 0xda0  ; RELOC (seg += load_seg)
4842:  1f                   pop ds
4843:  58                   pop ax
4844:  cb                   retf 
