CFLAGS=-O2 -Wall -Wextra -pthread
all: halfblock halfblock_slowdiv
halfblock: halfblock.c
	$(CC) $(CFLAGS) -o $@ $<
halfblock_slowdiv: halfblock.c
	$(CC) $(CFLAGS) -DSLOWDIV -o $@ $<
