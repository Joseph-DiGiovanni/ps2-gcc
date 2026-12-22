	.file	1 "empty-argument.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,64,$31		# vars= 32, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	li	$5,2			# 0x2
	sd	$17,40($sp)
	sd	$31,48($sp)
	sd	$16,32($sp)
	.set	noreorder
	.set	nomacro
	jal	f1
	move	$17,$4
	.set	macro
	.set	reorder

	move	$5,$17
	move	$16,$2
	.set	noreorder
	.set	nomacro
	jal	f2
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	addu	$16,$16,$2
	ld	$17,40($sp)
	move	$2,$16
	ld	$31,48($sp)
	ld	$16,32($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
