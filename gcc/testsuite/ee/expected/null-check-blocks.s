	.file	1 "null-check-blocks.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "null-check-blocks.c"
	.ent	f1
f1:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	li	$2,3			# 0x3
	sd	$16,0($sp)
	sd	$31,16($sp)
	move	$16,$5
	.set	noreorder
	.set	nomacro
	bgtz	$16,$L4
	sw	$2,0($4)
	.set	macro
	.set	reorder

	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	e2
	li	$5,3			# 0x3
	.set	macro
	.set	reorder

	lui	$4,%hi(gi) # high
	.set	noreorder
	.set	nomacro
	b	$L6
	li	$3,4			# 0x4
	.set	macro
	.set	reorder

	.p2align 2
$L4:
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$16
	.set	macro
	.set	reorder

	lui	$4,%hi(gi) # high
	li	$3,2			# 0x2
$L6:
	sw	$3,%lo(gi)($4)
	addu	$2,$2,$16
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,80,$31		# vars= 0, regs= 10/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$19,48($sp)
	sd	$18,32($sp)
	li	$19,4			# 0x4
	sd	$16,0($sp)
	li	$18,-1			# 0xffffffffffffffff
	sd	$31,64($sp)
	move	$16,$5
	sd	$17,16($sp)
	lw	$17,0($4)
	slt	$2,$16,4
	.p2align 3
$L19:
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L12
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	e2
	li	$5,3			# 0x3
	.set	macro
	.set	reorder

	subu	$17,$17,$2
	.set	noreorder
	.set	nomacro
	beq	$17,$19,$L18
	addu	$2,$17,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L17
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	.p2align 2
$L12:
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$17,$17,$2
	addu	$16,$16,-1
$L17:
	.set	noreorder
	.set	nomacro
	bne	$16,$18,$L19
	slt	$2,$16,4
	.set	macro
	.set	reorder

	addu	$2,$17,$16
$L18:
	li	$4,3			# 0x3
	lui	$3,%hi(gi) # high
	ld	$31,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	sw	$4,%lo(gi)($3)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,80,$31		# vars= 0, regs= 10/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	li	$2,3			# 0x3
	sd	$18,32($sp)
	sd	$17,16($sp)
	move	$18,$5
	sd	$16,0($sp)
	li	$17,1			# 0x1
	sd	$31,64($sp)
	move	$16,$6
	sd	$19,48($sp)
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L22
	sw	$2,0($4)
	.set	macro
	.set	reorder

	li	$2,10			# 0xa
	.set	noreorder
	.set	nomacro
	beq	$18,$2,$L23
	lui	$2,%hi(gi) # high
	.set	macro
	.set	reorder

	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	e1
	sw	$16,%lo(gi)($2)
	.set	macro
	.set	reorder

	li	$16,3			# 0x3
	.set	noreorder
	.set	nomacro
	b	$L21
	move	$17,$2
	.set	macro
	.set	reorder

	.p2align 2
$L22:
	.set	noreorder
	.set	nomacro
	b	$L21
	move	$17,$16
	.set	macro
	.set	reorder

	.p2align 2
$L23:
	lui	$2,%hi(gj) # high
	addu	$16,$16,1
	sw	$16,%lo(gj)($2)
$L21:
	.set	noreorder
	.set	nomacro
	jal	e1
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	xor	$2,$2,$16
	addu	$3,$17,2
	movn	$17,$3,$2
	addu	$16,$16,-1
	li	$2,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	beq	$16,$2,$L32
	li	$19,-1			# 0xffffffffffffffff
	.set	macro
	.set	reorder

	.p2align 3
$L30:
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	e2
	move	$5,$16
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$19,$L30
	addu	$17,$17,$2
	.set	macro
	.set	reorder

$L32:
	addu	$2,$17,$18
	ld	$31,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	li	$2,2			# 0x2
	sd	$31,16($sp)
	sd	$16,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$5,$2,$L37
	lw	$16,0($4)
	.set	macro
	.set	reorder

	slt	$2,$5,3
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L45
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	beq	$5,$2,$L37
	b	$L42
	.p2align 2
$L45:
	li	$2,9			# 0x9
	beq	$5,$2,$L39
	b	$L42
	.p2align 2
$L37:
	.set	noreorder
	.set	nomacro
	jal	e1
	li	$4,5			# 0x5
	.set	macro
	.set	reorder

	move	$16,$2
	.set	noreorder
	.set	nomacro
	b	$L34
	lui	$3,%hi(gi) # high
	.set	macro
	.set	reorder

	.p2align 2
$L39:
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L42
	lui	$3,%hi(gi) # high
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L34
	li	$16,9			# 0x9
	.set	macro
	.set	reorder

	.p2align 2
$L42:
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$16
	.set	macro
	.set	reorder

	lui	$3,%hi(gi) # high
	sw	$2,%lo(gi)($3)
$L34:
	lw	$2,%lo(gi)($3)
	ld	$31,16($sp)
	addu	$2,$16,$2
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f4
