	.file	1 "args-info.c"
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
	li	$4,1			# 0x1
	sd	$5,24($sp)
	sd	$6,32($sp)
	sd	$7,40($sp)
	li	$5,1			# 0x1
	sd	$8,48($sp)
	li	$6,1			# 0x1
	sd	$9,56($sp)
	move	$7,$0
	sd	$31,0($sp)
	move	$8,$0
	sd	$10,64($sp)
	li	$9,1			# 0x1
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
	.frame	$sp,96,$31		# vars= 48, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-48
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	addu	$14,$6,32
	sd	$31,48($sp)
	move	$15,$sp
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
$L3:
	ldl	$10,7($6)
	ldr	$10,0($6)
	ldl	$11,15($6)
	ldr	$11,8($6)
	sdl	$10,7($15)
	sdr	$10,0($15)
	sdl	$11,15($15)
	sdr	$11,8($15)
	addu	$6,$6,16
	.set	noreorder
	.set	nomacro
	bne	$6,$14,$L3
	addu	$15,$15,16
	.set	macro
	.set	reorder

	lw	$14,0($6)
	li	$4,1			# 0x1
	li	$5,5			# 0x5
	li	$7,1			# 0x1
	sw	$14,0($15)
	move	$8,$0
	li	$9,1			# 0x1
	.set	noreorder
	.set	nomacro
	jal	g
	li	$6,4			# 0x4
	.set	macro
	.set	reorder

	ld	$31,48($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,80,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-80
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$4,16($sp)
	sd	$5,24($sp)
	sd	$6,32($sp)
	li	$4,1			# 0x1
	sd	$7,40($sp)
	li	$5,2			# 0x2
	sd	$8,48($sp)
	move	$6,$0
	sd	$9,56($sp)
	li	$7,2			# 0x2
	sd	$31,0($sp)
	move	$8,$0
	sd	$10,64($sp)
	li	$9,1			# 0x1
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

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$4,1			# 0x1
	sd	$31,0($sp)
	li	$5,10			# 0xa
	li	$6,8			# 0x8
	move	$7,$0
	li	$8,3			# 0x3
	.set	noreorder
	.set	nomacro
	jal	g
	li	$9,1			# 0x1
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,80,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-80
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	li	$4,1			# 0x1
	sd	$5,24($sp)
	sd	$6,32($sp)
	sd	$7,40($sp)
	li	$5,10			# 0xa
	sd	$8,48($sp)
	li	$6,1			# 0x1
	sd	$9,56($sp)
	li	$7,8			# 0x8
	sd	$31,0($sp)
	li	$8,1			# 0x1
	sd	$10,64($sp)
	li	$9,1			# 0x1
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

	.end	f5
	.size	f5, .-f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$4,1			# 0x1
	sd	$31,0($sp)
	li	$5,2			# 0x2
	li	$6,2			# 0x2
	move	$7,$0
	ld	$31,0($sp)
	move	$8,$0
	move	$9,$0
	.set	noreorder
	.set	nomacro
	j	g
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
	.align	2
	.p2align 3,,7
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$4,$0
	sd	$31,0($sp)
	li	$5,1			# 0x1
	move	$6,$0
	li	$7,1			# 0x1
	ld	$31,0($sp)
	move	$8,$0
	li	$9,1			# 0x1
	.set	noreorder
	.set	nomacro
	j	g
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
