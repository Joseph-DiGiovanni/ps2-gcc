	.file	1 "narrow-parameters.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$17,8($sp)
	sd	$16,0($sp)
	sll	$17,$5,24
	sd	$18,16($sp)
	andi	$16,$6,0x00ff
	sd	$31,24($sp)
	sra	$17,$17,24
	sll	$18,$4,16
	mult	$17,$17,$16
	sra	$18,$18,16
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$18
	.set	macro
	.set	reorder

	ld	$31,24($sp)
	addu	$18,$18,$17
	ld	$16,0($sp)
	move	$2,$18
	ld	$17,8($sp)
	ld	$18,16($sp)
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
	.globl	h
	.ent	h
h:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	sll	$2,$4,16
	subu	$sp,$sp,16
	sll	$5,$5,16
	sd	$31,0($sp)
	sra	$2,$2,16
	sra	$5,$5,16
	slt	$5,$2,$5
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L4
	move	$4,$2
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	g
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

$L4:
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	h
	.size	h, .-h
	.align	2
	.p2align 3,,7
	.globl	s
	.ent	s
s:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$6,$6,16
	move $5,$5
	sra	$6,$6,16
	sd	$5,0($4)
	dsll	$6,$6,48
	dsra	$6,$6,48
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$6,8($4)
	.set	macro
	.set	reorder

	.end	s
	.size	s, .-s
