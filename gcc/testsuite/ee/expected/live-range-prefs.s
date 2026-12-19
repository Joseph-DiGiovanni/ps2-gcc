	.file	1 "live-range-prefs.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	f1__FsUi
	.file	2 "live-range-prefs.cc"
	.ent	f1__FsUi
f1__FsUi:
	.frame	$sp,160,$31		# vars= 0, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,160
	sll	$4,$4,16
	sd	$22,96($sp)
	lui	$2,%hi(ga) # high
	sd	$fp,128($sp)
	lui	$22,%hi(gs) # high
	sd	$23,112($sp)
	addiu	$fp,$22,%lo(gs) # low
	sd	$21,80($sp)
	sra	$23,$4,16
	sd	$20,64($sp)
	li	$21,36			# 0x24
	sd	$19,48($sp)
	addiu	$20,$2,%lo(ga) # low
	sd	$18,32($sp)
	lui	$19,%hi(si) # high
	sd	$17,16($sp)
	lui	$18,%hi(gp) # high
	sd	$16,0($sp)
	move	$17,$5
	sd	$31,144($sp)
	li	$16,-7			# 0xfffffffffffffff9
	.p2align 3
$L6:
	lw	$4,%lo(si)($19)
	addu	$2,$17,$16
	lw	$3,0($20)
	ori	$2,$2,0x100
	or	$2,$2,$4
	lw	$5,%lo(gs)($22)
	addu	$3,$3,$2
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L7
	sw	$3,0($20)
	.set	macro
	.set	reorder

	lw	$2,%lo(gp)($18)
	li	$5,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	jal	h
	lbu	$4,4($2)
	.set	macro
	.set	reorder

	#nop
	lw	$4,8($fp)
	.set	noreorder
	.set	nomacro
	jal	h
	move	$5,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L8
	or	$2,$16,$2
	.set	macro
	.set	reorder

	.p2align 2
$L7:
	ori	$2,$16,0x134
$L8:
	sll	$2,$2,16
	addu	$20,$20,8
	addu	$21,$21,-2
	.set	noreorder
	.set	nomacro
	bgez	$21,$L6
	sra	$16,$2,16
	.set	macro
	.set	reorder

	move	$16,$18
	move	$21,$17
	lw	$3,%lo(gp)($16)
	move	$20,$16
	lbu	$2,4($3)
	#nop
	sltu	$2,$2,$20
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L10
	move	$17,$19
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L18
	lbu	$2,%lo(si)($17)
	.set	macro
	.set	reorder

	.p2align 2
$L10:
	.set	noreorder
	.set	nomacro
	blez	$23,$L19
	lui	$2,%hi(ga) # high
	.set	macro
	.set	reorder

	move	$19,$23
	addiu	$18,$2,%lo(ga) # low
	.p2align 3
$L14:
	lw	$2,%lo(gp)($16)
	addu	$19,$19,-1
	lw	$5,%lo(si)($17)
	.set	noreorder
	.set	nomacro
	jal	h
	lbu	$4,4($2)
	.set	macro
	.set	reorder

	lw	$3,0($18)
	andi	$2,$2,0x00ff
	addu	$3,$3,$2
	sw	$3,0($18)
	.set	noreorder
	.set	nomacro
	bne	$19,$0,$L14
	addu	$18,$18,4
	.set	macro
	.set	reorder

$L19:
	move	$4,$20
	.set	noreorder
	.set	nomacro
	jal	h
	li	$5,4			# 0x4
	.set	macro
	.set	reorder

	move	$4,$21
	.set	noreorder
	.set	nomacro
	jal	h
	move	$5,$2
	.set	macro
	.set	reorder

$L18:
	ld	$31,144($sp)
	ld	$fp,128($sp)
	ld	$23,112($sp)
	ld	$22,96($sp)
	ld	$21,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,160
	.set	macro
	.set	reorder

	.end	f1__FsUi
	.section	.bss
si:
	.align	2
	.space	4
	.previous
