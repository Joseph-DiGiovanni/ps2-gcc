	.file	1 "loop-exit-test.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	lui	$8,%hi(e) # high
	sd	$16,0($sp)
	addiu	$9,$8,%lo(e) # low
	sd	$17,8($sp)
	sd	$31,16($sp)
	lw	$12,24($9)
	lw	$15,%lo(e)($8)
	lw	$13,4($9)
	addu	$15,$15,$12
	lw	$11,16($9)
	lw	$14,12($9)
	lw	$10,8($9)
	addu	$13,$13,$11
	lw	$12,20($9)
	addu	$15,$15,$13
	addu	$14,$14,$10
	addu	$14,$14,$12
	addu	$15,$15,$14
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L7
	move	$17,$8
	.set	macro
	.set	reorder

	move	$16,$9
$L5:
	jal	g
	lw	$12,24($16)
	lw	$15,%lo(e)($17)
	lw	$13,4($16)
	addu	$15,$15,$12
	lw	$11,16($16)
	lw	$14,12($16)
	lw	$10,8($16)
	addu	$13,$13,$11
	lw	$12,20($16)
	addu	$15,$15,$13
	addu	$14,$14,$10
	addu	$14,$14,$12
	addu	$15,$15,$14
	bne	$15,$0,$L5
$L7:
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$17,8($sp)
	sd	$16,0($sp)
	lui	$17,%hi(e) # high
	sd	$31,16($sp)
	addiu	$16,$17,%lo(e) # low
	lw	$14,28($16)
$L13:
	lw	$11,20($16)
	lw	$15,%lo(e)($17)
	lw	$12,12($16)
	addu	$15,$15,$14
	lw	$13,4($16)
	addu	$12,$12,$11
	lw	$10,8($16)
	lw	$14,16($16)
	addu	$15,$15,$12
	lw	$11,24($16)
	addu	$13,$13,$10
	addu	$14,$14,$11
	addu	$13,$13,$14
	addu	$15,$15,$13
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L12
	ld	$31,16($sp)
	.set	macro
	.set	reorder

	ld	$16,0($sp)
	ld	$17,8($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.p2align 3
$L12:
	jal	g
	.set	noreorder
	.set	nomacro
	b	$L13
	lw	$14,28($16)
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	lui	$14,%hi(e) # high
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$31,16($sp)
	lw	$15,%lo(e)($14)
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L14
	addiu	$13,$14,%lo(e) # low
	.set	macro
	.set	reorder

	lw	$15,4($13)
	.set	noreorder
	.set	nomacro
	beql	$15,$0,$L21
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	lw	$15,8($13)
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L21
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	lw	$15,12($13)
	beq	$15,$0,$L21
	lw	$15,16($13)
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L22
	ld	$17,8($sp)
	.set	macro
	.set	reorder

	lw	$15,20($13)
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L21
	move	$17,$14
	.set	macro
	.set	reorder

	move	$16,$13
$L19:
	jal	g
	lw	$15,%lo(e)($17)
	.set	noreorder
	.set	nomacro
	beql	$15,$0,$L21
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	lw	$15,4($16)
	.set	noreorder
	.set	nomacro
	beql	$15,$0,$L21
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	lw	$15,8($16)
	.set	noreorder
	.set	nomacro
	beql	$15,$0,$L21
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	lw	$15,12($16)
	.set	noreorder
	.set	nomacro
	beql	$15,$0,$L21
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	lw	$15,16($16)
	.set	noreorder
	.set	nomacro
	beql	$15,$0,$L21
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	lw	$15,20($16)
	bne	$15,$0,$L19
$L14:
	ld	$16,0($sp)
$L21:
	ld	$17,8($sp)
$L22:
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
