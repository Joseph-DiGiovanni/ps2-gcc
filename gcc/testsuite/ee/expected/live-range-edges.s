	.file	1 "live-range-edges.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,128,$31		# vars= 48, regs= 10/0, args= 0, extra= 0
	.mask	0xc0ff0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,128
	sd	$21,88($sp)
	sd	$16,48($sp)
	sd	$17,56($sp)
	move	$21,$4
	sd	$18,64($sp)
	sd	$19,72($sp)
	sd	$20,80($sp)
	sd	$22,96($sp)
	sd	$23,104($sp)
	sd	$fp,112($sp)
	sd	$31,120($sp)
	.set	noreorder
	.set	nomacro
	beq	$13,$0,$L22
	sd	$5,0($sp)
	.set	macro
	.set	reorder

	cvt.w.s $f0,$f12
	sll	$11,$20,3
	sll	$15,$13,3
	lw	$12,32($sp)
	addu	$14,$11,$20
	addu	$15,$15,$13
	addu	$10,$14,$sp
	mfc1	$9,$f0
$L20:
	.set	noreorder
	.set	nomacro
	beq	$12,$0,$L24
	lui	$14,%hi(gt) # high
	.set	macro
	.set	reorder

	addu	$15,$15,$9
	addiu	$22,$14,%lo(gt) # low
	sll	$15,$15,2
	addu	$14,$sp,32
	move	$23,$13
	addu	$19,$11,$sp
	addu	$18,$10,16
	addu	$17,$14,$20
	addu	$16,$15,$22
	addu	$fp,$sp,36
$L10:
	jal	h
	sb	$2,22($19)
	lw	$14,0($16)
	lb	$15,4($17)
	mult	$15,$15,$14
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L14
	move	$13,$23
	.set	macro
	.set	reorder

	lb	$15,2($21)
	sll	$14,$15,3
	addu	$14,$14,$15
	addu	$14,$14,$20
	sll	$14,$14,2
	addu	$14,$14,$22
	lw	$15,0($14)
	slt	$15,$15,2
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L15
	lw	$15,40($sp)
	.set	macro
	.set	reorder

	sltu	$15,$15,$fp
	.set	noreorder
	.set	nomacro
	bnel	$15,$0,$L25
	li	$13,1			# 0x1
	.set	macro
	.set	reorder

	lui	$14,%hi(gp) # high
	lw	$15,%lo(gp)($14)
	lbu	$13,0($15)
$L14:
$L25:
	.set	noreorder
	.set	nomacro
	b	$L10
	sb	$13,4($18)
	.set	macro
	.set	reorder

$L15:
	.set	noreorder
	.set	nomacro
	b	$L14
	li	$13,1			# 0x1
	.set	macro
	.set	reorder

$L24:
	addu	$13,$13,1
	.set	noreorder
	.set	nomacro
	bne	$13,$0,$L20
	addu	$15,$15,9
	.set	macro
	.set	reorder

$L22:
	ld	$16,48($sp)
	ld	$17,56($sp)
	ld	$18,64($sp)
	ld	$19,72($sp)
	ld	$20,80($sp)
	ld	$21,88($sp)
	ld	$22,96($sp)
	ld	$23,104($sp)
	ld	$fp,112($sp)
	ld	$31,120($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,128
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
