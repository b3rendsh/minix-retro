l=`pwd`
atari=__sigreturn.o brksz.o catch.o receive.o send.o sendrec.o setjmp.o sndrec.o em_end.o
old=exec.o
AR=/usr/bin/ar
MAKE=make -i -f Makefile

all:	
	cp /usr/lib/libc.a.15 libc.a
	${AR} d libc.a ${old}
	cd $l/68000;	     ${MAKE};	${AR} r ../libc.a ${atari}	;\
	cp ncrtso.o ../crtso.o ; cp end.o ../end.o ; cp head.o ../head.o
	cd $l/ansi;	     ${MAKE} signal.o;	${AR} r ../libc.a signal.o
	cd $l/curses;	     ${MAKE};	${AR} r ../libcurses.a *.o
	cd $l/other;	     ${MAKE} all_kr;	${AR} r ../libc.a *.o
	cd $l/posix;	     ${MAKE};	${AR} r ../libc.a *.o
	cd $l/syscall.ansi;  ${MAKE};	${AR} r ../libc.a *.o
	cd $l/stdio.kr;       ${MAKE};	${AR} r ../libc.a *.o
	cd $l/string68k;     ${MAKE};	${AR} r ../libc.a *.o
	cd $l/termios;       ${MAKE};	${AR} r ../libc.a *.o


clean:
	@rm -rf *.a *.o
	cd $l/68000;	     ${MAKE} clean
	cd $l/ansi;	     ${MAKE} clean
	cd $l/curses;	     ${MAKE} clean
	cd $l/em_68000;	     ${MAKE} clean
	cd $l/end;	     ${MAKE} clean
	cd $l/float;	     ${MAKE} clean
	cd $l/math;	     ${MAKE} clean
	cd $l/other;	     ${MAKE} clean
	cd $l/posix;	     ${MAKE} clean
	cd $l/syscall.ansi;  ${MAKE} clean
	cd $l/rts;	     ${MAKE} clean
	cd $l/stdio;	     ${MAKE} clean
	cd $l/stdio.kr;	     ${MAKE} clean
	cd $l/string68k;     ${MAKE} clean
	cd $l/termios;       ${MAKE} clean
