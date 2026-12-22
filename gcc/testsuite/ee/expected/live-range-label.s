	.file	1 "live-range-label.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
$L4:
	subu	$sp,$sp,16
	xori	$6,$6,0x2
	sd	$16,0($sp)
	movz	$4,$0,$6
	sd	$31,8($sp)
	move	$16,$4
$L10:
	beq	$16,$0,$L10
$L9:
	.set	noreorder
	.set	nomacro
	jal	e1
	li	$4,8			# 0x8
	.set	macro
	.set	reorder

	b	$L10
	.end	f
	.size	f, .-f
