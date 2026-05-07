ASM=nasm
SRC=boot.asm
OUT=boot.bin

all:
	$(ASM) $(SRC) -o $(OUT)

run:
	qemu-system-i386 -drive format=raw,file=$(OUT)
