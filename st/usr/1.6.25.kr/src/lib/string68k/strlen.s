#include <minix/config.h>
#if ( CHIP == M68000 )
/* strlen.s			Author: Ralf Wenk
 *
 *	size_t strlen(s)
 *	_CONST char *s;
 *
 * length of string (not including NUL)
 */
	.sect .text;.sect .rom;.sect .data;.sect .bss


	.define _strlen

	.sect .text
_strlen:
	link	a6,#0
	move.l	8(a6),a0	/* get s */
	move.l	a0,d0		/* store s */
I1_3:
	tst.b	(a0)+
	bne	I1_3		/* *s++ == EOS ? no */
	sub.l	#1,a0		/* s is one to far */
	exg	a0,d0
	sub.l	a0,d0		/* return s - old_s */
	unlk	a6
	rts
#endif

