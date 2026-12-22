	.file	1 "labels.c"
gcc2_compiled.:
__gnu_compiled_c:
	.data
	.align	2
tab.2:
	.word	$L2
	.word	$L3
	.word	$L4
	.text
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$2,$4,2
	lw	$2,tab.2($2)
	#nop
	j	$2
$L2:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,1			# 0x00000001
	.set	macro
	.set	reorder

$L3:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,20			# 0x00000014
	.set	macro
	.set	reorder

$L4:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f
