CC=exec cc
CFLAGS=-O -D_MINIX -D_POSIX_SOURCE

.SUFFIXES: .c .s .o

.c.o:
	$(CC) $(CFLAGS) -c $< ;
.s.o:
	$(CC) $(CFLAGS) -c $< ;

# the fake target is for the headers
fake:	stb.o ara.o cii.o cmi.o cmp.o cmu.o csa.o csa4.o csb.o \
	csb4.o cuu.o exg.o inn.o los.o rck.o ret.o set.o sts.o nop.o mon.o \
	dvi.o dvu.o mli.o mlu.o shp.o sig.o cms.o gto.o fp68881.o fat.o \
	trp.o dia.o lxl.o lxa.o

stb.o:
ara.o:
cii.o:
cmi.o:
cmp.o:
cmu.o:
csa.o:
csa4.o:
csb.o:
csb4.o:
cuu.o:
exg.o:
inn.o:
los.o:
rck.o:
ret.o:
set.o:
sts.o:
nop.o:
mon.o:
dvi.o:
dvu.o:
mli.o:
mlu.o:
shp.o:
sig.o:
cms.o:
gto.o:
fp68881.o:
fat.o:
trp.o:
dia.o:
lxl.o:
lxa.o:
lpb.o:

clean:	
	@rm -rf *.o *.bak
