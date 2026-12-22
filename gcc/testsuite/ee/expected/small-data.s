	.file	1 "small-data.c"
	.section .mdebug.eabi64
	.previous
	.globl	k
	.sdata
	.align	2
	.type	k,@object
	.size	k,4
k:
	.word	5
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(d) # high
	lw	$2,a
	lw	$13,%lo(d)($15)
	lui	$14,%hi(c+12) # high
	lw	$12,%lo(c+12)($14)
	addu	$2,$2,5
	la	$15,b+4
	lw	$14,0($15)
	addu	$13,$13,$12
	addu	$2,$2,$13
	lw	$15,e
	addu	$14,$14,$15
	addu	$15,$15,1
	addu	$2,$2,$14
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$15,e
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f

	.comm	a,4,4

	.comm	b,8,8

	.comm	c,40,8
	.section	.sbss
e:
	.align	2
	.space	4
	.previous
