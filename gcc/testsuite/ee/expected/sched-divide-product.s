	.file	1 "sched-divide-product.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,1808,$31		# vars= 1792, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,1808
	sd	$31,1792($sp)
	lw	$3,1776($sp)
	lw	$15,4($6)
	lw	$14,8($6)
	lw	$13,12($6)
	lw	$12,16($6)
	lw	$11,20($6)
	lw	$8,24($6)
	lw	$24,28($6)
	lw	$10,0($6)
	sw	$14,8($sp)
	sw	$10,0($sp)
	sw	$15,4($sp)
	sw	$13,12($sp)
	sw	$12,16($sp)
	sw	$11,20($sp)
	sw	$8,24($sp)
	sw	$24,28($sp)
$L2:
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L2
	li	$13,36			# 0x24
	.set	macro
	.set	reorder

	lw	$14,gp
	mult	$7,$13
	addu	$15,$sp,1632
	li	$8,12			# 0xc
	sw	$15,12($14)
	mult1	$7,$7
	li	$12,100			# 0x64
	lw	$25,4($4)
	madd	$6,$5,$8
	lw	$11,1776($sp)
	.set	noreorder
	beql	$2,$0,1f
	break	7
1:
	.set	reorder
	madd1	$24,$11,$12
	div	$0,$25,$2
	addu	$3,$6,$sp
	sll	$9,$24,2
	addu	$7,$9,$sp
	lw	$4,32($7)
	mflo	$5
	addu	$2,$4,$5
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L5
	sw	$2,1632($3)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	addu	$4,$sp,1776
	.set	macro
	.set	reorder

$L5:
	ld	$31,1792($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,1808
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f

	.comm	gp,4,4
