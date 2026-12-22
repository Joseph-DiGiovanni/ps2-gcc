	.file	1 "live-range-prefs.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	f1__FsUi
	.file	2 "live-range-prefs.cc"
	.ent	f1__FsUi
f1__FsUi:
	.frame	$sp,176,$31		# vars= 16, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	sll	$4,$4,16
	subu	$sp,$sp,176
	sra	$4,$4,16
	sd	$fp,144($sp)
	sd	$22,112($sp)
	lui	$2,%hi(ga) # high
	sd	$21,96($sp)
	lui	$fp,%hi(gs) # high
	sd	$19,64($sp)
	addiu	$21,$2,%lo(ga) # low
	sd	$18,48($sp)
	lui	$19,%hi(si) # high
	sd	$17,32($sp)
	lui	$18,%hi(gp) # high
	sd	$16,16($sp)
	move	$17,$5
	sd	$31,160($sp)
	li	$16,-7			# 0xfffffffffffffff9
	sd	$23,128($sp)
	li	$22,36			# 0x24
	sd	$20,80($sp)
	sw	$4,0($sp)
	.p2align 3
$L6:
	lw	$4,%lo(si)($19)
	addu	$2,$17,$16
	lw	$3,0($21)
	ori	$2,$2,0x100
	or	$2,$2,$4
	lw	$5,%lo(gs)($fp)
	addu	$3,$3,$2
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L7
	sw	$3,0($21)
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

	lui	$3,%hi(gs) # high
	move	$5,$2
	addiu	$3,$3,%lo(gs) # low
	.set	noreorder
	.set	nomacro
	jal	h
	lw	$4,8($3)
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
	addu	$21,$21,8
	addu	$22,$22,-2
	.set	noreorder
	.set	nomacro
	bgez	$22,$L6
	sra	$16,$2,16
	.set	macro
	.set	reorder

	lw	$3,%lo(gp)($18)
	move	$23,$17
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
	#nop
	lw	$2,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	blez	$2,$L19
	move	$16,$18
	.set	macro
	.set	reorder

	lui	$2,%hi(ga) # high
	lw	$19,0($sp)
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

	move	$4,$23
	.set	noreorder
	.set	nomacro
	jal	h
	move	$5,$2
	.set	macro
	.set	reorder

$L18:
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

	.end	f1__FsUi
	.section	.bss
si:
	.align	2
	.space	4
	.previous
