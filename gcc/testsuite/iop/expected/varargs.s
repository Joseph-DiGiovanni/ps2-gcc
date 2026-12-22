	.file	1 "varargs.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	sw	$4,0($sp)
	sw	$5,4($sp)
	sw	$6,8($sp)
	sw	$7,12($sp)
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	__builtin_saveregs
	move	$5,$0
	addu	$4,$4,-1
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L3
	addu	$3,$sp,28
	.set	macro
	.set	reorder

	li	$6,-1			# 0xffffffff
$L4:
	lw	$2,0($3)
	addu	$3,$3,4
	addu	$4,$4,-1
	.set	noreorder
	.set	nomacro
	bne	$4,$6,$L4
	addu	$5,$5,$2
	.set	macro
	.set	reorder

$L3:
	lw	$31,16($sp)
	move	$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	f
