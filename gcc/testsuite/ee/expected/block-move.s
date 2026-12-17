	.file	1 "block-move.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f8
	.file	2 "block-move.c"
	.ent	f8
f8:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	li	$2,1			# 0x1
	sd	$16,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	bne	$4,$2,$L3
	move	$16,$6
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L5
	lui	$2,%hi(s) # high
	.set	macro
	.set	reorder

	lw	$3,%lo(s)($2)
	.set	noreorder
	.set	nomacro
	b	$L5
	sw	$4,8($3)
	.set	macro
	.set	reorder

	.p2align 2
$L3:
	.set	noreorder
	.set	nomacro
	jal	r
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	lui	$3,%hi(s) # high
	move	$4,$16
	lw	$6,%lo(s)($3)
	li	$5,2			# 0x2
	ld	$31,16($sp)
	ld	$16,0($sp)
	sw	$2,0($6)
	.set	noreorder
	.set	nomacro
	j	m
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.p2align 2
$L5:
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	m
	move	$5,$0
	.set	macro
	.set	reorder

	lw	$2,0($16)
	ld	$31,16($sp)
	sw	$2,16($16)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f8
	.p2align 3
	.globl	g1
	.ent	g1
g1:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	li	$2,1			# 0x1
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$5
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	bne	$4,$2,$L8
	move	$16,$6
	.set	macro
	.set	reorder

	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	m
	move	$5,$0
	.set	macro
	.set	reorder

	lw	$2,0($16)
	li	$4,2			# 0x2
	.set	noreorder
	.set	nomacro
	jal	r
	sw	$2,16($16)
	.set	macro
	.set	reorder

	lui	$3,%hi(s) # high
	move	$4,$3
	lw	$3,%lo(s)($3)
	.set	noreorder
	.set	nomacro
	beq	$17,$0,$L10
	sw	$2,4($3)
	.set	macro
	.set	reorder

	li	$2,7			# 0x7
	.set	noreorder
	.set	nomacro
	b	$L10
	sw	$2,8($3)
	.set	macro
	.set	reorder

	.p2align 2
$L8:
	.set	noreorder
	.set	nomacro
	jal	r
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	lui	$3,%hi(s) # high
	lw	$4,%lo(s)($3)
	.set	noreorder
	.set	nomacro
	jal	abort
	sw	$2,0($4)
	.set	macro
	.set	reorder

	.p2align 2
$L10:
	lw	$3,%lo(s)($4)
	li	$2,9			# 0x9
	ld	$31,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	sw	$2,12($3)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	g1
	.p2align 3
	.globl	g3
	.ent	g3
g3:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L18
	move	$16,$6
	.set	macro
	.set	reorder

	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	bne	$4,$2,$L16
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	m
	move	$5,$0
	.set	macro
	.set	reorder

	lw	$2,0($16)
	li	$4,2			# 0x2
	.set	noreorder
	.set	nomacro
	jal	r
	sw	$2,16($16)
	.set	macro
	.set	reorder

	lui	$3,%hi(s) # high
	lw	$4,%lo(s)($3)
	.set	noreorder
	.set	nomacro
	b	$L15
	sw	$2,4($4)
	.set	macro
	.set	reorder

	.p2align 2
$L16:
	.set	noreorder
	.set	nomacro
	jal	r
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	lui	$3,%hi(s) # high
	lw	$4,%lo(s)($3)
	.set	noreorder
	.set	nomacro
	jal	abort
	sw	$2,0($4)
	.set	macro
	.set	reorder

	.p2align 2
$L18:
	lui	$3,%hi(s) # high
$L15:
	lw	$3,%lo(s)($3)
	li	$2,9			# 0x9
	ld	$31,16($sp)
	ld	$16,0($sp)
	sw	$2,12($3)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	g3
	.p2align 3
	.globl	r1
	.ent	r1
r1:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	r
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	li	$3,1			# 0x1
	.set	noreorder
	.set	nomacro
	bne	$2,$3,$L20
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	foo
	li	$16,3			# 0x3
	.set	macro
	.set	reorder

	lui	$2,%hi(h) # high
	li	$4,3			# 0x3
	.set	noreorder
	.set	nomacro
	jal	r
	sw	$16,%lo(h)($2)
	.set	macro
	.set	reorder

	bne	$2,$16,$L22
	b	$L23
	.p2align 2
