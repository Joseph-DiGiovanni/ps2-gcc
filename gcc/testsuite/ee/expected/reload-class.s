	.file	1 "reload-class.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f11
	.ent	f11
f11:
	.frame	$sp,928,$31		# vars= 848, regs= 10/0, args= 0, extra= 0
	.mask	0xc0ff0000,-8
	.fmask	0x00000000,0
	cvt.w.s $f0,$f12
	subu	$sp,$sp,928
	sd	$16,848($sp)
	addu	$7,$sp,752
	sd	$19,872($sp)
	sd	$23,904($sp)
	move	$16,$4
	mfc1	$12,$f0
	move	$19,$6
	sd	$17,856($sp)
	move	$23,$5
	sd	$18,864($sp)
	addu	$5,$sp,176
	sd	$20,880($sp)
	move	$4,$sp
	sd	$21,888($sp)
	addu	$6,$sp,704
	sd	$22,896($sp)
	move	$17,$0
	sd	$fp,912($sp)
	sd	$31,920($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$12,836($sp)
	.set	macro
	.set	reorder

	lw	$14,836($sp)
	addu	$17,$17,1
$L17:
	slt	$15,$17,$16
	.set	noreorder
	.set	nomacro
	bnel	$15,$0,$L17
	addu	$17,$17,1
	.set	macro
	.set	reorder

	lui	$15,%hi(gb) # high
	addiu	$15,$15,%lo(gb) # low
	sw	$14,164($15)
	slt	$14,$17,$23
	.set	noreorder
	.set	nomacro
	beq	$14,$0,$L14
	addu	$4,$sp,752
	.set	macro
	.set	reorder

	move	$5,$17
	move	$6,$17
	.set	noreorder
	.set	nomacro
	jal	g
	move	$7,$sp
	.set	macro
	.set	reorder

	li	$15,176			# 0xb0
	sll	$12,$23,2
	mult	$15,$17,$15
	sw	$12,832($sp)
	addu	$15,$12,$15
	addu	$15,$15,$sp
	sw	$16,520($15)
$L6:
	.set	noreorder
	.set	nomacro
	blez	$23,$L15
	move	$18,$0
	.set	macro
	.set	reorder

	li	$15,176			# 0xb0
	andi	$fp,$17,0x3
	mult	$15,$17,$15
	subu	$12,$16,$17
	sll	$13,$fp,2
	sll	$12,$12,2
	sll	$14,$17,2
	addu	$21,$13,$19
	addu	$22,$14,$sp
	addu	$20,$sp,$12
	addu	$15,$15,$sp
	addu	$19,$sp,352
	addu	$16,$15,496
	lw	$15,708($22)
$L18:
	li	$4,39			# 0x27
	move	$5,$19
	move	$7,$19
	sw	$15,0($16)
	addu	$8,$20,152
	addu	$18,$18,1
	lw	$6,152($21)
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$16,$16,4
	.set	macro
	.set	reorder

	slt	$15,$18,$23
	.set	noreorder
	.set	nomacro
	bnel	$15,$0,$L18
	lw	$15,708($22)
	.set	macro
	.set	reorder

$L13:
	lui	$15,%hi(gb) # high
	sll	$14,$fp,2
	addiu	$15,$15,%lo(gb) # low
	addu	$12,$sp,752
	addu	$14,$14,$15
	sll	$13,$17,1
	lw	$15,832($sp)
	addu	$8,$sp,$13
	addu	$8,$8,78
	addu	$7,$sp,704
	addu	$4,$12,$15
	move	$5,$sp
	lw	$15,836($sp)
	addu	$4,$4,76
	li	$6,39			# 0x27
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$15,152($14)
	.set	macro
	.set	reorder

	lw	$15,56($sp)
	ld	$16,848($sp)
	ld	$17,856($sp)
	addu	$2,$2,$15
	ld	$18,864($sp)
	ld	$19,872($sp)
	ld	$20,880($sp)
	ld	$21,888($sp)
	ld	$22,896($sp)
	ld	$23,904($sp)
	ld	$fp,912($sp)
	ld	$31,920($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,928
	.set	macro
	.set	reorder

$L15:
	.set	noreorder
	.set	nomacro
	b	$L13
	andi	$fp,$17,0x3
	.set	macro
	.set	reorder

$L14:
	sll	$14,$23,2
	.set	noreorder
	.set	nomacro
	b	$L6
	sw	$14,832($sp)
	.set	macro
	.set	reorder

	.end	f11
	.size	f11, .-f11
