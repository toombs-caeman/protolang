# notes on x86 ISA and nasm
[nasm doc](https://www.nasm.us/doc/nasm00.html)
## registers
| 64  | 32  | 16   | 8H  | 8L  |
|-----|-----|------|-----|-----|
| rax | eax | ax   | ah  | al  | Accumulator
| rbx | ebx | bx   | bh  | bl  | Base
| rcx | ecx | cx   | ch  | cl  | Counter
| rdx | edx | dx   | dh  | dl  | Data (commonly extends the A register)
| rsi | esi | si   | n/a | sil | Source index for string operations
| rdi | edi | di   | n/a | dil | Destination index for string operations
| rsp | esp | sp   | n/a | spl | Stack Pointer
| rbp | ebp | bp   | n/a | bpl | Base Pointer (meant for stack frames)
| r8  | r8d | r8w  | n/a | r8b | General purpose
| r9  | r9d | r9w  | n/a | r9b | General purpose
| r10 | r10d| r10w | n/a | r10b| General purpose
| r11 | r11d| r11w | n/a | r11b| General purpose
| r12 | r12d| r12w | n/a | r12b| General purpose
| r13 | r13d| r13w | n/a | r13b| General purpose
| r14 | r14d| r14w | n/a | r14b| General purpose
| r15 | r15d| r15w | n/a | r15b| General purpose
| rip | eip  | ip  | n/a | n/a | Instruction Pointer

Each row refers to the same physical register, with smaller variants referring to the lowest bits.
except 8H, which is the second lowest byte.

forth uses (r)bp in a non-standard way, as a pointer to the next word in the return stack

[register reference](https://wiki.osdev.org/CPU_Registers_x86-64)

## data and bss segments
start initialized data w/ `segment .data`
    use `d(size)`
start uninitialized data w/ `segment .bss` [block starting symbol](https://en.wikipedia.org/wiki/.bss)
    use `res(size)`. the reason for the distinction is that only bss size is actually stored in object file.

| 64 | 32 | 16 | 8 | # bits |
|----|----|----|---|--------|
| Q  | D  | W  | B | size   |

[x86 assembly guide](https://www.cs.virginia.edu/~evans/cs216/guides/x86.html)
# program memory layout
| stack -> | ... | <- heap | bss | data | text |

# syscalls
[nasm syscalls](https://nageshnnazare.github.io/nasm-know-hows/syscall-reference.html)

