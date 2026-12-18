	.file	1 "label-block.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "label-block.c"
	.ent	f1
f1:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$18,32($sp)
	sd	$17,16($sp)
	move	$18,$6
	sd	$31,48($sp)
	move	$17,$4
	slt	$2,$18,4
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L3
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	mult	$4,$18,$5
	lui	$16,%hi(ga) # high
	andi	$2,$17,0x7
	addiu	$3,$16,%lo(ga) # low
	sll	$2,$2,2
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	jal	e1
	sw	$5,0($2)
	.set	macro
	.set	reorder

	addu	$7,$18,$17
	.set	noreorder
	.set	nomacro
	b	$L17
	lui	$6,%hi(gi) # high
	.set	macro
	.set	reorder

	.p2align 2
$L3:
	andi	$3,$17,0x7
	lui	$16,%hi(ga) # high
	addiu	$2,$16,%lo(ga) # low
	sll	$3,$3,2
	addu	$2,$3,$2
	.p2align 3
$L11:
	sw	$5,0($2)
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	b	$L11
	.p2align 3
$L17:
	move	$5,$6
	addiu	$2,$16,%lo(ga) # low
	lw	$4,%lo(gi)($5)
	li	$3,1			# 0x1
	sw	$7,8($2)
	.set	noreorder
	.set	nomacro
	bne	$4,$3,$L15
	slt	$2,$18,2
	.set	macro
	.set	reorder

	sw	$2,%lo(gi)($5)
$L15:
	lw	$2,%lo(gi)($6)
	#nop
	move	$3,$2
	addu	$2,$2,1
	slt	$3,$3,9
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L17
	sw	$2,%lo(gi)($6)
	.set	macro
	.set	reorder

	ld	$31,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$18,32($sp)
	sd	$16,0($sp)
	move	$18,$5
	sd	$17,16($sp)
	move	$16,$6
	sd	$31,48($sp)
	slt	$2,$18,$16
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L21
	move	$17,$4
	.set	macro
	.set	reorder

$L25:
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$18
	.set	macro
	.set	reorder

	sll	$2,$2,2
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	e1
	addu	$17,$17,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L25
	lw	$18,0($17)
	.set	macro
	.set	reorder

	lui	$2,%hi(gi) # high
	sw	$16,%lo(gi)($2)
$L21:
	addu	$2,$18,$16
	ld	$31,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$17,16($sp)
	sd	$18,32($sp)
	move	$17,$4
	sd	$16,0($sp)
	move	$18,$6
	sd	$31,80($sp)
	move	$16,$5
	sd	$20,64($sp)
	move	$4,$0
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L34
	sd	$19,48($sp)
	.set	macro
	.set	reorder

	li	$2,10			# 0xa
	.set	noreorder
	.set	nomacro
	beq	$18,$2,$L45
	lui	$19,%hi(gi) # high
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$17,$0,$L58
	move	$2,$4
	.set	macro
	.set	reorder

	.p2align 3
$L61:
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	beq	$4,$0,$L61
	.set	noreorder
	.set	nomacro
	b	$L58
	move	$2,$4
	.set	macro
	.set	reorder

	.p2align 2
$L45:
	li	$20,1			# 0x1
	.p2align 3
$L55:
	.set	noreorder
	.set	nomacro
	bne	$18,$20,$L49
	sw	$18,%lo(gi)($19)
	.set	macro
	.set	reorder

	lw	$2,0($17)
	#nop
	slt	$2,$16,$2
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L64
	move	$2,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L66
	ld	$31,80($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L49:
	lw	$2,0($17)
	#nop
	slt	$2,$16,$2
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L65
	lw	$2,%lo(gi)($19)
	.set	macro
	.set	reorder

	.p2align 3
$L53:
	.set	noreorder
	.set	nomacro
	jal	e1
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	lw	$3,0($17)
	#nop
	slt	$3,$16,$3
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L53
	move	$4,$2
	.set	macro
	.set	reorder

$L64:
	lw	$2,%lo(gi)($19)
$L65:
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L53
	slt	$2,$16,$18
	.set	macro
	.set	reorder

	bne	$2,$0,$L55
$L34:
	move	$2,$4
$L58:
	ld	$31,80($sp)
$L66:
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f3
