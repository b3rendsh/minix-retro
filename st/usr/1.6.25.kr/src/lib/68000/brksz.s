#
	.define	__brksize
	.extern	__brksize
#ifdef __ACK__
	.extern	_end
#endif
#ifdef __GNUC__
	.extern	__end
#endif
#ifdef __ACK__
	.sect	.text
	.sect	.rom
	.sect	.data
	.sect	.bss
#endif	/* __ACK__ */

	.sect	.data
__brksize:
#ifdef __ACK__
	.data4	_end
#endif
#ifdef __GNUC__
	.data4	__end
#endif