$L20:
	jal	abort
	.p2align 2
$L22:
	jal	abort
	.p2align 2
$L23:
	.set	noreorder
	.set	nomacro
	jal	foo
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	move	$4,$0
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	exit
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	r1
	.p2align 3
	.globl	r3
	.ent	r3
r3:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$20,64($sp)
	sd	$19,48($sp)
	li	$20,1			# 0x1
	sd	$18,32($sp)
	li	$19,4			# 0x4
	sd	$17,16($sp)
	move	$18,$4
	sd	$16,0($sp)
	lui	$17,%hi(h) # high
	sd	$31,80($sp)
	li	$16,3			# 0x3
	.p2align 3
$L26:
	.set	noreorder
	.set	nomacro
	jal	r
	move	$4,$18
	.set	macro
	.set	reorder

	bne	$2,$20,$L29
	.set	noreorder
	.set	nomacro
	jal	foo
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	sw	$16,%lo(h)($17)
	.set	noreorder
	.set	nomacro
	jal	r
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	bne	$2,$16,$L31
	b	$L32
	.p2align 2
$L29:
	jal	abort
	.p2align 2
$L31:
	jal	abort
	.p2align 2
$L32:
	.set	noreorder
	.set	nomacro
	jal	foo
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L26
	sw	$19,%lo(h)($17)
	.set	macro
	.set	reorder

	.end	r3
	.p2align 3
	.globl	r6
	.ent	r6
r6:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$17,16($sp)
	move	$17,$4
	sd	$31,48($sp)
	sd	$18,32($sp)
	.set	noreorder
	.set	nomacro
	jal	r
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	li	$3,1			# 0x1
	.set	noreorder
	.set	nomacro
	bne	$2,$3,$L35
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	foo
	li	$16,3			# 0x3
	.set	macro
	.set	reorder

	lui	$18,%hi(h) # high
	sw	$16,%lo(h)($18)
	.set	noreorder
	.set	nomacro
	jal	r
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	bne	$2,$16,$L37
	.set	noreorder
	.set	nomacro
	jal	foo
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	li	$2,4			# 0x4
	li	$3,5			# 0x5
	.set	noreorder
	.set	nomacro
	bne	$17,$3,$L39
	sw	$2,%lo(h)($18)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	foo
	li	$4,5			# 0x5
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L46
	ld	$31,48($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L35:
	#nop
	jal	abort
	.p2align 2
$L37:
	jal	abort
	.p2align 2
$L39:
	ld	$31,48($sp)
$L46:
	li	$4,6			# 0x6
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	foo
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	r6
	.p2align 3
	.globl	r7
	.ent	r7
r7:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$31,48($sp)
	sd	$18,32($sp)
	sd	$17,16($sp)
	.set	noreorder
	.set	nomacro
	jal	r
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	li	$3,1			# 0x1
	.set	noreorder
	.set	nomacro
	bne	$2,$3,$L48
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	foo
	lui	$17,%hi(h) # high
	.set	macro
	.set	reorder

	li	$16,3			# 0x3
	move	$18,$17
	li	$4,3			# 0x3
	.set	noreorder
	.set	nomacro
	jal	r
	sw	$16,%lo(h)($17)
	.set	macro
	.set	reorder

	bne	$2,$16,$L50
	.set	noreorder
	.set	nomacro
	jal	foo
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L57
	li	$2,4			# 0x4
	.set	macro
	.set	reorder

	.p2align 2
$L48:
	jal	abort
	.p2align 2
$L50:
	jal	abort
	.p2align 3
$L54:
$L57:
	sw	$2,%lo(h)($18)
	.set	noreorder
	.set	nomacro
	jal	r
	lw	$4,%lo(h)($18)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L54
	li	$2,8			# 0x8
	.set	macro
	.set	reorder

	ld	$31,48($sp)
	li	$4,6			# 0x6
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	foo
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	r7

	.comm	s,4,4

	.comm	h,4,4
