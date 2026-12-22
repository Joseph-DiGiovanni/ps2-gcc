	.file	1 "unsave-args.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	h1__Fv
	.file	2 "unsave-args.cc"
	.ent	h1__Fv
h1__Fv:
	.frame	$sp,64,$31		# vars= 32, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$16,32($sp)
	addu	$16,$sp,16
	sd	$31,48($sp)
	.set	noreorder
	.set	nomacro
	jal	ft__Fv
	move	$4,$16
	.set	macro
	.set	reorder

	move	$5,$16
	.set	noreorder
	.set	nomacro
	jal	conv__FRC1T
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	gt__FG1T
	move	$4,$sp
	.set	macro
	.set	reorder

	ld	$31,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	h1__Fv
	.p2align 3
	.globl	h2__Fv
	.ent	h2__Fv
h2__Fv:
	.frame	$sp,64,$31		# vars= 32, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$16,32($sp)
	addu	$16,$sp,16
	sd	$31,48($sp)
	.set	noreorder
	.set	nomacro
	jal	fd__Fv
	move	$4,$16
	.set	macro
	.set	reorder

	move	$5,$16
	.set	noreorder
	.set	nomacro
	jal	dc__FRC1D
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	gd__FG1D
	move	$4,$sp
	.set	macro
	.set	reorder

	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	_$_1D
	li	$5,2			# 0x2
	.set	macro
	.set	reorder

	ld	$31,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	h2__Fv
	.p2align 3
	.globl	h3__Fv
	.ent	h3__Fv
h3__Fv:
	.frame	$sp,64,$31		# vars= 32, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$16,32($sp)
	addu	$16,$sp,16
	sd	$31,48($sp)
	.set	noreorder
	.set	nomacro
	jal	__1T
	move	$4,$16
	.set	macro
	.set	reorder

	move	$5,$16
	.set	noreorder
	.set	nomacro
	jal	conv__FRC1T
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	gt__FG1T
	move	$4,$sp
	.set	macro
	.set	reorder

	ld	$31,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	h3__Fv
	.p2align 3
	.globl	h4__FP1V
	.ent	h4__FP1V
h4__FP1V:
	.frame	$sp,160,$31		# vars= 80, regs= 10/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,160
	sd	$19,128($sp)
	sd	$16,80($sp)
	addu	$19,$sp,48
	move	$16,$4
	sd	$18,112($sp)
	sd	$17,96($sp)
	addu	$18,$sp,16
	addu	$17,$sp,32
	sd	$31,144($sp)
	.set	noreorder
	.set	nomacro
	jal	ft__Fv
	move	$4,$19
	.set	macro
	.set	reorder

	lw	$2,48($sp)
	move	$4,$17
	lw	$3,0($16)
	addu	$6,$sp,64
	sw	$2,64($sp)
	lh	$5,8($3)
	lw	$2,12($3)
	#nop
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	addu	$5,$16,$5
	.set	macro
	.set	reorder

	move	$4,$18
	.set	noreorder
	.set	nomacro
	jal	conv__FRC1T
	move	$5,$17
	.set	macro
	.set	reorder

	lw	$2,16($sp)
	move	$4,$sp
	lw	$3,0($16)
	move	$6,$sp
	sw	$2,0($sp)
	lh	$5,8($3)
	lw	$2,12($3)
	#nop
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	addu	$5,$16,$5
	.set	macro
	.set	reorder

	lw	$3,0($sp)
	move	$4,$19
	.set	noreorder
	.set	nomacro
	jal	gt__FG1T
	sw	$3,48($sp)
	.set	macro
	.set	reorder

	ld	$31,144($sp)
	ld	$19,128($sp)
	ld	$18,112($sp)
	ld	$17,96($sp)
	ld	$16,80($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,160
	.set	macro
	.set	reorder

	.end	h4__FP1V
	.p2align 3
	.globl	h5__Fi
	.ent	h5__Fi
h5__Fi:
	.frame	$sp,96,$31		# vars= 48, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$16,48($sp)
	move	$16,$4
	sd	$17,64($sp)
	addu	$17,$sp,16
	sd	$31,80($sp)
	.set	noreorder
	.set	nomacro
	jal	__1T
	move	$4,$sp
	.set	macro
	.set	reorder

	sw	$16,32($sp)
	move	$4,$17
	sw	$16,0($sp)
	.set	noreorder
	.set	nomacro
	jal	conv__FRC1T
	addu	$5,$sp,32
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	gt__FG1T
	move	$4,$17
	.set	macro
	.set	reorder

	ld	$31,80($sp)
	ld	$17,64($sp)
	ld	$16,48($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	h5__Fi
