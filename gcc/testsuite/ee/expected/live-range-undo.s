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
	sd	$fp,144($sp)
	lui	$3,%hi(ga) # high
	sd	$21,96($sp)
	addiu	$3,$3,%lo(ga) # low
	sd	$19,64($sp)
	move	$21,$4
	sd	$18,48($sp)
	dsll	$fp,$5,32
	dsra	$fp,$fp,32
	sd	$31,160($sp)
	sd	$23,128($sp)
	move	$5,$21
	sd	$22,112($sp)
	sd	$20,80($sp)
	sd	$17,32($sp)
	sd	$16,16($sp)
	lw	$6,%lo(gp)($2)
	#nop
	lbu	$2,8($6)
	#nop
	andi	$2,$2,0x1f
	sll	$2,$2,2
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	jal	h
	lw	$17,0($2)
	.set	macro
	.set	reorder

	sll	$2,$2,16
	lui	$4,%hi(gi)
	sra	$19,$2,16
	subu	$18,$21,$19
	.p2align 3
$L5:
	lw	$2,%lo(gi)($4)
	#nop
	move	$3,$2
	addu	$2,$2,-1
	slt	$3,$17,$3
	sw	$2,%lo(gi)($4)
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L5
	nop
	.set	macro
	.set	reorder

	li	$2,7			# 0x7
	li	$23,3			# 0x3
	subu	$2,$2,$17
	li	$22,18			# 0x12
	sw	$2,0($sp)
	lui	$3,%hi(gs) # high
	.p2align 3
$L24:
	move	$4,$17
	addiu	$6,$3,%lo(gs) # low
	li	$5,-206			# 0xffffffffffffff32
	lui	$3,%hi(gi) # high
	move	$20,$6
	lw	$2,%lo(gi)($3)
	#nop
	addu	$2,$19,$2
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L11
	addu	$22,$22,-2
	.set	macro
	.set	reorder

	lui	$2,%hi(gp) # high
	lw	$3,%lo(gp)($2)
	#nop
	lw	$2,0($3)
	#nop
	ori	$2,$2,0x1
	div	$0,$17,$2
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
	bnel	$3,$0,$L23
	ld	$16,8($6)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L22
	lh	$4,4($20)
	.set	macro
	.set	reorder

	.p2align 2
$L11:
	lui	$2,%hi(gf) # high
	l.s	$f0,%lo(gf)($2)
	#nop
	cvt.w.s $f1,$f0
	mfc1	$2,$f1
	#nop
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L22
	lh	$4,4($20)
	.set	macro
	.set	reorder

	ld	$16,8($6)
$L23:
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
	lh	$4,4($20)
$L22:
	.set	noreorder
	.set	nomacro
	jal	h
	move	$5,$21
	.set	macro
	.set	reorder

	lw	$4,0($sp)
	#nop
	sltu	$3,$18,$4
	li	$4,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L8
	movz	$4,$0,$3
	.set	macro
	.set	reorder

	lui	$2,%hi(gp) # high
	lw	$3,%lo(gp)($2)
	#nop
	sw	$4,0($3)
	lw	$2,16($20)
	#nop
	sll	$2,$2,12
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L17
	lui	$2,%hi(gi) # high
	.set	macro
	.set	reorder

	ld	$2,8($20)
	.set	noreorder
	beql	$23,$0,1f
	break	7
1:
	.set	reorder
	andi	$2,$2,0xffff
	sll	$2,$2,23
	slt	$2,$2,0
	subu	$2,$0,$2
	div	$0,$2,$23
	mfhi	$3
	#nop
	.set	noreorder
	.set	nomacro
	b	$L21
	or	$4,$fp,$3
	.set	macro
	.set	reorder

	.p2align 2
$L17:
	lw	$4,%lo(gi)($2)
$L21:
	subu	$18,$4,$19
$L8:
	.set	noreorder
	.set	nomacro
	bgez	$22,$L24
	lui	$3,%hi(gs) # high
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
