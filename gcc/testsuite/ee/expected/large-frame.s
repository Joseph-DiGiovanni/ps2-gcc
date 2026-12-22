	.file	1 "large-frame.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,80016,$31		# vars= 80000, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	li	$12,65536			# 0x10000
	li	$13,65536			# 0x10000
	ori	$12,$12,0x3890
	ori	$13,$13,0x3880
	subu	$sp,$sp,$12
	li	$6,65536			# 0x10000
	addu	$13,$13,$sp
	move	$5,$4
	sd	$31,0($13)
	ori	$6,$6,0x3898
	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$6,$6,$sp
	.set	macro
	.set	reorder

	li	$14,65536			# 0x10000
	lw	$2,12($sp)
	ori	$14,$14,0x3890
	li	$12,65536			# 0x10000
	addu	$14,$14,$sp
	ori	$12,$12,0x3890
	lw	$15,8($14)
	addu	$13,$12,$sp
	ld	$31,-16($13)
	lw	$14,16($14)
	addu	$2,$2,$15
	addu	$2,$2,$14
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,$12
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
	.align	2
	.p2align 3,,7
	.globl	near
	.ent	near
near:
	.frame	$sp,32256,$31		# vars= 32240, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32256
	sd	$31,32240($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	addu	$14,$sp,32256
	lw	$2,12($sp)
	lw	$15,8($14)
	ld	$31,32240($sp)
	addu	$2,$2,$15
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32256
	.set	macro
	.set	reorder

	.end	near
	.size	near, .-near
	.align	2
	.p2align 3,,7
	.globl	va
	.ent	va
va:
	.frame	$sp,80080,$31		# vars= 80000, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-80
	.fmask	0x00000000,0
	li	$12,65536			# 0x10000
	li	$13,65536			# 0x10000
	ori	$12,$12,0x38d0
	li	$14,65536			# 0x10000
	subu	$sp,$sp,$12
	ori	$13,$13,0x3880
	ori	$14,$14,0x38d0
	addu	$13,$13,$sp
	addu	$14,$14,$sp
	sd	$31,0($13)
	sd	$5,-56($14)
	move	$4,$sp
	sd	$6,-48($14)
	sd	$7,-40($14)
	sd	$8,-32($14)
	sd	$9,-24($14)
	sd	$10,-16($14)
	.set	noreorder
	.set	nomacro
	jal	g
	sd	$11,-8($14)
	.set	macro
	.set	reorder

	li	$15,65536			# 0x10000
	li	$12,65536			# 0x10000
	ori	$15,$15,0x38d0
	ori	$12,$12,0x38d0
	addu	$15,$15,$sp
	addu	$13,$12,$sp
	lw	$2,-56($15)
	ld	$31,-80($13)
	lw	$15,-48($15)
	addu	$2,$2,$15
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,$12
	.set	macro
	.set	reorder

	.end	va
	.size	va, .-va
