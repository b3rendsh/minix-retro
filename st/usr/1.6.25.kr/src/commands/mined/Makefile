# Makefile for mined

CFLAGS	= -O -D_POSIX_SOURCE
O=o

OBJ = mined1.$O mined2.$O

all:	 mined
install: mined
	cp mined /usr/bin
clean:
	@rm -f *.o *.s *.bak core
clobber:
	@rm -f mined

mined:	$(OBJ)
	@rm -rf mined
	@echo Start linking mined
	@$(CC) -o $@ $(OBJ) >/dev/null
	@chmem =65000 mined

$(OBJ):	mined.h

