%include 'preamble.asm'
%define max_len 127
section .bss
    cwd: resb max_len ; reserve char[127]
section .text
    global _start   ; export label for ld
    _start:
    ; brk 0           ; mov rax, start of data section
    ; mov r9,rax      ; save this
    ; brk max_len     ; reserve buffer for cwd
    getcwd cwd, max_len
    puts cwd, max_len
    exit
