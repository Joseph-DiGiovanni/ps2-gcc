	.file	1 "live-range-copy-prefs.c"
	.section .mdebug.eabi64
	.previous
	.globl	sf
	.sdata
	.align	2
	.type	sf,@object
	.size	sf,4
sf:
	.word	0
	.text
	.align	2
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,48,$31		# vars= 0, regs= 5/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	move	$14,$5
	sd	$17,8($sp)
	move	$5,$0
	sd	$16,0($sp)
	sd	$18,16($sp)
	sd	$19,24($sp)
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	beq	$14,$0,$L18
	move	$17,$0
	.set	macro
	.set	reorder

	move	$2,$5
	move	$19,$14
$L5:
	lw	$16,gp
	move	$5,$2
	move	$4,$0
	.set	noreorder
	.set	nomacro
	jal	e2
	addu	$16,$2,$16
	.set	macro
	.set	reorder

	addu	$16,$16,32
	sb	$2,6($16)
	sll	$2,$2,24
	.set	noreorder
	.set	nomacro
	bne	$19,$0,$L5
	sra	$2,$2,24
	.set	macro
	.set	reorder

	move	$14,$19
	move	$5,$2
$L18:
	li	$15,32768			# 0x8000
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L11
	sw	$15,gu
	.set	macro
	.set	reorder

	lw	$15,12
$L10:
	sll	$17,$5,16
	.set	noreorder
	.set	nomacro
	bne	$18,$0,$L10
	sra	$17,$17,16
	.set	macro
	.set	reorder

	sw	$15,4
$L11:
	.set	noreorder
	.set	nomacro
	bne	$14,$0,$L11
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	movz	$17,$5,$17
	move	$2,$17
	ld	$18,16($sp)
	ld	$17,8($sp)
	ld	$19,24($sp)
	ld	$31,32($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1

	.comm	gu,4,4

	.comm	gua,4,8

	.comm	gp,4,4

	.comm	gna,52,8
