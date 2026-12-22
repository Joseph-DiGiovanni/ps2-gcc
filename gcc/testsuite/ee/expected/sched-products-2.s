	.file	1 "sched-products-2.c"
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
	mult	$15,$8,$9
	cvt.w.s $f0,$f12
	subu	$sp,$sp,64
	move	$14,$4
	sd	$16,0($sp)
	sd	$20,32($sp)
	sd	$31,48($sp)
	sll	$16,$7,2
	sd	$17,8($sp)
	addu	$20,$16,$4
	sd	$19,24($sp)
	sd	$21,40($sp)
	move	$17,$9
	sd	$18,16($sp)
	move	$19,$5
	sw	$15,32($4)
	move	$21,$6
	lw	$12,20($4)
	addu	$16,$16,$19
	lw	$15,0($20)
	lw	$18,12($4)
	mult	$15,$15,$12
	mfc1	$13,$f0
	addu	$8,$8,$13
	move	$4,$8
	mult	$18,$13
	.set	noat
	pmfhl.lw	$at
	move	$18,$at
	.set	at
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$15,4($14)
	.set	macro
	.set	reorder

	lw	$15,4($16)
	mult	$15,$17
	.set	noat
	pmfhl.lw	$at
	move	$4,$at
	.set	at
	jal	__floatdisf
	cvt.w.s $f1,$f0
	lw	$15,0($20)
	ld	$16,0($sp)
	mult	$17,$17,$15
	ld	$19,24($sp)
	ld	$20,32($sp)
	mfc1	$14,$f1
	ld	$31,48($sp)
	mult	$14,$14,$15
	move $17,$17
	sd	$17,32($21)
	ld	$17,8($sp)
	mtc1	$14,$f12
	ld	$21,40($sp)
	cvt.s.w $f12,$f12
	cvt.w.s $f0,$f12
	mfc1	$15,$f0
	daddu	$18,$15,$18
	move	$2,$18
	ld	$18,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
