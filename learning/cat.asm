%include 'preamble.asm'
%define max_len 127
section .bss
    cwd: resb max_len ; reserve char[127]
section .text
    global _start   ; export label for ld
    _start:
