# Makefile for sh

CFLAGS	= -O -D_MINIX -D_POSIX_SOURCE -w
O=o

OBJ	= sh1.$O sh2.$O sh3.$O sh4.$O sh5.$O sh6.$O

all:	 sh
install: sh
	cp sh /usr/bin
clean:
	@rm -f *.o *.s *.bak core
clobber:
	@rm -f sh

sh:	$(OBJ)
	@rm -rf sh
	@echo Start linking sh
	@cc -o $@ $(OBJ) >/dev/null
	@chmem =21000 sh

$(OBJ):	sh.h

