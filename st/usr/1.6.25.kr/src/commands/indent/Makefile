# Makefile for indent

CFLAGS= -c -O -D_MINIX -D_POSIX_SOURCE
O=o

OBJ = args.$O comment.$O lexi.$O indent.$O parse.$O io.$O

all:	 indent
install: indent
	cp indent /usr/bin
clean:
	@rm -f *.o *.s *.bak core
clobber:
	@rm -f indent

indent: ${OBJ}
	@rm -rf indent
	@echo Start linking indent
	@$(CC) -o indent ${OBJ} >/dev/null
	@chmem =60000 indent

$(OBJ): globs.h codes.h
