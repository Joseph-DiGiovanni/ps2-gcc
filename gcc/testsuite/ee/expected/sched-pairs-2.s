	.file	1 "sched-pairs-2.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,944,$31		# vars= 848, regs= 10/1, args= 0, extra= 0
	.mask	0xc0ff0000,-24
	.fmask	0x00100000,-16
	subu	$sp,$sp,944
	s.s	$f20,928($sp)
	sd	$17,856($sp)
	sd	$18,864($sp)
	mov.s	$f20,$f12
	sd	$19,872($sp)
	addu	$17,$sp,752
	sd	$23,904($sp)
	move	$18,$4
	sw	$6,832($sp)
	move	$19,$5
	sd	$16,848($sp)
	addu	$23,$sp,704
	sd	$20,880($sp)
	addu	$5,$sp,176
	sd	$21,888($sp)
	move	$4,$sp
	sd	$22,896($sp)
	move	$6,$23
	sd	$fp,912($sp)
	move	$7,$17
	sd	$31,920($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$16,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	blez	$19,$L18
	move	$12,$0
	.set	macro
	.set	reorder

	lui	$15,%hi(gt) # high
	li	$10,176			# 0xb0
	addiu	$11,$15,%lo(gt) # low
$L6:
	andi	$14,$16,0x3
	sll	$15,$16,2
	mult	$14,$14,$10
	addu	$15,$15,$11
	lw	$13,0($15)
	addu	$12,$12,1
	move	$16,$19
	slt	$15,$12,$19
	addu	$14,$14,$sp
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L6
	sw	$13,340($14)
	.set	macro
	.set	reorder

$L18:
	li	$15,-176			# 0xffffffffffffff50
	lw	$13,832($sp)
	mult	$16,$15
	sll	$14,$16,3
	cvt.w.s $f0,$f20
	move	$20,$16
	move	$fp,$17
	addu	$22,$sp,352
	addu	$17,$14,$23
	sll	$15,$12,2
	addu	$19,$13,$15
	mfc1	$21,$f0
	li	$15,176			# 0xb0
	madd	$15,$18,$15
	addu	$15,$15,$13
	addu	$16,$15,40
$L8:
	move	$8,$17
	move	$4,$fp
	li	$5,39			# 0x27
	addu	$6,$19,52
	move	$7,$22
	.set	noreorder
	.set	nomacro
	jal	g
	move	$9,$23
	.set	macro
	.set	reorder

	addu	$20,$20,1
	sw	$21,0($16)
	addu	$17,$17,8
	slt	$15,$20,$18
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L8
	addu	$16,$16,-176
	.set	macro
	.set	reorder

	move	$17,$fp
	move	$16,$20
$L12:
	move	$4,$16
	move	$5,$17
	move	$6,$17
	move	$7,$22
	move	$8,$sp
	.set	noreorder
	.set	nomacro
	jal	g
	andi	$16,$16,0x3
	.set	macro
	.set	reorder

	addu	$16,$16,1
	slt	$15,$16,$18
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L12
	move	$13,$2
	.set	macro
	.set	reorder

	sll	$15,$16,2
	ld	$17,856($sp)
	addu	$15,$15,$sp
	ld	$16,848($sp)
	lw	$2,504($15)
	ld	$18,864($sp)
	ld	$19,872($sp)
	addu	$2,$13,$2
	ld	$20,880($sp)
	ld	$21,888($sp)
	ld	$22,896($sp)
	ld	$23,904($sp)
	ld	$fp,912($sp)
	ld	$31,920($sp)
	l.s	$f20,928($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,944
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
