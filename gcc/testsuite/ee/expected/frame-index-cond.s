	.file	1 "frame-index-cond.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.text
	.file	2 "frame-index-cond.c"
	.ent	f
f:
	.frame	$sp,80,$31		# vars= 80, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	li	$3,1			# 0x1
	sw	$3,0($4)
	lui	$2,%hi(gc) # high
	addiu	$2,$2,%lo(gc) # low
	addu	$5,$5,$2
	ori	$2,$sp,0xf
	movz	$2,$sp,$3
	lbu	$2,2($2)
	#nop
	sb	$2,12($5)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f
