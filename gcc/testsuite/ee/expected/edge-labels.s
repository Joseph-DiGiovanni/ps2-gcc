	.file	1 "edge-labels.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "edge-labels.c"
	.ent	f1
f1:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$4
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	blez	$17,$L8
	move	$16,$0
	.set	macro
	.set	reorder

	.p2align 3
$L6:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,1
	slt	$2,$16,$17
	bne	$2,$0,$L6
$L8:
	ld	$31,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$31,16($sp)
	move	$16,$4
	.p2align 3
$L13:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$0,$L13
	ld	$31,16($sp)
	.set	macro
	.set	reorder

	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	move	$16,$4
	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L15
	sd	$31,16($sp)
	.set	macro
	.set	reorder

	.p2align 3
$L19:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	bne	$16,$0,$L19
$L15:
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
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
	sd	$16,0($sp)
	move	$16,$4
	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L21
	sd	$31,16($sp)
	.set	macro
	.set	reorder

	.p2align 3
$L25:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	bne	$16,$0,$L25
$L21:
	ld	$31,16($sp)
	li	$4,2			# 0x2
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	g
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	move	$16,$4
	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L27
	sd	$31,16($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	.p2align 3
$L31:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	bne	$16,$0,$L31
$L27:
	ld	$31,16($sp)
	li	$4,2			# 0x2
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	g
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f5
	.p2align 3
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	move	$16,$4
	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L33
	sd	$31,16($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	.p2align 3
$L37:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	bne	$16,$0,$L37
$L33:
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f6
	.p2align 3
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	move	$16,$4
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L44
	ld	$31,16($sp)
	.set	macro
	.set	reorder

	.p2align 3
$L43:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$0,$L43
	ld	$31,16($sp)
	.set	macro
	.set	reorder

$L44:
	li	$4,2			# 0x2
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	g
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f7
	.p2align 3
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$4
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	blez	$17,$L52
	move	$16,$0
	.set	macro
	.set	reorder

	.p2align 3
$L49:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L53
	addu	$16,$16,1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	addu	$16,$16,1
$L53:
	slt	$2,$16,$17
	bne	$2,$0,$L49
$L52:
	ld	$31,32($sp)
	move	$2,$0
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f8
	.p2align 3
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$4
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	blez	$17,$L62
	move	$16,$0
	.set	macro
	.set	reorder

	.p2align 3
$L58:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	beq	$2,$0,$L59
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L63
	addu	$16,$16,1
	.set	macro
	.set	reorder

	.p2align 2
$L59:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,5			# 0x5
	.set	macro
	.set	reorder

	addu	$16,$16,1
$L63:
	slt	$2,$16,$17
	bne	$2,$0,$L58
$L62:
	ld	$31,32($sp)
	move	$2,$0
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f9
	.p2align 3
	.globl	f10
	.ent	f10
f10:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	move	$3,$0
	sd	$17,16($sp)
	sd	$31,48($sp)
	move	$17,$4
	sd	$18,32($sp)
	.set	noreorder
	.set	nomacro
	blez	$17,$L75
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	.p2align 3
$L68:
	.set	noreorder
	.set	nomacro
	blez	$17,$L77
	move	$16,$0
	.set	macro
	.set	reorder

	addu	$18,$3,1
	.p2align 3
$L72:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,1
	slt	$2,$16,$17
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L72
	move	$3,$18
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L79
	slt	$2,$3,$17
	.set	macro
	.set	reorder

	.p2align 2
$L77:
	addu	$18,$3,1
	move	$3,$18
	slt	$2,$3,$17
$L79:
	bne	$2,$0,$L68
$L75:
	ld	$31,48($sp)
	move	$2,$0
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

	.end	f10
	.p2align 3
	.globl	f11
	.ent	f11
f11:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L82
	sd	$31,0($sp)
	.set	macro
	.set	reorder

$L83:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

$L82:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L83
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f11
	.p2align 3
	.globl	f12
	.ent	f12
f12:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L87
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L91
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L89:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	bne	$2,$0,$L89
$L87:
	ld	$31,0($sp)
$L91:
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f12
	.p2align 3
	.globl	f13
	.ent	f13
f13:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L94
	sd	$31,0($sp)
	.set	macro
	.set	reorder

$L95:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	bne	$2,$0,$L95
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,5			# 0x5
	.set	macro
	.set	reorder

	bne	$2,$0,$L95
$L94:
	ld	$31,0($sp)
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f13
	.p2align 3
	.globl	f14
	.ent	f14
f14:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L100
	sd	$31,0($sp)
	.set	macro
	.set	reorder

$L101:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

$L100:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	bne	$2,$0,$L101
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,5			# 0x5
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L100
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f14
