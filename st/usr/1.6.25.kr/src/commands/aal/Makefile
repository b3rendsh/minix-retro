# Makefile for aal

CC=exec cc
CFLAGS=-O -I. -DAAL -DSTB -DNDEBUG -DDISTRIBUTION -D_POSIX_SOURCE -D_MINIX
LDFLAGS=

.SUFFIXES: .c .o
O=o
.c.$O:
	$(CC) -c $(CFLAGS) $<

OFILES=	archiver.$O \
	print.$O \
	rd.$O \
	rd_arhdr.$O \
	rd_unsig2.$O \
	sprint.$O \
	wr_arhdr.$O \
	wr_bytes.$O \
	wr_int2.$O \
	wr_long.$O \
	wr_ranlib.$O \
	format.$O \
	rd_bytes.$O \
	system.$O \
	write.$O \
	long2str.$O

all:	 aal
install: aal
	cp aal /usr/bin
clean:
	@rm -f *.o *.s *.bak core
clobber:
	@rm -f aal

aal:	 $(OFILES)
	$(CC) $(LDFLAGS) -o aal $(OFILES)
	chmem =50000 aal

archiver.$O:
print.$O:
rd.$O:
rd_arhdr.$O:
rd_unsig2.$O:
sprint.$O:
wr_arhdr.$O:
wr_bytes.$O:
wr_int2.$O:
wr_long.$O:
wr_ranlib.$O:
format.$O:
rd_bytes.$O:
system.$O:
write.$O:
long2str.$O:
