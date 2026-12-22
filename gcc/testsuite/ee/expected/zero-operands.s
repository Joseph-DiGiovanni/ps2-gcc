	.file	1 "zero-operands.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f0
	.ent	f0
f0:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L8
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L5:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L5
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L8:
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f0
	.size	f0, .-f0
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L16
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L13:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L13
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L16:
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L24
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L21:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L21
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L24:
	dli	$2,0x5		# 5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L32
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L29:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L29
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L32:
	li	$2,5			# 0x5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L40
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L37:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L37
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L40:
	li	$2,-5			# 0xfffffffffffffffb
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L48
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L45:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L45
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L48:
	dli	$2,0xfffffffffffffffb		# -5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L56
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L53:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L53
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L56:
	dli	$2,0x5		# 5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
	.align	2
	.p2align 3,,7
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L64
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L61:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L61
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L64:
	li	$2,5			# 0x5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
	.align	2
	.p2align 3,,7
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L72
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L69:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L69
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L72:
	li	$2,5			# 0x5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f8
	.size	f8, .-f8
	.align	2
	.p2align 3,,7
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L80
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L77:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L77
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L80:
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f9
	.size	f9, .-f9
	.align	2
	.p2align 3,,7
	.globl	f10
	.ent	f10
f10:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$31,16($sp)
	li	$16,5			# 0x5
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L87
	move	$17,$0
	.set	macro
	.set	reorder

$L85:
	jal	g
	bne	$2,$0,$L85
$L87:
	div	$0,$17,$16
	.set	noreorder
	beql	$16,$0,1f
	break	7
1:
	.set	reorder
	ld	$31,16($sp)
	ld	$16,0($sp)
	mflo	$2
	ld	$17,8($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f10
	.size	f10, .-f10
	.align	2
	.p2align 3,,7
	.globl	f11
	.ent	f11
f11:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L95
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L92:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L92
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L95:
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f11
	.size	f11, .-f11
	.align	2
	.p2align 3,,7
	.globl	f12
	.ent	f12
f12:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L103
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L100:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L100
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L103:
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f12
	.size	f12, .-f12
	.align	2
	.p2align 3,,7
	.globl	f13
	.ent	f13
f13:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L111
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L108:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L108
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L111:
	li	$2,5			# 0x5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f13
	.size	f13, .-f13
	.align	2
	.p2align 3,,7
	.globl	f14
	.ent	f14
f14:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L119
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L116:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L116
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L119:
	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f14
	.size	f14, .-f14
	.align	2
	.p2align 3,,7
	.globl	f15
	.ent	f15
f15:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L127
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L124:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L124
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L127:
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f15
	.size	f15, .-f15
	.align	2
	.p2align 3,,7
	.globl	f16
	.ent	f16
f16:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L135
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L132:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L132
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L135:
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f16
	.size	f16, .-f16
	.align	2
	.p2align 3,,7
	.globl	f17
	.ent	f17
f17:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L143
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L140:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L140
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L143:
	li	$2,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f17
	.size	f17, .-f17
	.align	2
	.p2align 3,,7
	.globl	f18
	.ent	f18
f18:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L151
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L148:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L148
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L151:
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f18
	.size	f18, .-f18
	.align	2
	.p2align 3,,7
	.globl	f19
	.ent	f19
f19:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L159
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L156:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L156
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L159:
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f19
	.size	f19, .-f19
	.align	2
	.p2align 3,,7
	.globl	f20
	.ent	f20
f20:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L167
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L164:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L164
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L167:
	move	$2,$0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f20
	.size	f20, .-f20
	.align	2
	.p2align 3,,7
	.globl	f21
	.ent	f21
f21:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L175
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L172:
	jal	g
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L172
	ld	$31,0($sp)
	.set	macro
	.set	reorder

$L175:
	dli	$2,0x1		# 1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f21
	.size	f21, .-f21
	.align	2
	.p2align 3,,7
	.globl	f22
	.ent	f22
f22:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L184
	move	$2,$4
	.set	macro
	.set	reorder

$L180:
	jal	g
	bne	$2,$0,$L180
$L184:
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f22
	.size	f22, .-f22
	.align	2
	.p2align 3,,7
	.globl	f23
	.ent	f23
f23:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L191
	move	$2,$4
	.set	macro
	.set	reorder

$L189:
	jal	g
	bne	$2,$0,$L189
$L191:
	ld	$31,0($sp)
	nor	$2,$0,$2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f23
	.size	f23, .-f23
