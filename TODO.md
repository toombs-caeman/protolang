# phase 1 compiler
* switch nasm between 32bit and 64bit mode
    * pointers need to match the architecture, either dword or qword
    * `__?bits?__`
* port jonesforth to nasm
    * [jonesforth](https://github.com/nornagon/jonesforth/blob/master/jonesforth.S)
    * ratfactor has done this (nasmjf)
    * [nasm](https://www.nasm.us/)
    * [ansi c port](https://gist.github.com/lbruder/10007431)
* `: nasm ... ;` to dump the current program to stdout as assembly
    * [gforth disassembler](https://gforth.org/manual/Common-Disassembler.html)
    * [figforth talks](https://forums.atariage.com/blogs/entry/8953-making-tools-in-fig-forth-an-antic-disassembler/)
    * `incbin` instruction to include a binary file directly.
    * if we can just initialize the word dictionary by outputing user defined words in a binary format
    * install `pl` and `/lib/pl.o` to standard location. `nasm` should create `prog.asm` in current directory which then call `nasm -f elf32/64 prog.asm; ld /lib/pl.o prog.o -o prog` require `nasm` and `ld`
* nasm syscalls
    * [nasm syscalls](https://nageshnnazare.github.io/nasm-know-hows/syscall-reference.html)
    * [man syscall](https://www.man7.org/linux/man-pages/man2/syscalls.2.html)
* [nasm argv](https://stackoverflow.com/questions/39377570/printing-argv-with-nasm)

* output should be functionally equivalent to `nasm -e pl.asm`
* prove that `cat jonesforth.S - | ./pl0` == `./pl`

# 2 concurrency, types, stdlib
* async event loop, interrupt handling
    * coro vs task
    * avoid function coloring
* read/write file, stderr
    * this is the motivation for async
* [malloc/free](https://danluu.com/malloc-tutorial/)
    * syscall:: sbrk
* types
    * tagged union / pointer
    * sized homogenous array
    * hashmap
    * set
    * ring buffer
    * result(ok/err)
    * string? (interned)
    * WORD dict, so we can construct and swap to a new active dictionary
# phase 3 parallelism
* call process
* create thread
* threadsafe primitives
    * mutex
    * mutex chains (to avoid deadlocks)
    * semaphore
    * chan typed message fifo
    * fork
# phase 4 language utils
* pika
* egraph - for optimization (egraphs good)
* regex
* define ast datatype
    * treewalk `: eval (ast --)`
* add a pika parser `: pika (grammar str -- result<ast>)`
    * define as alternate word dictionaries?
    * at this point we probably want to abandon forth syntax
    * lets call the new language 'red velvet' or 'rv'
* format for name resolution
    * `: resolve (ast -- egg)`
* add egraphs (might need to dip into c for this)
    * see egglog https://egraphs-good.github.io/
    * `: saturate (egg -- egg)`
    * `: typecheck (egg rules -- egg)`
* type checking algo?
# extras
* unicode support?
* arena allocators
    * [wiki?](https://en.wikipedia.org/wiki/Region-based_memory_management)
    * clean up all allocated objects at once
    * need a way to move objects out to the general heap
* TUI layout?
    * a layout engine seems to be one of those things that is replicated in a bunch of contexts
    * very basics of querying the terminal, drawing screens and moving the mouse
