	.file	1 "soft-double-zero.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	slt	$15,$5,$6
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$31,16($sp)
	move	$16,$6
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L2
	move	$17,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgezl	$5,$L3
	dli	$5,0x435		# 1077
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	dpdiv
	move	$5,$0
	.set	macro
	.set	reorder

	ld	$16,0($sp)
$L4:
	ld	$17,8($sp)
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

$L3:
	addu	$16,$6,-54
	.set	noreorder
	.set	nomacro
	jal	dpmul
	dsll	$5,$5,52
	.set	macro
	.set	reorder

	move	$17,$2
$L2:
	.set	noreorder
	.set	nomacro
	jal	litodp
	move	$4,$16
	.set	macro
	.set	reorder

	move	$5,$2
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$4,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L4
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
