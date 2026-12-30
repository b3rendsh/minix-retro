# Makefile for de

CC	= cc
CFLAGS	= -m -O -D_MINIX -D_POSIX_SOURCE -D_POSIX_1_SOURCE=2
O=o

OBJS	= de.$O de_stdin.$O de_stdout.$O de_diskio.$O de_recover.$O

all:	 de
install: de
	cp de /usr/bin
clean:
	@rm -f *.o *.s *.bak core
clobber:
	@rm -f de

de:	$(OBJS)
	@rm -rf de
	@echo Start linking de
	@$(CC) $(OBJS) -o de >/dev/null
	@chmem =30000 de

$(OBJS): de.h
