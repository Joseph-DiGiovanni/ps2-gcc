	.file	1 "live-range-after-loop.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	lui	$14,%hi(gi) # high
	sd	$16,0($sp)
	lui	$15,%hi(gp) # high
	sd	$17,8($sp)
	sd	$18,16($sp)
	move	$16,$4
	sd	$31,24($sp)
	move	$17,$5
	sw	$6,%lo(gi)($14)
	lw	$15,%lo(gp)($15)
$L2:
	.set	noreorder
	.set	nomacro
	bnel	$17,$0,$L10
	sw	$6,%lo(gi)($14)
	.set	macro
	.set	reorder

$L7:
	beq	$16,$0,$L7
$L4:
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L2
	addu	$18,$17,2
	.set	macro
	.set	reorder

$L20:
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	eN
	lw	$17,4($16)
	.set	macro
	.set	reorder

	slt	$15,$18,6
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L20
	addu	$18,$17,2
	.set	macro
	.set	reorder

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

	.p2align 3
$L10:
	.set	noreorder
	.set	nomacro
	b	$L4
	xor	$6,$6,$17
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x801f0000,-8
	.fmask	0x00000000,0
$L22:
	subu	$sp,$sp,48
	lui	$15,%hi(gi) # high
	sd	$16,0($sp)
	sd	$18,16($sp)
	sd	$19,24($sp)
	move	$16,$5
	sd	$17,8($sp)
	move	$18,$4
	sd	$20,32($sp)
	move	$19,$6
	sd	$31,40($sp)
	lw	$20,%lo(gi)($15)
	lui	$15,%hi(gp) # high
	.set	noreorder
	.set	nomacro
	jal	en
	lw	$17,%lo(gp)($15)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$20,$0,$L45
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$17,$0,$L45
	ld	$16,0($sp)
	.set	macro
	.set	reorder

$L43:
	.set	noreorder
	.set	nomacro
	bne	$18,$0,$L46
	sll	$15,$16,16
	.set	macro
	.set	reorder

$L36:
	move	$4,$19
	.set	noreorder
	.set	nomacro
	jal	e2
	move	$5,$20
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$17,$0,$L36
	move	$16,$2
	.set	macro
	.set	reorder

	sll	$15,$16,16
$L46:
	sra	$15,$15,16
$L40:
	bne	$15,$0,$L40
	lw	$17,0($18)
	.set	noreorder
	.set	nomacro
	bne	$17,$0,$L43
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	ld	$16,0($sp)
$L45:
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$31,40($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
