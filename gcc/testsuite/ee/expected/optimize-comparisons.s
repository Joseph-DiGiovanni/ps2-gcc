	.file	1 "optimize-comparisons.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	and
	.ent	and
and:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xori	$5,$5,0x3
	xori	$4,$4,0xc
	or	$4,$4,$5
	sltu	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	and
	.size	and, .-and
	.align	2
	.p2align 3,,7
	.globl	or
	.ent	or
or:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xori	$5,$5,0x3
	xori	$4,$4,0xc
	or	$4,$4,$5
	sltu	$4,$0,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	or
	.size	or, .-or
	.align	2
	.p2align 3,,7
	.globl	three
	.ent	three
three:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xori	$5,$5,0x3
	xori	$4,$4,0xc
	xori	$6,$6,0x4
	or	$4,$4,$5
	or	$4,$4,$6
	sltu	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	three
	.size	three, .-three
	.align	2
	.p2align 3,,7
	.globl	regs
	.ent	regs
regs:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$4,$4,$6
	xor	$5,$5,$7
	or	$4,$4,$5
	sltu	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	regs
	.size	regs, .-regs
	.align	2
	.p2align 3,,7
	.globl	longs
	.ent	longs
longs:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xori	$5,$5,0x3
	xori	$4,$4,0xc
	or	$4,$4,$5
	sltu	$4,$4,1
	dsll	$4,$4,32
	dsra	$4,$4,32
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	longs
	.size	longs, .-longs
	.align	2
	.p2align 3,,7
	.globl	mixed
	.ent	mixed
mixed:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dli	$15,0xc		# 12
	.set	noreorder
	.set	nomacro
	bne	$4,$15,$L8
	move	$2,$0
	.set	macro
	.set	reorder

	xori	$15,$5,0x3
	sltu	$2,$15,1
$L8:
	j	$31
	.end	mixed
	.size	mixed, .-mixed
	.align	2
	.p2align 3,,7
	.globl	less
	.ent	less
less:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	slt	$4,$4,12
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L11
	move	$2,$0
	.set	macro
	.set	reorder

	xori	$15,$5,0x3
	sltu	$2,$15,1
$L11:
	j	$31
	.end	less
	.size	less, .-less
