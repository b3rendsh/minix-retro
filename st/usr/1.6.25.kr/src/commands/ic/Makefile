# Makefile for ic

CFLAGS	= -O -D_POSIX_SOURCE -D_MINIX
O=o

OBJ   = ic.$O ic_input.$O ic_output.$O 

all:	 ic
install: ic
	cp ic /usr/bin
clean:
	@rm -f *.o *.s *.bak core
clobber:
	@rm -f ic

	
ic:	$(OBJ)
	@rm -rf ic
	@echo Start linking ic
	@cc  $(OBJ) -o ic >/dev/null
	@chmem =10240 ic

$(ICOBJ): ic.h
