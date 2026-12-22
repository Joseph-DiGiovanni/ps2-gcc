	.file	1 "live-range-undo.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,96,$31		# vars= 16, regs= 10/0, args= 0, extra= 0
	.mask	0xc0ff0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	addu	$11,$5,2
	sd	$18,32($sp)
	sd	$19,40($sp)
	sd	$20,48($sp)
	addu	$18,$5,14
	sd	$21,56($sp)
	addu	$19,$5,10
	sd	$22,64($sp)
	addu	$20,$5,6
	sd	$23,72($sp)
	addu	$21,$5,4
	sd	$fp,80($sp)
	addu	$22,$5,12
	addu	$23,$5,8
	sd	$16,16($sp)
	addu	$fp,$5,16
	sd	$17,24($sp)
	xor	$15,$11,$fp
	sd	$31,88($sp)
	xor	$12,$23,$22
	xor	$14,$21,$20
	xor	$13,$19,$18
	xor	$15,$15,$12
	xor	$14,$14,$13
	move	$16,$4
	xor	$15,$15,$14
	addu	$17,$5,18
$L8:
	xor	$15,$15,$17
	xor	$15,$15,$16
	slt	$15,$15,7
	.set	noreorder
	.set	nomacro
	beql	$15,$0,$L7
	ld	$16,16($sp)
	.set	macro
	.set	reorder

	sq $11,0($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$16,$16,1
	.set	macro
	.set	reorder

	lq $11,0($sp)
	xor	$12,$23,$22
	xor	$14,$21,$20
	xor	$13,$19,$18
	xor	$15,$11,$fp
	xor	$14,$14,$13
	xor	$15,$15,$12
	.set	noreorder
	.set	nomacro
	b	$L8
	xor	$15,$15,$14
	.set	macro
	.set	reorder

$L7:
	ld	$17,24($sp)
	ld	$18,32($sp)
	ld	$19,40($sp)
	ld	$20,48($sp)
	ld	$21,56($sp)
	ld	$22,64($sp)
	ld	$23,72($sp)
	ld	$fp,80($sp)
	ld	$31,88($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,96,$31		# vars= 16, regs= 10/0, args= 0, extra= 0
	.mask	0xc0ff0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	addu	$11,$5,2
	sd	$18,32($sp)
	sd	$19,40($sp)
	sd	$20,48($sp)
	addu	$18,$5,14
	sd	$21,56($sp)
	addu	$19,$5,10
	sd	$22,64($sp)
	addu	$20,$5,6
	sd	$23,72($sp)
	addu	$21,$5,4
	sd	$fp,80($sp)
	addu	$22,$5,12
	addu	$23,$5,8
	sd	$17,24($sp)
	addu	$fp,$5,16
	sd	$16,16($sp)
	xor	$15,$11,$fp
	sd	$31,88($sp)
	xor	$12,$23,$22
	xor	$14,$21,$20
	xor	$13,$19,$18
	xor	$15,$15,$12
	xor	$14,$14,$13
	addu	$17,$5,18
	xor	$15,$15,$14
	move	$16,$4
	xor	$15,$15,$17
	addu	$14,$4,20
$L16:
	xor	$15,$15,$14
	slt	$15,$15,7
	.set	noreorder
	.set	nomacro
	beql	$15,$0,$L15
	ld	$16,16($sp)
	.set	macro
	.set	reorder

	sq $11,0($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$16,$16,1
	.set	macro
	.set	reorder

	lq $11,0($sp)
	xor	$12,$23,$22
	xor	$14,$21,$20
	xor	$13,$19,$18
	xor	$15,$11,$fp
	xor	$14,$14,$13
	xor	$15,$15,$12
	xor	$15,$15,$14
	addu	$14,$16,20
	.set	noreorder
	.set	nomacro
	b	$L16
	xor	$15,$15,$17
	.set	macro
	.set	reorder

$L15:
	ld	$17,24($sp)
	ld	$18,32($sp)
	ld	$19,40($sp)
	ld	$20,48($sp)
	ld	$21,56($sp)
	ld	$22,64($sp)
	ld	$23,72($sp)
	ld	$fp,80($sp)
	ld	$31,88($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
