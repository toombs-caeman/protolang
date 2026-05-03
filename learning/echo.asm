%include 'preamble.asm'
%define max_len 127
section .bss
    cwd: resb max_len ; reserve char[127]
section .text
    global _start   ; export label for ld
_start:
    pop r9 ; r9 = argc
loop:
    pop rsi
    puts rsi,60
    sub r9,1 ; argc--
    jne loop
    exit

