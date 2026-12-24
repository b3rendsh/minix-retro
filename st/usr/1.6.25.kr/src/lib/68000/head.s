#
! public labels
	.define	begtext
	.define	begdata
	.define	begbss
	.define	_exit
	.define	_data_org
#ifdef __ACK__
	.define	EXIT
	.define	.trpim
	.define	.trppc
#endif	/* __ACK__ */
! external references
	.extern	_main
	.extern	_stackpt
#ifdef __ACK__
	.sect	.text
	.sect	.rom
	.sect	.data
	.sect	.bss
#endif	/* __ACK__ */

	.sect	.text
begtext:
	move.l	_stackpt,sp
	jsr	_main
#ifdef __ACK__
EXIT:
#endif	/* __ACK__ */
_exit:
	bra	_exit		! this will never be executed

	.sect	.data
begdata:
	! fs needs to know where build stuffed table
_data_org:
	! 0xDADA is magic number for build
	.data2	0xDADA,0,0,0,0,0,0,0
#ifdef __ACK__
.trpim:	.data2	0
.trppc:	.data4	0
#endif	/* __ACK__ */

	.sect	.bss
begbss:
