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
	move	$4,$0
	li	$3,2			# 0x2
	andi	$2,$6,0xffff
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L14
	sw	$3,gi
	.set	macro
	.set	reorder

	.p2align 3
$L38:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.p2align 2
$L14:
	sltu	$2,$2,$4
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L24
	sw	$3,gi
	.set	macro
	.set	reorder

$L24:
	andi	$2,$6,0xffff
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L38
	sltu	$2,$2,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L30
	sw	$3,gi
	.set	macro
	.set	reorder

$L30:
	andi	$2,$6,0xffff
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L38
	sltu	$2,$2,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L36
	sw	$3,gi
	.set	macro
	.set	reorder

$L36:
	andi	$2,$6,0xffff
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L38
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	j	$31
	.end	f1

	.extern	gi, 4
