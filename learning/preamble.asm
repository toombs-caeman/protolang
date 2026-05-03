bits 64
%macro brk 1
    mov rdi, %1 ; *address
    mov rax, 12 ; sys_brk
    syscall
%endmacro
%macro getcwd 2
    mov rdi, %1 ; char *buffer
    mov rsi, %2 ; length
    mov rax, 79 ; sys_getcwd
    syscall
%endmacro
%macro fwrite 3
    mov rdi, %1 ; file descriptor
    mov rsi, %2 ; char *str
    mov rdx, %3 ; length
    mov rax, 1 ; sys_write
    syscall
%endmacro
%define puts fwrite 1, ; stdout
%define eputs fwrite 2, ; stderr

%macro exit 0-1 0
    mov rax, 60 ; sys_exit
    mov rdi, %1 ; exit code
    syscall
%endmacro
