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
	andi	$3,$6,0xffff
	move	$5,$0
	li	$4,2			# 0x2
	move	$2,$3
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L14
	sw	$4,gi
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
	sltu	$2,$2,$5
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L24
	sw	$4,gi
	.set	macro
	.set	reorder

$L24:
	move	$2,$3
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L38
	sltu	$2,$2,$5
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L30
	sw	$4,gi
	.set	macro
	.set	reorder

$L30:
	move	$2,$3
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L38
	sltu	$2,$2,$5
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L36
	sw	$4,gi
	.set	macro
	.set	reorder

$L36:
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L39
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	move	$2,$6
$L39:
	j	$31
	.end	f1

	.extern	gi, 4
