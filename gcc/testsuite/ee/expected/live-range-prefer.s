	.file	1 "live-range-prefer.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "live-range-prefer.c"
	.ent	f1
f1:
	.frame	$sp,144,$31		# vars= 0, regs= 16/1, args= 0, extra= 0
	.mask	0x807f0000,-32
	.fmask	0x00100000,-16
	subu	$sp,$sp,144
	sll	$4,$4,24
	sd	$18,32($sp)
	sd	$17,16($sp)
	sra	$18,$4,24
	sd	$16,0($sp)
	move	$17,$5
	addu	$16,$18,$17
	sd	$20,64($sp)
	subu	$16,$0,$16
	sd	$31,112($sp)
	sd	$22,96($sp)
	move	$4,$0
	sd	$21,80($sp)
	lui	$20,%hi(gp) # high
	sd	$19,48($sp)
	.set	noreorder
	.set	nomacro
	jal	xi
	s.s	$f20,128($sp)
	.set	macro
	.set	reorder

	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	xj
	move	$5,$2
	.set	macro
	.set	reorder

	lw	$5,%lo(gp)($20)
	.set	noreorder
	.set	nomacro
	jal	xj
	move	$4,$18
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$19,$0,$L21
	slt	$16,$21,6
	.set	macro
	.set	reorder

	mtc1	$18,$f20
	cvt.s.w	$f20,$f20
	lui	$22,%hi(gi) # high
	lui	$21,%hi(ga) # high
	.p2align 3
$L6:
	lw	$2,%lo(gi)($22)
	#nop
	srl	$17,$2,31
	.set	noreorder
	.set	nomacro
	bltz	$17,$L8
	lw	$4,%lo(gp)($20)
	.set	macro
	.set	reorder

	mtc1	$17,$f0
	cvt.s.w	$f0,$f0
	.set	noreorder
	.set	nomacro
	b	$L22
	s.s	$f0,12($4)
	.set	macro
	.set	reorder

	.p2align 2
$L8:
	andi	$2,$17,0x1
	srl	$3,$17,1
	or	$2,$2,$3
	mtc1	$2,$f0
	cvt.s.w	$f0,$f0
	add.s	$f0,$f0,$f0
	s.s	$f0,12($4)
$L22:
	addu	$19,$19,1
	.set	noreorder
	.set	nomacro
	jal	xi
	move	$4,$17
	.set	macro
	.set	reorder

	lw	$6,%lo(gp)($20)
	addiu	$4,$21,%lo(ga) # low
	cvt.w.s $f0,$f20
	mfc1	$3,$f0
	lw	$5,124($4)
	lw	$2,20($6)
	li	$4,-512			# 0xfffffffffffffe00
	addu	$3,$3,$5
	and	$2,$2,$4
	andi	$3,$3,0x1ff
	or	$2,$2,$3
	.set	noreorder
	.set	nomacro
	bne	$19,$0,$L6
	sw	$2,20($6)
	.set	macro
	.set	reorder

$L21:
	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L20
	move	$16,$17
	.set	macro
	.set	reorder

	move	$17,$20
	li	$20,1			# 0x1
	.p2align 3
$L14:
	addu	$2,$18,$16
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L15
	move	$19,$0
	.set	macro
	.set	reorder

	li	$4,4			# 0x4
	.set	noreorder
	.set	nomacro
	jal	xj
	move	$5,$16
	.set	macro
	.set	reorder

	lw	$3,%lo(gp)($17)
	move	$4,$2
	lh	$2,0($3)
	#nop
	slt	$2,$2,17
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L15
	andi	$2,$4,0x1
	.set	macro
	.set	reorder

	move	$19,$20
	movz	$19,$0,$2
$L15:
	.set	noreorder
	.set	nomacro
	b	$L14
	mult	$16,$16,$19
	.set	macro
	.set	reorder

	.p2align 2
$L20:
	ld	$31,112($sp)
	ld	$22,96($sp)
	ld	$21,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	l.s	$f20,128($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	f1
