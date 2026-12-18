# Build on a Raspberry Pi (AArch64): `make`
# Cross-build on x86 Linux:          `make CC=aarch64-linux-gnu-gcc`
CC     ?= gcc
CFLAGS  = -g -O0 -Wall

PROGS = flags sshift matrixAdd

all: $(PROGS) strldr_asm.o

flags:     flags.c flags_asm.s
	$(CC) $(CFLAGS) -o $@ $^
sshift:    sshift.c setshift_asm.s
	$(CC) $(CFLAGS) -o $@ $^
matrixAdd: matrixAdd.c matrixAdd_asm.s
	$(CC) $(CFLAGS) -o $@ $^

# strldr_asm is stepped through in GDB; it has no C driver
strldr_asm.o: strldr_asm.s
	$(CC) $(CFLAGS) -c -o $@ $<

clean:
	rm -f $(PROGS) *.o

.PHONY: all clean
