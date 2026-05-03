
pl0: pl0.asm
	nasm pl.asm -o pl0
	chmod +x pl0

pl.asm: pl0 jonesforth.S bootstrap.S
	echo nasm | cat jonesforth.S bootstrap.S - | ./pl0 > pl.asm

pl: pl.asm
	nasm pl.asm -o pl
	chmod +x pl

run: pl
	# https://github.com/hanslub42/rlwrap
	rlwrap pl

.PHONY: test
test0: pl pl0.asm
	# manual=cat jonesforth.S bootstrap.S - | ./pl0
	# compiled=./pl
	# assert manual == compiled
	# generate pre-processed nasm
	# diff standard.asm generated.asm
	echo TODO

clean:
	rm pl pl0 pl.asm
