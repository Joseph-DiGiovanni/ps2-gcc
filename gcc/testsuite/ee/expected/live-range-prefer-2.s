	.file	1 "live-range-prefer-2.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,80,$31		# vars= 0, regs= 9/0, args= 0, extra= 0
	.mask	0x80ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$17,8($sp)
	sd	$18,16($sp)
	sd	$21,40($sp)
	move	$17,$6
	sd	$16,0($sp)
	move	$18,$0
	sd	$19,24($sp)
	move	$21,$5
	sd	$20,32($sp)
	sd	$22,48($sp)
	sd	$23,56($sp)
	sd	$31,64($sp)
	lw	$19,0($4)
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$6
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L22
	lui	$16,%hi(ga) # high
	.set	macro
	.set	reorder

	sll	$15,$17,2
	addiu	$17,$16,%lo(ga) # low
	move	$4,$21
	addu	$15,$15,$17
	.set	noreorder
	.set	nomacro
	jal	e1
	lw	$18,0($15)
	.set	macro
	.set	reorder

	addu	$20,$21,3
	move	$22,$17
	move	$23,$16
	move	$17,$0
$L21:
	bne	$17,$0,$L12
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$21
	.set	macro
	.set	reorder

	sll	$15,$2,2
	move	$17,$2
	addu	$15,$15,$22
	lw	$18,0($15)
$L12:
	.set	noreorder
	.set	nomacro
	bne	$19,$0,$L24
	slt	$15,$17,7
	.set	macro
	.set	reorder

	move	$16,$17
	addiu	$17,$23,%lo(ga) # low
	sll	$15,$16,2
$L25:
	addu	$15,$15,$17
	move	$16,$20
	.set	noreorder
	.set	nomacro
	jal	en
	lw	$18,0($15)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$19,$0,$L25
	sll	$15,$16,2
	.set	macro
	.set	reorder

	move	$17,$20
	slt	$15,$17,7
$L24:
	bne	$15,$0,$L21
$L22:
	addu	$2,$17,$18
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$21,40($sp)
	ld	$22,48($sp)
	ld	$23,56($sp)
	ld	$31,64($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
