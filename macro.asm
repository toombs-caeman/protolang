%macro NEXT 0           ; load the next word
    lodsd               ; eax = [esi]; esi+= 4
    jmp [eax]
%endmacro

%macro pushrsp 1        ; push return stack pointer
    lea ebp,[ebp-4]
    movd [ebp],%1
%endmacro
%macro poprsp 1         ; pop return stack pointer
    movd %1,[ebp]
    lea ebp,[ebp+4]
%endmacro

%define link 0 ; the head of WORD linked list

%macro DEFHEAD 3 ; 1=name 2=label 3=flags
       %strlen namelen %1 ; NASM calculates this for us!
       %if namelen > 31
            %error name %1 is too long
       %endif
       section .data
       align 4            ; Everything is aligned on 4 byte boundaries.
       global name_%2     ; name_<label> for use in assembly
       name_%2:
           dd link                ; link the previous word's addr
           %define link name_%2   ; store *my* link addr for next time
           db %3 + namelen        ; flags + namelen (packed into byte)
           db %1                  ; name string ("FOO")
           align 4
    global %2
    %2:
%endmacro

%macro DEFWORD 3 ; 1=name 2=label 3=flags
    DEFHEAD %1 %2 %3
    dd DOCOL            ; codeword
%endmacro

%macro DEFCODE 3 ; 1=name 2=label 3=flags
    DEFHEAD %1 %2 %3
    dd code_%2 ; codeword
    align 4
    section .text
    global code_%2
    code_%2:
%endmacro
%macro DEFCONST 4 ; 1=name 2=label 3=flags 4=value
   DEFCODE %1,%2,%3
   push %4
   NEXT
%endmacro
%macro DEFVAR 3+ ; 1=name 2=label 4=value
   DEFCODE %1,%2,0
   push dword var_%2
   NEXT
   section .data
       align 4
   var_%2:   ; Give it an asm label. Example: var_SZ for 'S0'
       dd %3 ; note dd to reserve a "double" (4b)
%endmacro
