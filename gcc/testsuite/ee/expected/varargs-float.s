	.file	1 "varargs-float.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,80,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-80
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$4,16($sp)
	sd	$31,0($sp)
	sd	$5,24($sp)
	addu	$4,$sp,16
	sd	$6,32($sp)
	sd	$7,40($sp)
	sd	$8,48($sp)
	sd	$9,56($sp)
	sd	$10,64($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	sd	$11,72($sp)
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,64,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$5,8($sp)
	sd	$6,16($sp)
	lw	$2,8($sp)
	lw	$15,16($sp)
	sd	$7,24($sp)
	addu	$2,$2,$15
	sd	$8,32($sp)
	sd	$9,40($sp)
	addu	$2,$2,$4
	sd	$10,48($sp)
	sd	$11,56($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,64,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	li	$2,1			# 0x1
	sd	$4,0($sp)
	sd	$5,8($sp)
	sd	$6,16($sp)
	sd	$7,24($sp)
	sd	$8,32($sp)
	sd	$9,40($sp)
	sd	$10,48($sp)
	sd	$11,56($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,64,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	move	$2,$4
	sd	$5,8($sp)
	sd	$6,16($sp)
	sd	$7,24($sp)
	sd	$8,32($sp)
	sd	$9,40($sp)
	sd	$10,48($sp)
	sd	$11,56($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,16,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$2,1			# 0x1
	sd	$11,8($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
