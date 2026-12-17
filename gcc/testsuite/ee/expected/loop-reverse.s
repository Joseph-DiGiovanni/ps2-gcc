	.file	1 "loop-reverse.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	v1
	.file	2 "loop-reverse.c"
	.ent	v1
v1:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$2,$0
	sd	$31,0($sp)
	lui	$5,%hi(x) # high
	addu	$4,$2,1
	.p2align 3
$L17:
	move	$3,$0
	lw	$2,%lo(x)($5)
	.p2align 3
$L16:
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L9
	addu	$3,$3,-1
	.set	macro
	.set	reorder

	jal	abort
	.p2align 2
$L9:
	.set	noreorder
	.set	nomacro
	bgez	$3,$L16
	lw	$2,%lo(x)($5)
	.set	macro
	.set	reorder

	#nop
	move	$2,$4
	.set	noreorder
	.set	nomacro
	blezl	$2,$L17
	addu	$4,$2,1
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

	.end	v1
	.p2align 3
	.globl	v2
	.ent	v2
v2:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	lui	$4,%hi(x) # high
	sd	$31,0($sp)
	move	$3,$0
	lw	$2,%lo(x)($4)
	.p2align 3
$L26:
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L21
	addu	$3,$3,-1
	.set	macro
	.set	reorder

	jal	abort
	.p2align 2
$L21:
	.set	noreorder
	.set	nomacro
	bgez	$3,$L26
	lw	$2,%lo(x)($4)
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

	.end	v2
	.p2align 3
	.globl	v3
	.ent	v3
v3:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	move	$2,$0
	sd	$18,32($sp)
	sd	$31,48($sp)
	lui	$18,%hi(x) # high
	sd	$17,16($sp)
	sd	$16,0($sp)
	addu	$17,$2,1
	.p2align 3
$L42:
	move	$16,$0
	lw	$2,%lo(x)($18)
	.p2align 3
$L41:
	li	$4,1			# 0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L34
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	jal	g
$L34:
	.set	noreorder
	.set	nomacro
	bgez	$16,$L41
	lw	$2,%lo(x)($18)
	.set	macro
	.set	reorder

	#nop
	move	$2,$17
	.set	noreorder
	.set	nomacro
	blez	$2,$L42
	addu	$17,$2,1
	.set	macro
	.set	reorder

	ld	$31,48($sp)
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

	.end	v3

	.comm	x,4,4
