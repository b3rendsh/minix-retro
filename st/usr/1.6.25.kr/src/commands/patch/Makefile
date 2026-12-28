# Makefile for patch

CFLAGS= -O -DVOIDSIG -D_MINIX -D_POSIX_SOURCE -DSMALL -m
O=o

OBJ = patch.$O pch.$O inp.$O util.$O version.$O

all:	 patch
install: patch
	cp patch /usr/bin
clean:	
	@rm -f *.o *.s *.bak core
clobber:
	@rm -f patch

patch: $(OBJ)
	@rm -rf patch
	@echo Start linking patch
	@cc -s -o patch $(OBJ) >/dev/null
	@chmem =65000 patch

patch.$O:	config.h common.h patch.c inp.h pch.h util.h version.h
pch.$O:		config.h common.h pch.c pch.h util.h
inp.$O:		config.h common.h inp.c inp.h util.h
util.$O:	config.h common.h util.c util.h
version.$O:	config.h common.h version.c version.h patchlevel.h util.h
