	.file	1 "mult-long-move.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	a1
	.text
	.ent	a1
a1:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	move	$16,$4
	li	$2,-3			# 0xfffffffffffffffd
	mult	$5,$2
	mflo	$3
	#nop
	#nop
	dsll	$3,$3,32
	dsrl	$3,$3,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	or	$4,$4,$3
	lw	$2,gi
	#nop
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	jal	__floatdidf
	sw	$2,gi
	.set	macro
	.set	reorder

	move	$4,$16
	move	$5,$2
	jal	dpadd
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a1
	.align	2
	.globl	a2
	.text
	.ent	a2
a2:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	li	$2,-3			# 0xfffffffffffffffd
	mult	$4,$2
	mflo	$3
	#nop
	#nop
	dsll	$3,$3,32
	dsrl	$3,$3,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	or	$4,$4,$3
	lw	$2,gi
	#nop
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$2,gi
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a2
	.align	2
	.globl	a3
	.text
	.ent	a3
a3:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	li	$2,-3			# 0xfffffffffffffffd
	mult	$4,$2
	mflo	$3
	#nop
	#nop
	dsll	$3,$3,32
	dsrl	$3,$3,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	.set	noreorder
	.set	nomacro
	jal	g
	or	$4,$4,$3
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a3
	.align	2
	.globl	a4
	.text
	.ent	a4
a4:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	mult	$5,$4
	mflo	$2
	#nop
	#nop
	dsll	$2,$2,32
	dsrl	$2,$2,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	or	$4,$4,$2
	lw	$2,gi
	#nop
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$2,gi
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a4
	.align	2
	.globl	a5
	.text
	.ent	a5
a5:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	multu	$5,$4
	mflo	$2
	#nop
	#nop
	dsll	$2,$2,32
	dsrl	$2,$2,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	or	$4,$4,$2
	lw	$2,gi
	#nop
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$2,gi
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a5
	.align	2
	.globl	a6
	.text
	.ent	a6
a6:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	lw	$2,gi
	#nop
	addu	$2,$2,1
	mult	$5,$4
	mflo	$4
	#nop
	.set	noreorder
	.set	nomacro
	jal	gg
	sw	$2,gi
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a6
	.align	2
	.globl	a7
	.text
	.ent	a7
a7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$5,$4
	mflo	$3
	#nop
	#nop
	dsll	$3,$3,32
	dsrl	$3,$3,32
	mfhi	$2
	#nop
	#nop
	dsll	$2,$2,32
	or	$2,$2,$3
	lw	$3,gi
	#nop
	addu	$3,$3,1
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$3,gi
	.set	macro
	.set	reorder

	.end	a7
	.align	2
	.globl	a8
	.text
	.ent	a8
a8:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	mult	$5,$4
	mflo	$2
	#nop
	#nop
	dsll	$2,$2,32
	dsrl	$2,$2,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	or	$4,$4,$2
	lw	$2,gi
	#nop
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	jal	__floatdidf
	sw	$2,gi
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a8
	.align	2
	.globl	a9
	.text
	.ent	a9
a9:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	mult	$5,$4
	mflo	$2
	#nop
	#nop
	dsll	$2,$2,32
	dsrl	$2,$2,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	or	$4,$4,$2
	lw	$2,gi
	#nop
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	jal	__floatdisf
	sw	$2,gi
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a9
	.align	2
	.globl	b1
	.text
	.ent	b1
b1:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	div	$0,$5,$4
	mflo	$5
	#nop
	.set	noreorder
	beql	$4,$0,1f
	break	7
1:
	.set	reorder
	lw	$2,gi
	#nop
	addu	$2,$2,1
	sw	$2,gi
	.set	noreorder
	.set	nomacro
	jal	litodp
	move	$4,$5
	.set	macro
	.set	reorder

	ld	$4,gd
	move	$5,$2
	jal	dpdiv
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	b1
	.align	2
	.globl	b2
	.text
	.ent	b2
