CC	= exec /usr/bin/cc
CFLAGS	= -O -I. -D_MINIX -D_POSIX_SOURCE
CMD	= tos

all:	$(CMD)

clean:
	rm -f *.o $(CMD) $(CMDNEW)

tos: 	tos.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =80000 $@
