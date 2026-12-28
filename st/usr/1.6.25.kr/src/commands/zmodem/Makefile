# Makefile for zmodem

CFLAGS = -m -DV7 -D_MINIX -D_POSIX_SOURCE -DLCASE=0 -O
O=o

CMD    = rz sz

all:	 $(CMD)
install: $(CMD)
	cp $(CMD) /usr/bin
clean:	
	@rm -f *.o *.s *.bak core
clobber:
	@rm -f $(CMD)

rz: rz.c rbsb.c zm.c zmodem.h
	@rm -rf rz
	@cc $(CFLAGS) -o rz rz.c
	@chmem =10240 rz

sz: sz.c rbsb.c zm.c zmodem.h
	@rm -rf sz
	@cc $(CFLAGS) -o sz sz.c
	@chmem =10240 sz

