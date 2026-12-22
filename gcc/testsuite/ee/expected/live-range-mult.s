	.file	1 "live-range-mult.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$sp,400,$31		# vars= 400, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,400
	sll	$5,$5,3
	move	$14,$0
$L16:
	addu	$15,$5,$sp
	ld	$15,352($15)
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L13
	li	$15,34			# 0x22
	.set	macro
	.set	reorder

	mult	$15,$4,$15
	addu	$15,$15,$14
	sll	$15,$15,1
	addu	$15,$15,$sp
	lh	$15,0($15)
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L16
	move	$12,$14
	.set	macro
	.set	reorder

	li	$15,68			# 0x44
$L17:
	li	$14,6			# 0x6
	mult	$4,$15
	li	$13,1			# 0x1
	madd	$14,$12,$14
	li	$15,34			# 0x22
	mult1	$15,$4,$15
	addu	$12,$12,1
	addu	$14,$14,$sp
	addu	$15,$15,$12
	sh	$13,0($14)
	sll	$15,$15,1
	addu	$15,$15,$sp
	lh	$15,0($15)
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L16
	move	$14,$12
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L17
	li	$15,68			# 0x44
	.set	macro
	.set	reorder

$L13:
	mult	$15,$4,$15
	addu	$15,$15,$14
	sll	$15,$15,1
	addu	$15,$15,$sp
	lh	$2,0($15)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,400
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
