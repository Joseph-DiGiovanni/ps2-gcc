	.file	1 "stack-args.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	addu	$14,$sp,32
	lw	$2,4($sp)
	lw	$15,0($14)
	ld	$31,16($sp)
	lw	$14,40($sp)
	addu	$2,$2,$15
	addu	$2,$2,$14
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
	.align	2
	.p2align 3,,7
	.globl	addr
	.ent	addr
addr:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$4,$sp,16
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	addu	$2,$sp,24
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	addr
	.size	addr, .-addr
	.align	2
	.p2align 3,,7
	.globl	ret
	.ent	ret
ret:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$0
	.set	macro
	.set	reorder

	addu	$15,$sp,0
	ld	$31,0($sp)
	lw	$2,0($15)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	ret
	.size	ret, .-ret
	.align	2
	.p2align 3,,7
	.globl	va
	.ent	va
va:
	.frame	$sp,80,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-80
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$5,24($sp)
	sd	$31,0($sp)
	sd	$6,32($sp)
	sd	$7,40($sp)
	sd	$8,48($sp)
	sd	$9,56($sp)
	sd	$10,64($sp)
	sd	$11,72($sp)
	.set	noreorder
	.set	nomacro
	jal	litodp
	lw	$4,24($sp)
	.set	macro
	.set	reorder

	ld	$5,32($sp)
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	dptoli
	move	$4,$2
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	va
	.size	va, .-va
