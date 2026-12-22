	.file	1 "live-range-size.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$15,$4,1
	move	$2,$0
	addu	$15,$15,$4
	.set	noreorder
	.set	nomacro
	blez	$4,$L8
	sw	$15,0($6)
	.set	macro
	.set	reorder

	move	$13,$15
	move	$14,$4
$L6:
	lw	$15,0($5)
	addu	$14,$14,-1
	xor	$15,$15,$13
	addu	$5,$5,4
	.set	noreorder
	.set	nomacro
	bne	$14,$0,$L6
	addu	$2,$2,$15
	.set	macro
	.set	reorder

	move	$15,$13
$L8:
	addu	$2,$2,$15
	sw	$15,4($6)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
