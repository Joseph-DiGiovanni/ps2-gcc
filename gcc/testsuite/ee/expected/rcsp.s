	.file	1 "rcsp.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$18,16($sp)
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$31,24($sp)
	.set	noreorder
	.set	nomacro
	blez	$5,$L10
	move	$18,$0
	.set	macro
	.set	reorder

	move	$16,$4
	move	$17,$5
$L8:
	lw	$15,0($16)
	move	$4,$15
	slt	$15,$15,4
	.set	noreorder
	.set	nomacro
	bnel	$15,$0,$L6
	lw	$14,4($16)
	.set	macro
	.set	reorder

	jal	g
	addu	$18,$18,$2
$L4:
	addu	$17,$17,-1
	.set	noreorder
	.set	nomacro
	bne	$17,$0,$L8
	addu	$16,$16,4
	.set	macro
	.set	reorder

$L10:
	move	$2,$18
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$31,24($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

$L6:
	sll	$15,$14,1
	addu	$15,$15,$14
	.set	noreorder
	.set	nomacro
	b	$L4
	addu	$18,$18,$15
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
	.align	2
	.p2align 3,,7
	.globl	h
	.ent	h
h:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L12
	move	$16,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$5
	.set	macro
	.set	reorder

	addu	$2,$2,$16
	ld	$16,0($sp)
$L13:
	ld	$31,8($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

$L12:
	jal	g
	.set	noreorder
	.set	nomacro
	b	$L13
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	.end	h
	.size	h, .-h
