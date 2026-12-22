	.file	1 "sign-extend.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	a
	.ent	a
a:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,16
	sra	$4,$4,16
	addu	$4,$4,1
	sll	$4,$4,16
	sra	$4,$4,16
	sll	$2,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

	.end	a
	.size	a, .-a
	.align	2
	.p2align 3,,7
	.globl	b
	.ent	b
b:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,24
	sra	$4,$4,24
	addu	$4,$4,1
	sll	$4,$4,24
	sra	$4,$4,24
	sll	$2,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

	.end	b
	.size	b, .-b
	.align	2
	.p2align 3,,7
	.globl	c
	.ent	c
c:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,16
	sra	$4,$4,16
	addu	$4,$4,$5
	sll	$4,$4,16
	sra	$4,$4,16
	dsll	$4,$4,48
	dsra	$4,$4,48
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	c
	.size	c, .-c
