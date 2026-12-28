# Makefile for bawk - pattern matching language

OPSYS   = MINIX
CFLAGS  = -O -D$(OPSYS) 
O=o

OBJ     = bawk.$O bawkact.$O bawksym.$O bawkpat.$O bawkdo.$O

all:     bawk
install: bawk
	cp bawk /usr/bin
clean:
	@rm -f *.o *.s *.bak core
clobber:
	@rm -f bawk

bawk:	 $(OBJ)
	 @rm -rf bawk
	 @echo Start linking bawk
	 @cc -o bawk $(OBJ) >/dev/null
	 @chmem =20000 bawk

bawk.$O:     bawk.h bawk.c
bawkact.$O:  bawk.h bawkact.c
bawkpat.$O:  bawk.h bawkpat.c
bawksym.$O:  bawk.h bawksym.c
bawkdo.$O:   bawk.h bawkdo.c

