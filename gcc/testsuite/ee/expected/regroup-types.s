	.file	1 "regroup-types.c"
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
	li	$15,1			# 0x1
	subu	$15,$15,$5
	addu	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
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
	addu	$4,$4,$5
	addu	$6,$6,$7
	addu	$4,$4,$6
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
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
	li	$15,31			# 0x1f
	subu	$15,$15,$5
	addu	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	c
	.size	c, .-c
	.align	2
	.p2align 3,,7
	.globl	d
	.ent	d
d:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$4,$4,$7
	addu	$5,$5,$6
	addu	$4,$4,$5
	addu	$4,$4,210
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	d
	.size	d, .-d
