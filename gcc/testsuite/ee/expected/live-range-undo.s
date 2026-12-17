	.file	1 "live-range-undo.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "live-range-undo.c"
	.ent	f1
f1:
	.frame	$sp,176,$31		# vars= 16, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,176
	lui	$2,%hi(gp) # high
	sd	$23,128($sp)
	lui	$6,%hi(ga) # high
	sd	$22,112($sp)
	addiu	$6,$6,%lo(ga) # low
	sd	$21,96($sp)
	sd	$20,80($sp)
	move	$21,$2
	sd	$19,64($sp)
	lui	$20,%hi(gs) # high
	sd	$17,32($sp)
	lui	$19,%hi(gi) # high
	sd	$16,16($sp)
	move	$17,$4
	sd	$31,160($sp)
	move	$16,$5
	sd	$fp,144($sp)
	sd	$18,48($sp)
	move	$5,$17
	lw	$3,%lo(gp)($2)
	move	$23,$17
	lbu	$2,8($3)
	#nop
	andi	$2,$2,0x1f
	sll	$2,$2,2
	addu	$2,$2,$6
	.set	noreorder
	.set	nomacro
	jal	h
	lw	$18,0($2)
	.set	macro
	.set	reorder

	sll	$2,$2,16
	move	$4,$18
	move	$5,$19
	sra	$22,$2,16
	.p2align 3
$L5:
	lw	$2,%lo(gi)($5)
	#nop
	move	$3,$2
	addu	$2,$2,-1
	slt	$3,$4,$3
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L5
	sw	$2,%lo(gi)($5)
	.set	macro
	.set	reorder

	move	$18,$4
	li	$2,7			# 0x7
	subu	$2,$2,$18
	dsll	$16,$16,32
	dsra	$16,$16,32
	sw	$2,4($sp)
	li	$2,18			# 0x12
	sw	$16,8($sp)
	sw	$2,0($sp)
	lw	$4,0($sp)
	.p2align 3
$L23:
	addiu	$fp,$20,%lo(gs) # low
	lw	$2,%lo(gi)($19)
	lui	$3,%hi(gf) # high
	addu	$4,$4,-2
	addu	$2,$22,$2
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L11
	sw	$4,0($sp)
	.set	macro
	.set	reorder

	lw	$3,%lo(gp)($21)
	#nop
	lw	$2,0($3)
	#nop
	ori	$2,$2,0x1
	div	$0,$18,$2
	.set	noreorder
	beql	$2,$0,1f
	break	7
1:
	.set	reorder
	mflo	$3
	#nop
	#nop
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L22
	addiu	$2,$20,%lo(gs) # low
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L21
	lh	$4,4($fp)
	.set	macro
	.set	reorder

	.p2align 2
$L11:
	.set	noreorder
	.set	nomacro
	jal	fptosi
	l.s	$f12,%lo(gf)($3)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L10
	addiu	$2,$20,%lo(gs) # low
	.set	macro
	.set	reorder

$L22:
	move	$4,$18
	ld	$16,8($2)
	li	$5,-206			# 0xffffffffffffff32
	li	$2,-1			# 0xffffffffffffffff
	andi	$16,$16,0xffff
	sll	$16,$16,23
	slt	$16,$16,0
	subu	$16,$0,$16
	slt	$3,$2,$16
	move	$2,$0
	movn	$2,$16,$3
	sll	$2,$2,3
	subu	$16,$16,$2
	.set	noreorder
	.set	nomacro
	jal	h
	xori	$16,$16,0x4
	.set	macro
	.set	reorder

	lui	$3,%hi(gp) # high
	li	$5,305397760			# 0x12340000
	ori	$5,$5,0x2987
	lw	$6,%lo(gp)($3)
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	k
	addu	$5,$2,$5
	.set	macro
	.set	reorder

	lui	$4,%hi(gp) # high
	lw	$3,%lo(gp)($4)
	#nop
	sd	$2,16($3)
$L10:
	lh	$4,4($fp)
$L21:
	.set	noreorder
	.set	nomacro
	jal	h
	move	$5,$23
	.set	macro
	.set	reorder

	lw	$6,4($sp)
	subu	$3,$17,$22
	li	$4,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L8
	sltu	$5,$3,$6
	.set	macro
	.set	reorder

	lw	$3,%lo(gp)($21)
	movz	$4,$0,$5
	sw	$4,0($3)
	lw	$2,16($fp)
	#nop
	sll	$2,$2,12
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L17
	li	$3,3			# 0x3
	.set	macro
	.set	reorder

	ld	$2,8($fp)
	.set	noreorder
	beql	$3,$0,1f
	break	7
1:
	.set	reorder
	andi	$2,$2,0xffff
	sll	$2,$2,23
	slt	$2,$2,0
	subu	$2,$0,$2
	div	$0,$2,$3
	lw	$2,8($sp)
	mfhi	$3
	#nop
	.set	noreorder
	.set	nomacro
	b	$L8
	or	$17,$2,$3
	.set	macro
	.set	reorder

	.p2align 2
$L17:
	lw	$17,%lo(gi)($19)
$L8:
	lw	$3,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	bgez	$3,$L23
	lw	$4,0($sp)
	.set	macro
	.set	reorder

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
