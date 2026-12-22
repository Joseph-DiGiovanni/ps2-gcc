	.file	1 "sign-extend-word.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(gp) # high
	cvt.w.s $f0,$f12
	lw	$12,%lo(gp)($15)
	subu	$sp,$sp,16
	lb	$14,3($5)
	lhu	$11,0($12)
	lui	$15,%hi(ga) # high
	dsll	$13,$2,48
	dsra	$13,$13,48
	sll	$12,$11,16
	mfc1	$10,$f0
	sll	$14,$14,1
	sra	$12,$12,16
	addiu	$15,$15,%lo(ga) # low
	slt	$13,$13,$12
	.set	noreorder
	.set	nomacro
	beq	$13,$0,$L2
	addu	$14,$14,$15
	.set	macro
	.set	reorder

	sll	$15,$10,1
	addu	$15,$15,$sp
	lhu	$15,0($15)
$L3:
	sh	$15,0($14)
	sll	$12,$15,16
	sra	$12,$12,16
	lui	$13,%hi(gi) # high
	lui	$14,%hi(gp) # high
	lui	$15,%hi(gc) # high
	lw	$11,%lo(gp)($14)
	addiu	$15,$15,%lo(gc) # low
	addu	$12,$12,$15
	addiu	$13,$13,%lo(gi) # low
	lw	$14,28($13)
	li	$15,1			# 0x1
	sb	$15,0($12)
	addu	$14,$14,1
	lh	$2,0($11)
	sw	$14,28($13)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

$L2:
	.set	noreorder
	.set	nomacro
	b	$L3
	move	$15,$11
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
