CC=exec /usr/bin/cc
CFLAGS	= -O -I. -D_MINIX -D_POSIX_SOURCE


CMD	= anm aoutdump asize astrip cc cv tos loadfont \
	  diskrtc diskset fdctrl fdfmt
CMDNEW	= binconv
CMDNOT	= megartc weidertc ttrtc

all:	  $(CMD) $(CMDNEW)
install:  $(CMD) $(CMDNEW)
	cp $(CMD) $(CMDNEW) /usr/bin
clean:
	@rm -f *.o *.bak core
clobber:
	@rm -f $(CMD) $(CMDNEW)

anm: anm.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =20000 $@
aoutdump: aoutdump.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =10240 $@
asize: asize.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =10240 $@
astrip: astrip.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =10240 $@
cc: cc.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =20000 $@
cv: cv.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =50000 $@
tos: tos.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =80000 $@
loadfont: loadfont.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =10240 $@
megartc: megartc.c
	$(CC) $(CFLAGS) $@.c -o $@
ttrtc: ttrtc.c
	$(CC) $(CFLAGS) $@.c -o $@
weidertc: weidertc.c
	$(CC) $(CFLAGS) $@.c -o $@
diskrtc: diskrtc.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =10240 $@
diskset: diskset.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =10240 $@
binconv: binconv.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =20000 $@
fdctrl: fdctrl.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =10240 $@
fdfmt: fdfmt.c
	$(CC) $(CFLAGS) $@.c -o $@
	chmem =10240 $@
