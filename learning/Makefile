all: pwd

%.o: %.asm
	nasm -f elf64 $<
%: %.o
	ld -o $@ $<

clean:
	rm *.o pwd
