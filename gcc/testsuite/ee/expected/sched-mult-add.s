	.file	1 "sched-mult-add.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,64,$31		# vars= 0, regs= 7/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sll	$12,$7,2
	sd	$16,0($sp)
	addu	$14,$12,$4
	sd	$17,8($sp)
	addu	$12,$12,$5
	sd	$18,16($sp)
	sd	$19,24($sp)
	sd	$20,32($sp)
	move	$18,$7
	sd	$21,40($sp)
	move	$19,$4
	sd	$31,48($sp)
	move	$20,$5
	move	$21,$6
	lw	$11,0($14)
	lw	$15,20($4)
	lw	$13,4($5)
	lw	$14,24($4)
	or	$15,$15,$8
	subu	$15,$15,$7
	xor	$13,$13,$8
	or	$14,$14,$11
	addu	$15,$15,-66
	xor	$13,$13,$14
	lw	$11,4($12)
	or	$15,$15,$13
	li	$14,26			# 0x1a
	mtc1	$15,$f0
	mult	$14,$7,$14
	cvt.s.w $f0,$f0
	mult	$11,$7
	addu	$16,$9,$14
	addu	$16,$16,88
	cvt.w.s $f1,$f0
	.set	noat
	pmfhl.lw	$at
	move	$4,$at
	.set	at
	.set	noreorder
	.set	nomacro
	jal	g
	mfc1	$17,$f1
	.set	macro
	.set	reorder

	lw	$19,16($19)
	mult	$18,$17
	lw	$20,32($20)
	subu	$2,$18,$17
	daddu	$2,$17,$2
	ld	$31,48($sp)
	madd	$0,$19,$20
	daddu	$2,$2,$16
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	ld	$19,24($sp)
	sd	$15,0($21)
	ld	$20,32($sp)
	ld	$21,40($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
