%ifidn __OUTPUT_FORMAT__, elf32
    bits 32
    %assign resp resd   ; pointer size is D
    %assign dp dd
    %assign NEWLINE 10
%ifidn __OUTPUT_FORMAT__, elf64
    bits 64
    %assign resp resq ; pointer size is Q
    %assign dp dq
    %assign NEWLINE 10
%ifidn __OUTPUT_FORMAT__, win32
    %fatal "not ready for the specified output format"
    %assign resp resd   ; pointer size is D
    %assign dp dd
    %assign NEWLINE 13, 10
%else
    %fatal "not ready for the specified output format"
%endif

%include macro.asm
%assign VERSION 0
section .text
DOCOL:                  ; the WORD interpreter
    PUSHRSP esi
    add eax,4
    movd esi,eax
    NEXT

global _start
_start:                 ; initialization
        cld
        mov var_S0, esp           ; Save the initial data stack pointer in FORTH variable S0.
        mov ebp, return_stack_top ; Initialise the return stack.
        call set_up_data_segment
        mov esi,cold_start        ; Initialise interpreter.
        NEXT                      ; Run interpreter!

section .bss
; TODO
section .data
cold_start: dd QUIT

DEFWORD "QUIT",QUIT,0
    dd R0           ; push R0 (addr of top of return stack)
    dd RSPSTORE     ; store R0 in return stack pointer (ebp)
    dd INTERPRET    ; interpret the next word
    dd BRANCH,-8    ; and loop (indefinitely)

DEFCODE "EXIT",EXIT,0
    POPRSP esi      ; pop return stack into esi
    NEXT
