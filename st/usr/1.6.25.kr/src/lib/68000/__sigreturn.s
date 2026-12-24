	.sect .text
	.define ___sigreturn
	.extern __sigreturn
___sigreturn: 
	add.l	#4,sp	! remove intno and code
	jmp __sigreturn
