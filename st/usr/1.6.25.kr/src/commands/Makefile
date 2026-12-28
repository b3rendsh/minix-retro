SUB	= simple aal atari bawk elvis ic indent kermit \
	  m4 make mined nroff patch scripts sh zmodem
SUBNOT	= advent bc de mdb

all:
	@for i in $(SUB) ; do cd $$i; pwd; make $@; cd ..; done
	@echo All commands done.

clean:
	@for i in $(SUB); do cd $$i; pwd; make $@; cd ..; done
	@echo All commands subdirectories cleaned.

clobber:
	@for i in $(SUB); do cd $$i; pwd; make $@; cd ..; done
	@echo All commands subdirectories clobbered.

install:
	@for i in $(SUB); do cd $$i; pwd; make $@; cd ..; done
	@fixbin
	@echo All commands installed.
