	.file	1 "loop-variable-increment.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "loop-variable-increment.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,86			# 0x56
	.p2align 3
$L8:
	addu	$2,$2,-86
$L12:
	.set	noreorder
	.set	nomacro
	bgez	$2,$L12
	addu	$2,$2,-86
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L8
	li	$2,86			# 0x56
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
	move	$2,$4
	li	$3,84			# 0x54
	addu	$3,$3,-84
	.p2align 3
$L20:
	.set	noreorder
	.set	nomacro
	bgez	$3,$L20
	addu	$3,$3,-84
	.set	macro
	.set	reorder

	j	$31
	.end	f2
