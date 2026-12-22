	.file	1 "builtin-expect.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "builtin-expect.c"
	.ent	f1
f1:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L3
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	jal	g
	.set	noreorder
	.set	nomacro
	b	$L5
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L3:
	li	$2,2			# 0x2
	ld	$31,0($sp)
$L5:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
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
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$5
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
	sd	$31,16($sp)
	move	$16,$4
	lw	$2,0($16)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L12
	addu	$16,$16,4
	.set	macro
	.set	reorder

	.p2align 3
$L10:
	.set	noreorder
	.set	nomacro
	jal	h
	move	$4,$16
	.set	macro
	.set	reorder

	lw	$3,0($16)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L10
	addu	$16,$16,4
	.set	macro
	.set	reorder

$L12:
	lw	$2,0($16)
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
