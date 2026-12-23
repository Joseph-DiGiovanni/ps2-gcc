	.file	1 "float-constants.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.globl	a
	.sdata
	.align	2
	.type	 a,@object
	.size	 a,4
a:
	.word	0x3dcccccc		# 0.0999999940395 (float)
	.globl	b
	.align	2
	.type	 b,@object
	.size	 b,4
b:
	.word	0x7f7fffff		# 3.40282346639e+38 (float)
	.globl	c
	.align	2
	.type	 c,@object
	.size	 c,4
c:
	.word	0x00000000		# 0 (float)
	.globl	d
	.align	2
	.type	 d,@object
	.size	 d,4
d:
	.word	0x006ce3ee		# 9.99999935046e-39 (float)
	.globl	e
	.align	2
	.type	 e,@object
	.size	 e,4
e:
	.word	0x3eaaaaaa		# 0.333333313465 (float)
	.globl	g
	.align	2
	.type	 g,@object
	.size	 g,4
g:
	.word	0x3f2aaaaa		# 0.66666662693 (float)
