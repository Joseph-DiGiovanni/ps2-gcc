	.file	1 "unsave-args.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	h1__Fv
	.file	2 "unsave-args.cc"
	.ent	h1__Fv
h1__Fv:
	.frame	$sp,48,$31		# vars= 32, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	move	$4,$sp
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	conv__FRC1T
	addu	$5,$sp,16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	gt__FG1T
	move	$4,$sp
	.set	macro
	.set	reorder

	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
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
	move	$4,$sp
	addu	$16,$sp,16
	sd	$31,48($sp)
	.set	noreorder
	.set	nomacro
	jal	dc__FRC1D
	move	$5,$16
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
	.frame	$sp,48,$31		# vars= 32, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	move	$4,$sp
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	conv__FRC1T
	addu	$5,$sp,16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	gt__FG1T
	move	$4,$sp
	.set	macro
	.set	reorder

	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	h3__Fv
	.p2align 3
	.globl	h4__FP1V
	.ent	h4__FP1V
h4__FP1V:
	.frame	$sp,80,$31		# vars= 64, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	move	$5,$4
	sd	$31,64($sp)
	move	$4,$sp
	lw	$2,16($sp)
	move	$6,$sp
	lw	$7,0($5)
	sw	$2,0($sp)
	lh	$2,8($7)
	lw	$3,12($7)
	#nop
	.set	noreorder
	.set	nomacro
	jal	$31,$3
	addu	$5,$5,$2
	.set	macro
	.set	reorder

	lw	$2,0($sp)
	addu	$4,$sp,48
	.set	noreorder
	.set	nomacro
	jal	gt__FG1T
	sw	$2,48($sp)
	.set	macro
	.set	reorder

	ld	$31,64($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	h4__FP1V
	.p2align 3
	.globl	h5__Fi
	.ent	h5__Fi
h5__Fi:
	.frame	$sp,80,$31		# vars= 48, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$16,48($sp)
	addu	$5,$sp,32
	addu	$16,$sp,16
	sd	$31,64($sp)
	.set	noreorder
	.set	nomacro
	jal	conv__FRC1T
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	gt__FG1T
	move	$4,$16
	.set	macro
	.set	reorder

	ld	$31,64($sp)
	ld	$16,48($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	h5__Fi
