	.file	1 "unroll-constants.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.text
	.file	2 "unroll-constants.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$6
	li	$4,2			# 0x2
	andi	$3,$2,0xffff
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L38
	sw	$4,gi
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$3,$0,$L38
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	.p2align 3
$L38:
	j	$31
	.end	f1

	.extern	gi, 4
