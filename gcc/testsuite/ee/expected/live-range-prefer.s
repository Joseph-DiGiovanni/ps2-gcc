	.file	1 "live-range-prefer.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "live-range-prefer.c"
	.ent	f1
f1:
	.frame	$sp,176,$31		# vars= 16, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,176
	sll	$4,$4,24
	sd	$20,80($sp)
	sd	$19,64($sp)
	sra	$20,$4,24
	move	$19,$5
	sd	$16,16($sp)
	addu	$16,$20,$19
	sd	$22,112($sp)
	subu	$16,$0,$16
	sd	$21,96($sp)
	sd	$17,32($sp)
	move	$4,$0
	sd	$31,160($sp)
	slt	$22,$22,6
	sd	$fp,144($sp)
	lui	$17,%hi(gp) # high
	sd	$23,128($sp)
	move	$21,$17
	.set	noreorder
	.set	nomacro
	jal	xi
	sd	$18,48($sp)
	.set	macro
	.set	reorder

	move	$4,$16
	move	$5,$2
	.set	noreorder
	.set	nomacro
	jal	xj
	sw	$22,0($sp)
	.set	macro
	.set	reorder

	lw	$5,%lo(gp)($17)
	.set	noreorder
	.set	nomacro
	jal	xj
	move	$4,$20
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L19
	lui	$2,%hi(ga) # high
	.set	macro
	.set	reorder

	move	$19,$21
	lui	$fp,%hi(gi) # high
	addiu	$23,$2,%lo(ga) # low
	li	$22,-512			# 0xfffffffffffffe00
	.p2align 3
$L21:
	lw	$2,%lo(gi)($fp)
	#nop
	srl	$17,$2,31
	.set	noreorder
	.set	nomacro
	bltz	$17,$L8
	lw	$4,%lo(gp)($19)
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
	addu	$18,$18,1
	.set	noreorder
	.set	nomacro
	jal	xi
	move	$4,$17
	.set	macro
	.set	reorder

	mtc1	$20,$f12
	cvt.s.w	$f12,$f12
	.set	noreorder
	.set	nomacro
	jal	fptosi
	lw	$16,%lo(gp)($19)
	.set	macro
	.set	reorder

	lw	$4,124($23)
	lw	$3,20($16)
	addu	$2,$2,$4
	andi	$2,$2,0x1ff
	and	$3,$3,$22
	or	$3,$3,$2
	.set	noreorder
	.set	nomacro
	bne	$18,$0,$L21
	sw	$3,20($16)
	.set	macro
	.set	reorder

	move	$21,$19
	move	$19,$17
$L19:
	lw	$2,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L20
	move	$16,$19
	.set	macro
	.set	reorder

	li	$18,1			# 0x1
	move	$19,$21
	.p2align 3
$L14:
	addu	$2,$20,$16
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L15
	move	$17,$0
	.set	macro
	.set	reorder

	li	$4,4			# 0x4
	.set	noreorder
	.set	nomacro
	jal	xj
	move	$5,$16
	.set	macro
	.set	reorder

	lw	$3,%lo(gp)($19)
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

	move	$17,$18
	movz	$17,$0,$2
$L15:
	.set	noreorder
	.set	nomacro
	b	$L14
	mult	$16,$16,$17
	.set	macro
	.set	reorder

	.p2align 2
$L20:
	ld	$31,160($sp)
	ld	$fp,144($sp)
	ld	$23,128($sp)
	ld	$22,112($sp)
	ld	$21,96($sp)
	ld	$20,80($sp)
	ld	$19,64($sp)
	ld	$18,48($sp)
	ld	$17,32($sp)
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,176
	.set	macro
	.set	reorder

	.end	f1
