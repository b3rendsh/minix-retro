.s.o:
	$(CC) $(CFLAGS) -c $<

CC=exec cc
CFLAGS= -c -O -D_MINIX -D_POSIX_SOURCE


all:	
	@$(CC) $(CFLAGS) *.c frexp68.s modf68.s


clean:	
	@rm -rf *.o *.bak

