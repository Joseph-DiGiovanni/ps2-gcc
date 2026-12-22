	.file	1 "long-long.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	add
	.ent	add
add:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$2,$4,$6
	sltu	$8,$2,$6
	addu	$3,$5,$7
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$3,$3,$8
	.set	macro
	.set	reorder

	.end	add
	.align	2
	.globl	mul
	.ent	mul
mul:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	multu	$4,$6
	mfhi	$3
	mflo	$2
	#nop
	#nop
	mult	$4,$7
	mflo	$9
	#nop
	#nop
	mult	$6,$5
	addu	$3,$3,$9
	mflo	$4
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$3,$3,$4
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
	.set	noreorder
	.set	nomacro
	jal	__divdi3
	sra	$7,$6,31
	.set	macro
	.set	reorder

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
	.globl	rem
	.ent	rem
rem:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__umoddi3
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	rem
	.align	2
	.globl	shl
	.ent	shl
shl:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$7,$6,26
	bgez	$7,1f
	sll	$3,$4,$6
	.set	noreorder
	b	3f
	move	$2,$0
	.set	reorder

1:
	.set	noreorder
	beq	$7,$0,2f
	sll	$3,$5,$6
	.set	reorder

	subu	$7,$0,$6
	srl	$7,$4,$7
	or	$3,$3,$7
2:
	sll	$2,$4,$6
3:
	j	$31
	.end	shl
	.align	2
	.globl	sar
	.ent	sar
sar:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sra	$2,$5,3
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$3,$5,31
	.set	macro
	.set	reorder

	.end	sar
	.align	2
	.globl	cmp
	.ent	cmp
cmp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	slt	$2,$5,$7
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L9
	move	$3,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$7,$5,$L8
	sltu	$2,$4,$6
	.set	macro
	.set	reorder

	beq	$2,$0,$L8
$L9:
	li	$3,1			# 0x00000001
$L8:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	cmp
	.align	2
	.globl	flt
	.ent	flt
flt:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__floatdidf
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	flt
