SCR	= fixbin spell svclog true whereis

all:	 $(SCR)
install: $(SCR)
	cp $(SCR) /usr/bin
clean:
	@rm -f *.bak core
clobber:
	@rm -f $(SCR)
	
fixbin: fixbin.sh
	cp $@.sh $@; chmod +wx $@
spell: spell.sh
	cp $@.sh $@; chmod +wx $@
svclog: svclog.sh
	cp $@.sh $@; chmod +wx $@
true: true.sh
	cp $@.sh $@; chmod +wx $@
whereis: whereis.sh
	cp $@.sh $@; chmod +wx $@
