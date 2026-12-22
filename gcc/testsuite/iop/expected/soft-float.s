	.file	1 "soft-float.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	add
	.ent	add
add:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__adddf3
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	add
	.align	2
	.globl	sub
	.ent	sub
sub:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 16, extra= 0
	.mask	0x80030000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sw	$17,20($sp)
	sw	$16,16($sp)
	move	$16,$4
	move	$17,$5
	sw	$31,24($sp)
	.set	noreorder
	.set	nomacro
	jal	__extendsfdf2
	move	$4,$6
	.set	macro
	.set	reorder

	move	$4,$16
	move	$5,$17
	move	$6,$2
	.set	noreorder
	.set	nomacro
	jal	__subdf3
	move	$7,$3
	.set	macro
	.set	reorder

	lw	$31,24($sp)
	lw	$17,20($sp)
	lw	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	sub
	.align	2
	.globl	mul
	.ent	mul
mul:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__mulsf3
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	mul
	.align	2
	.globl	quo
	.ent	quo
quo:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__divdf3
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	quo
	.align	2
	.globl	neg
	.ent	neg
neg:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__negdf2
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	neg
	.align	2
	.globl	negf
	.ent	negf
negf:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__negsf2
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	negf
	.align	2
	.globl	cmp
	.ent	cmp
cmp:
	.frame	$sp,40,$31		# vars= 0, regs= 6/0, args= 16, extra= 0
	.mask	0x803d0000,-4
	.fmask	0x00000000,0
	subu	$sp,$sp,40
	sw	$19,24($sp)
	sw	$18,20($sp)
	move	$18,$4
	move	$19,$5
	sw	$21,32($sp)
	sw	$20,28($sp)
	move	$20,$6
	move	$21,$7
	sw	$31,36($sp)
	.set	noreorder
	.set	nomacro
	jal	__ltdf2
	sw	$16,16($sp)
	.set	macro
	.set	reorder

	srl	$16,$2,31
	move	$4,$18
	move	$5,$19
	move	$6,$20
	.set	noreorder
	.set	nomacro
	jal	__eqdf2
	move	$7,$21
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L12
	move	$4,$18
	.set	macro
	.set	reorder

	addu	$16,$16,2
$L12:
	move	$5,$19
	move	$6,$20
	.set	noreorder
	.set	nomacro
	jal	__gedf2
	move	$7,$21
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bltz	$2,$L13
	move	$4,$18
	.set	macro
	.set	reorder

	addu	$16,$16,4
$L13:
	move	$5,$19
	move	$6,$20
	.set	noreorder
	.set	nomacro
	jal	__nedf2
	move	$7,$21
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L14
	move	$2,$16
	.set	macro
	.set	reorder

	addu	$16,$16,8
	move	$2,$16
$L14:
	lw	$31,36($sp)
	lw	$21,32($sp)
	lw	$20,28($sp)
	lw	$19,24($sp)
	lw	$18,20($sp)
	lw	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,40
	.set	macro
	.set	reorder

	.end	cmp
	.align	2
	.globl	cmpf
	.ent	cmpf
cmpf:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 16, extra= 0
	.mask	0x80070000,-4
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sw	$17,20($sp)
	move	$17,$4
	sw	$18,24($sp)
	move	$18,$5
	sw	$31,28($sp)
	.set	noreorder
	.set	nomacro
	jal	__ltsf2
	sw	$16,16($sp)
	.set	macro
	.set	reorder

	srl	$16,$2,31
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	__eqsf2
	move	$5,$18
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L20
	move	$4,$17
	.set	macro
	.set	reorder

	addu	$16,$16,2
$L20:
	.set	noreorder
	.set	nomacro
	jal	__gtsf2
	move	$5,$18
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	blez	$2,$L21
	move	$4,$17
	.set	macro
	.set	reorder

	addu	$16,$16,4
$L21:
	.set	noreorder
	.set	nomacro
	jal	__lesf2
	move	$5,$18
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgtz	$2,$L22
	move	$2,$16
	.set	macro
	.set	reorder

	addu	$16,$16,8
	move	$2,$16
$L22:
	lw	$31,28($sp)
	lw	$18,24($sp)
	lw	$17,20($sp)
	lw	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	cmpf
	.align	2
	.globl	fix
	.ent	fix
fix:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__fixdfsi
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	fix
	.align	2
	.globl	fixuns
	.ent	fixuns
fixuns:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__fixunsdfsi
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	fixuns
	.align	2
	.globl	fixf
	.ent	fixf
fixf:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__fixsfsi
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	fixf
	.align	2
	.globl	flt
	.ent	flt
flt:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__floatsidf
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	flt
	.align	2
	.globl	fltuns
	.ent	fltuns
fltuns:
	.frame	$sp,24,$31		# vars= 0, regs= 2/0, args= 16, extra= 0
	.mask	0x80010000,-4
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$16,16($sp)
	sw	$31,20($sp)
	.set	noreorder
	.set	nomacro
	jal	__floatsidf
	move	$16,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgez	$16,$L28
	move	$4,$2
	.set	macro
	.set	reorder

	li.d	$6,4.29496729600000000000e9
	.set	noreorder
	.set	nomacro
	jal	__adddf3
	move	$5,$3
	.set	macro
	.set	reorder

$L28:
	lw	$31,20($sp)
	lw	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	fltuns
	.align	2
	.globl	fltf
	.ent	fltf
fltf:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__floatsisf
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	fltf
	.align	2
	.globl	ext
	.ent	ext
ext:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__extendsfdf2
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	ext
	.align	2
	.globl	trunc_
	.ent	trunc_
trunc_:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__truncdfsf2
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	trunc_
	.align	2
	.globl	konst
	.ent	konst
konst:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.d	$2,3.14159265358979000737e0
	j	$31
	.end	konst
