# Makefile for nroff

CFLAGS=-D_MINIX -D_POSIX_SOURCE -O
O=o
OBJS = main.$O command.$O text.$O io.$O macros.$O strings.$O escape.$O low.$O

all:	 nroff
install: nroff
	cp nroff /usr/bin
clean:	
	@rm -f *.o *.s *.bak core
clobber:
	@rm -f nroff

nroff:	$(OBJS) nroff.h
	@rm -rf mroff
	@echo Start linking nroff
	@cc -o nroff $(OBJS) >/dev/null
	@chmem =65000 nroff
