	.file	1 "high-characters.c"
	.section .mdebug.eabi64
	.previous
	.rdata
	.align	3
$LC0:
	.ascii	"\304\000\000\000x\000\000\000\344\000\000\000\000\000\000"
	.ascii	"\000"
	.globl	t
	.sdata
	.align	2
	.type	t,@object
	.size	t,4
t:
	.word	$LC0
	.globl	c
	.align	2
	.type	c,@object
	.size	c,4
c:
	.word	-1
	.globl	d
	.align	2
	.type	d,@object
	.size	d,4
d:
	.word	-60
	.globl	e
	.align	2
	.type	e,@object
	.size	e,4
e:
	.word	-60

	.comm	neg,4,4