b2:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	move	$16,$4
	mult	$6,$5
	mflo	$2
	#nop
	#nop
	dsll	$2,$2,32
	dsrl	$2,$2,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	or	$4,$4,$2
	lw	$2,gi
	#nop
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	jal	__floatdidf
	sw	$2,gi
	.set	macro
	.set	reorder

	move	$4,$16
	move	$5,$2
	jal	dpmul
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	b2
	.align	2
	.globl	b3
	.text
	.ent	b3
b3:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	move	$16,$4
	multu	$6,$5
	mflo	$2
	#nop
	#nop
	dsll	$2,$2,32
	dsrl	$2,$2,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	or	$4,$4,$2
	lw	$2,gi
	#nop
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	jal	__floatdidf
	sw	$2,gi
	.set	macro
	.set	reorder

	move	$4,$16
	move	$5,$2
	jal	dpmul
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	b3
	.align	2
	.globl	b4
	.text
	.ent	b4
b4:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	move	$16,$4
	lw	$2,gi
	#nop
	addu	$2,$2,1
	sw	$2,gi
	.set	noreorder
	.set	nomacro
	jal	__floatdidf
	daddu	$4,$6,$5
	.set	macro
	.set	reorder

	move	$4,$16
	move	$5,$2
	jal	dpmul
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	b4
	.align	2
	.globl	b5
	.text
	.ent	b5
b5:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	move	$16,$4
	lw	$2,gi
	#nop
	addu	$2,$2,1
	sw	$2,gi
	.set	noreorder
	.set	nomacro
	jal	__floatdidf
	daddu	$4,$6,$5
	.set	macro
	.set	reorder

	move	$4,$16
	move	$5,$2
	jal	dpmul
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	b5
	.align	2
	.globl	b6
	.text
	.ent	b6
b6:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	move	$16,$4
	.set	noreorder
	.set	nomacro
	jal	__muldi3
	move	$4,$6
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	__floatdidf
	move	$4,$2
	.set	macro
	.set	reorder

	move	$4,$16
	move	$5,$2
	jal	dpmul
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	b6
	.align	2
	.globl	b7
	.text
	.ent	b7
b7:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	move	$16,$4
	mult	$6,$5
	mflo	$2
	#nop
	#nop
	dsll	$2,$2,32
	dsrl	$2,$2,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	.set	noreorder
	.set	nomacro
	jal	__floatdidf
	or	$4,$4,$2
	.set	macro
	.set	reorder

	move	$4,$16
	move	$5,$2
	jal	dpmul
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	b7
	.align	2
	.globl	b8
	.text
	.ent	b8
b8:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	mult	$5,$4
	mflo	$2
	#nop
	#nop
	dsll	$2,$2,32
	dsrl	$2,$2,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	.set	noreorder
	.set	nomacro
	jal	__floatdidf
	or	$4,$4,$2
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	b8
	.align	2
	.globl	b9
	.text
	.ent	b9
b9:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	mult	$5,$4
	mflo	$2
	#nop
	#nop
	dsll	$2,$2,32
	dsrl	$2,$2,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	or	$4,$4,$2
	.set	noreorder
	.set	nomacro
	jal	__divdi3
	move	$5,$6
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	b9
	.align	2
	.globl	c1
	.text
	.ent	c1
c1:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	mult	$5,$4
	mflo	$2
	#nop
	#nop
	dsll	$2,$2,32
	dsrl	$2,$2,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	or	$4,$4,$2
	.set	noreorder
	.set	nomacro
	jal	__muldi3
	move	$5,$6
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	c1
	.align	2
	.globl	c2
	.text
	.ent	c2
c2:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	mult	$5,$4
	mflo	$2
	#nop
	#nop
	dsll	$2,$2,32
	dsrl	$2,$2,32
	mfhi	$4
	#nop
	#nop
	dsll	$4,$4,32
	or	$4,$4,$2
	lw	$2,gi
	#nop
	addu	$2,$2,1
	sw	$2,gi
	.set	noreorder
	.set	nomacro
	jal	__moddi3
	move	$5,$6
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	c2

	.extern	gd, 8
	.extern	gi, 4
