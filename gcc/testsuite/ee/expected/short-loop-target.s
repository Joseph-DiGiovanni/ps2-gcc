	.file	1 "short-loop-target.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "short-loop-target.c"
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3
$L8:
	bne	$5,$0,$L8
$L10:
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L10
	lui	$2,%hi(h) # high
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sw	$4,%lo(h)($2)
	.set	macro
	.set	reorder

	.end	f
