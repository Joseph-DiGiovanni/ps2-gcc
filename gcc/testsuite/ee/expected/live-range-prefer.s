	.file	1 "live-range-prefer.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,912,$31		# vars= 832, regs= 8/1, args= 0, extra= 0
	.mask	0x807f0000,-24
	.fmask	0x00100000,-16
	subu	$sp,$sp,912
	s.s	$f20,896($sp)
	sd	$18,848($sp)
	sd	$19,856($sp)
	mov.s	$f20,$f12
	sd	$20,864($sp)
	addu	$18,$sp,752
	sd	$21,872($sp)
	move	$19,$5
	sd	$22,880($sp)
	addu	$20,$sp,704
	sd	$17,840($sp)
	move	$21,$6
	sd	$16,832($sp)
	move	$22,$4
	sd	$31,888($sp)
	move	$4,$sp
	addu	$5,$sp,176
	move	$6,$20
	move	$7,$18
	.set	noreorder
	.set	nomacro
	jal	g
	move	$17,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	blez	$19,$L13
	move	$4,$0
	.set	macro
	.set	reorder

	move	$2,$4
	move	$16,$19
	move	$4,$2
$L16:
	move	$5,$0
	li	$6,39			# 0x27
	.set	noreorder
	.set	nomacro
	jal	g
	move	$7,$20
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$0,$L16
	move	$4,$2
	.set	macro
	.set	reorder

$L13:
	.set	noreorder
	.set	nomacro
	blez	$19,$L15
	move	$9,$0
	.set	macro
	.set	reorder

	move	$16,$19
$L11:
	sll	$15,$17,2
	move	$4,$sp
	addu	$15,$15,$sp
	li	$5,8			# 0x8
	lw	$6,504($15)
	li	$7,8			# 0x8
	move	$8,$18
	.set	noreorder
	.set	nomacro
	jal	g
	move	$9,$18
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$0,$L11
	andi	$17,$17,0x3
	.set	macro
	.set	reorder

	move	$4,$2
	move	$9,$19
$L15:
	li	$14,22			# 0x16
	cvt.w.s $f0,$f20
	mult	$14,$9,$14
	ld	$16,832($sp)
	sll	$15,$19,2
	ld	$18,848($sp)
	addu	$15,$15,$sp
	ld	$19,856($sp)
	lw	$10,720($15)
	sll	$12,$17,2
	addu	$14,$14,$17
	ld	$20,864($sp)
	sll	$14,$14,3
	ld	$31,888($sp)
	addu	$14,$14,$sp
	l.s	$f20,896($sp)
	sw	$22,328($14)
	addu	$13,$12,$17
	addu	$12,$12,$21
	andi	$11,$17,0x3
	lw	$14,156($12)
	addu	$13,$13,$11
	sll	$15,$9,2
	ld	$17,840($sp)
	addu	$15,$15,$9
	mfc1	$12,$f0
	sll	$13,$13,2
	ld	$21,872($sp)
	addu	$13,$13,$sp
	ld	$22,880($sp)
	addu	$15,$15,$11
	sw	$12,752($13)
	sll	$15,$15,2
	addu	$4,$4,$10
	addu	$15,$15,$sp
	addu	$4,$4,$14
	lw	$2,752($15)
	addu	$2,$4,$2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,912
	.set	macro
	.set	reorder

	.end	f8
	.size	f8, .-f8
