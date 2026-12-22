	.file	1 "optimize-comparisons.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "optimize-comparisons.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$2,$4,$5
	xor	$6,$6,$7
	or	$2,$2,$6
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$2,$4,$5
	xor	$6,$6,$7
	or	$2,$2,$6
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$0,$2
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$4,$5,$L6
	move	$2,$0
	.set	macro
	.set	reorder

	bne	$6,$7,$L7
$L6:
	li	$2,1			# 0x1
$L7:
	j	$31
	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	or	$2,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xori	$2,$4,0x5
	or	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	f5
	.p2align 3
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	andi	$2,$4,0x7
	addu	$5,$5,1
	xor	$4,$4,$5
	xor	$6,$6,$2
	or	$4,$4,$6
	bne	$4,$0,$L12
	.set	noreorder
	.set	nomacro
	j	h
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	.p2align 2
$L12:
	j	$31
	.end	f6
	.p2align 3
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	or	$2,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	srl	$2,$2,31
	.set	macro
	.set	reorder

	.end	f7
	.p2align 3
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	and	$2,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	srl	$2,$2,31
	.set	macro
	.set	reorder

	.end	f8
	.p2align 3
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	nor	$2,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	srl	$2,$2,31
	.set	macro
	.set	reorder

	.end	f9
	.p2align 3
	.globl	g1
	.ent	g1
g1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	and	$2,$4,$5
	nor	$2,$0,$2
	.set	noreorder
	.set	nomacro
	j	$31
	srl	$2,$2,31
	.set	macro
	.set	reorder

	.end	g1
	.p2align 3
	.globl	g2
	.ent	g2
g2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bgez	$4,$L19
	move	$2,$0
	.set	macro
	.set	reorder

	slt	$2,$5,0
	xori	$2,$2,0x1
$L19:
	j	$31
	.end	g2
	.p2align 3
	.globl	g3
	.ent	g3
g3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$7,$7,16
	andi	$2,$6,0xffff
	sll	$4,$4,16
	sra	$7,$7,16
	sll	$5,$5,16
	.set	noreorder
	.set	nomacro
	bne	$4,$5,$L21
	move	$6,$0
	.set	macro
	.set	reorder

	xor	$2,$2,$7
	sltu	$6,$2,1
$L21:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	g3
	.p2align 3
	.globl	g4
	.ent	g4
g4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bne	$4,$5,$L24
	move	$2,$0
	.set	macro
	.set	reorder

	xor	$2,$6,$7
	sltu	$2,$2,1
$L24:
	j	$31
	.end	g4
	.p2align 3
	.globl	g5
	.ent	g5
g5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bne	$4,$5,$L26
	move	$3,$0
	.set	macro
	.set	reorder

	xor	$2,$6,$7
	li	$3,1			# 0x1
	movn	$3,$0,$2
$L26:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	g5
	.p2align 3
	.globl	g6
	.ent	g6
g6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bne	$4,$5,$L29
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$2,0($6)
	#nop
	xori	$2,$2,0x3
	sltu	$2,$2,1
$L29:
	j	$31
	.end	g6
	.p2align 3
	.globl	g7
	.ent	g7
g7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bne	$4,$5,$L32
	move	$2,$0
	.set	macro
	.set	reorder

	mult	$2,$4,$7
	xor	$2,$6,$2
	sltu	$2,$2,1
$L32:
	j	$31
	.end	g7
	.p2align 3
	.globl	g8
	.ent	g8
g8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$2,$4,$5
	xor	$6,$6,$7
	or	$2,$2,$6
	xor	$8,$8,$9
	or	$2,$2,$8
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	g8
	.p2align 3
	.globl	g9
	.ent	g9
g9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$2,$5,$L35
	move	$3,$0
	.set	macro
	.set	reorder

	lui	$3,%hi(gs) # high
	lw	$2,%lo(gs)($3)
	#nop
	xori	$2,$2,0x2
	sltu	$3,$2,1
$L35:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	g9
	.p2align 3
	.globl	h1
	.ent	h1
h1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$2,$4,$5
	xor	$6,$6,$7
	or	$2,$2,$6
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	h1
	.p2align 3
	.globl	h2
	.ent	h2
h2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.eq.s	$f12,$f13
	#nop
	.set	noreorder
	.set	nomacro
	bc1f	$L39
	move	$2,$0
	.set	macro
	.set	reorder

	xor	$2,$4,$5
	sltu	$2,$2,1
$L39:
	j	$31
	.end	h2
	.p2align 3
	.globl	h3
	.ent	h3
h3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$2,$4,$5
	xor	$6,$6,$7
	or	$2,$2,$6
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	h3
	.p2align 3
	.globl	h4
	.ent	h4
h4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bne	$4,$5,$L43
	move	$2,$0
	.set	macro
	.set	reorder

	xor	$2,$6,$7
	sltu	$2,$2,1
$L43:
	j	$31
	.end	h4
	.p2align 3
	.globl	h5
	.ent	h5
h5:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	bltz	$4,$L46
	move	$16,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	h
	move	$4,$5
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgez	$2,$L47
	move	$2,$16
	.set	macro
	.set	reorder

$L46:
	li	$16,1			# 0x1
	move	$2,$16
$L47:
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	h5

	.comm	ga,4,4

	.comm	gs,8,8
