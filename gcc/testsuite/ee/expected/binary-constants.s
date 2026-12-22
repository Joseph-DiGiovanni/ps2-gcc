	.file	1 "binary-constants.c"
	.section .mdebug.eabi64
	.previous
	.globl	a
	.sdata
	.align	2
	.type	a,@object
	.size	a,4
a:
	.word	5
	.globl	b
	.align	2
	.type	b,@object
	.size	b,4
b:
	.word	3
	.globl	c
	.align	3
	.type	c,@object
	.size	c,8
c:
	.dword	0x100000000
	.globl	d
	.align	2
	.type	d,@object
	.size	d,4
d:
	.word	-1
	.globl	e
	.align	2
	.type	e,@object
	.size	e,4
e:
	.word	3
	.globl	f
	.align	3
	.type	f,@object
	.size	f,8
f:
	.dword	0x1
	.globl	g
	.data
	.align	3
	.type	g,@object
	.size	g,16
g:
	.word	0
	.word	1
	.word	2
	.word	3
	.text
	.align	2
	.p2align 3,,7
	.globl	h
	.ent	h
h:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	andi	$4,$4,0xc
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	h
	.size	h, .-h
