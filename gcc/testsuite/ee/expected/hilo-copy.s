	.file	1 "hilo-copy.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f0
	.ent	f0
f0:
	.frame	$sp,480,$31		# vars= 400, regs= 10/0, args= 0, extra= 0
	.mask	0xc0ff0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,480
	sd	$17,408($sp)
	sd	$19,424($sp)
	sd	$20,432($sp)
	move	$17,$5
	sd	$21,440($sp)
	move	$19,$8
	sd	$22,448($sp)
	move	$20,$9
	sd	$23,456($sp)
	move	$21,$4
	sd	$fp,464($sp)
	move	$22,$7
	sd	$16,400($sp)
	sd	$18,416($sp)
	sd	$31,472($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$23,$6
	.set	macro
	.set	reorder

	addu	$15,$19,$16
	lui	$12,%hi(ga) # high
	lb	$8,0($15)
	lui	$15,%hi(g) # high
	addiu	$fp,$15,%lo(g) # low
	addiu	$15,$12,%lo(ga) # low
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L24
	move	$9,$16
	.set	macro
	.set	reorder

	mtlo	$15
	mthi	$15
	lui	$15,%hi(gc) # high
	sll	$7,$22,2
	addiu	$15,$15,%lo(gc) # low
	lui	$14,%hi(gt) # high
	sll	$6,$23,2
	mflo	$24
	slt	$10,$16,100
	mthi1	$15
	addiu	$25,$14,%lo(gt) # low
	move	$23,$12
	mflo	$22
	sll	$3,$18,2
$L22:
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L6
	mflo	$15
	.set	macro
	.set	reorder

	sll	$13,$2,2
	addu	$14,$13,$15
	move	$4,$12
	lw	$15,0($14)
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L8
	move	$16,$0
	.set	macro
	.set	reorder

	mfhi1	$14
	addiu	$5,$23,%lo(ga) # low
	addu	$15,$13,$5
	addu	$12,$7,$14
	lw	$14,0($15)
	slt	$11,$21,$18
$L13:
	.set	noreorder
	.set	nomacro
	beq	$11,$0,$L11
	move	$13,$5
	.set	macro
	.set	reorder

	lw	$15,%lo(ga)($4)
	andi	$15,$15,0x1
	sll	$15,$15,2
	subu	$13,$5,$15
$L11:
	.set	noreorder
	.set	nomacro
	bne	$17,$0,$L8
	sw	$13,0($12)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$14,$0,$L13
	lui	$4,%hi(ga) # high
	.set	macro
	.set	reorder

$L8:
	sll	$15,$18,2
	mfhi	$14
	addu	$15,$15,$14
	sw	$21,0($15)
$L6:
	.set	noreorder
	.set	nomacro
	beq	$10,$0,$L27
	sw	$19,0($20)
	.set	macro
	.set	reorder

	sll	$15,$18,2
	addu	$13,$6,$25
	addu	$14,$15,$22
	addu	$12,$3,$sp
$L21:
	.set	noreorder
	.set	nomacro
	beq	$9,$0,$L14
	sw	$8,0($14)
	.set	macro
	.set	reorder

	lw	$15,0($13)
	beq	$15,$0,$L14
	.set	noreorder
	.set	nomacro
	bnel	$16,$0,$L14
	sw	$fp,0($12)
	.set	macro
	.set	reorder

$L14:
	bne	$10,$0,$L21
$L27:
	.set	noreorder
	.set	nomacro
	bne	$24,$0,$L22
	lui	$12,%hi(ga) # high
	.set	macro
	.set	reorder

$L24:
	ld	$16,400($sp)
	ld	$17,408($sp)
	ld	$18,416($sp)
	ld	$19,424($sp)
	ld	$20,432($sp)
	ld	$21,440($sp)
	ld	$22,448($sp)
	ld	$23,456($sp)
	ld	$fp,464($sp)
	ld	$31,472($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,480
	.set	macro
	.set	reorder

	.end	f0
	.size	f0, .-f0

	.comm	ga,4,8

	.comm	gc,4,8

	.comm	gt,4,8
