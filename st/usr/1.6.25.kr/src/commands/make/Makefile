# Makefile for make

CFLAGS = -O -Dunix -DMINIXPC -Dprintf=printk -Dfprintf=fprintk
O=o

OBJ =	check.$O input.$O macro.$O main.$O make.$O reader.$O rules.$O

all:	 make
install: make
	cp make /usr/bin
clean:
	@rm -f *.o *.s *.bak core
clobber:
	@rm -f make

make :	$(OBJ)
	@rm -rf make
	@echo Start linking make
	@$(CC) -o make $(OBJ) >/dev/null
	@chmem =35000 make
 
$(OBJ): h.h
