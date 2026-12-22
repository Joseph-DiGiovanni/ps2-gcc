	.file	1 "variable-size-return.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.file	2 "variable-size-return.c"
	.ent	h.3
h.3:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sw	$2,0($sp)
	move	$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	h.3
	.p2align 3
	.globl	f
	.ent	f
f:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(q) # high
	subu	$sp,$sp,16
	lw	$4,%lo(q)($2)
	sd	$31,0($sp)
	jal	g
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f

	.comm	q,4,4
