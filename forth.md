forth is a stack-based language in which users can define WORDs which are sequences of existing words.

forth contains a few clever ideas which play off each other
1. register use
    * esp - THE STACK (aka "parameter stack") pointer
        * This is standard, and accessed most often through the standard `push` and `pop` instructions
    * esi - Next Forth word address pointer
        * non-standard
    * ebp - Return stack pointer ("RSP")
        * this is non-standard, and usually manipulated through the `PUSHRSP` and `POPRSP` macros
2. indirect threaded code
    * direct theaded code would be to jumping to a bit of assembly, which does work and then returns
    * indirect threaded code sets some registers then jumps indirectly to an assembly 'interpreter'
    * the interpreter is either:
        * A bit of assembly that directly does some work. This is the case for builtin words.
        * a bit of assembly that interprets a sequence of WORDs (typically called DOCOL)
3. WORD struct
    * a word consists of a header and a body
        * the header forms a linked list of word headers, and contains the word name and flags (immediate,hidden,name_length).
        * the body starts with a pointer to the interpreter (either DOCOL or a pointer to the next dword) then proceeds with data intended to be processed by that interpreter.
4. compiler word(`:`)
    * compiled words capture references (pointers) to the sub words that they use, this enacts closures
    * immediate words are those which are executed during compilation (when the compile flag is set). They alter the compilation process. This is how
    * words are normally 'hidden' as they are compiled, so that th.
    * 
# word definitions
a WORD is a struct shaped like the following.
| size  | D                  | B                     | namelen * B   | D         | **
| usage | link to prev. word | flags + name length   | name          | codeword  | definition
|section| header                                                     | body

The header is only really used when compiling words, to look up words by name.

the codeword is either:
1. a pointer to definition, in which case the definition is assembly that ends in NEXT macro.
2. a pointer to DOCOL, in which case the definition is a list of pointers to other word bodies (aka their codeword), the last of which is EXIT.

# indirect threaded code
Rather than direct threading (jmp to assembly), forth threads indirectly, by jmping to an interpreter instead.
The interpreter is a pointer to either DOCOL, which knows how to interpret a word defined in forth, or a pointer to a subsequent assembly implementation of a builtin word.

# interpreter
## DOCOL
## NEXT
