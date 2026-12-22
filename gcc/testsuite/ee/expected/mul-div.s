	.file	1 "mul-div.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	madd
	.ent	madd
madd:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	madd	$6,$6,$7
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	madd
	.size	madd, .-madd
	.align	2
	.p2align 3,,7
	.globl	wide
	.ent	wide
wide:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	.set	noat
	pmfhl.lw	$at
	move	$2,$at
	.set	at
	j	$31
	.end	wide
	.size	wide, .-wide
	.align	2
	.p2align 3,,7
	.globl	wmadd
	.ent	wmadd
wmadd:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	madd	$0,$6,$7
	.set	noat
	pmfhl.lw	$at
	move	$2,$at
	.set	at
	j	$31
	.end	wmadd
	.size	wmadd, .-wmadd
	.align	2
	.p2align 3,,7
	.globl	uwide
	.ent	uwide
uwide:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	multu	$4,$5
	.set	noat
	pmfhl.lw	$at
	move	$2,$at
	.set	at
	j	$31
	.end	uwide
	.size	uwide, .-uwide
	.align	2
	.p2align 3,,7
	.globl	high
	.ent	high
high:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	.set	noat
	pmfhl.lw	$at
	move	$4,$at
	.set	at
	dsra	$4,$4,32
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	high
	.size	high, .-high
	.align	2
	.p2align 3,,7
	.globl	quot
	.ent	quot
quot:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$4,$5
	.set	noreorder
	beql	$5,$0,1f
	break	7
1:
	.set	reorder
	.set	noreorder
	.set	nomacro
	j	$31
	mflo	$2
	.set	macro
	.set	reorder

	.end	quot
	.size	quot, .-quot
	.align	2
	.p2align 3,,7
	.globl	rem
	.ent	rem
rem:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	divu	$0,$4,$5
	.set	noreorder
	beql	$5,$0,1f
	break	7
1:
	.set	reorder
	.set	noreorder
	.set	nomacro
	j	$31
	mfhi	$2
	.set	macro
	.set	reorder

	.end	rem
	.size	rem, .-rem
	.align	2
	.p2align 3,,7
	.globl	both
	.ent	both
both:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$4,$5
	.set	noreorder
	beql	$5,$0,1f
	break	7
1:
	.set	reorder
	mflo	$4
	mfhi	$15
	addu	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	both
	.size	both, .-both
	.align	2
	.p2align 3,,7
	.globl	tenth
	.ent	tenth
tenth:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$15,10			# 0xa
	div	$0,$4,$15
	.set	noreorder
	beql	$15,$0,1f
	break	7
1:
	.set	reorder
	.set	noreorder
	.set	nomacro
	j	$31
	mflo	$2
	.set	macro
	.set	reorder

	.end	tenth
	.size	tenth, .-tenth
	.align	2
	.p2align 3,,7
	.globl	two
	.ent	two
two:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$4,$5
	mult1	$6,$6,$7
	xor	$4,$4,$6
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	two
	.size	two, .-two
