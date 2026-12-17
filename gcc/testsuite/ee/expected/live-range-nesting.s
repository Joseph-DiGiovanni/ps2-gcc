	.file	1 "live-range-nesting.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "live-range-nesting.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$5,$5,24
	li	$2,3			# 0x3
	sra	$5,$5,24
	.set	noreorder
	.set	nomacro
	bne	$5,$2,$L3
	lui	$2,%hi(gs) # high
	.set	macro
	.set	reorder

	li	$6,3			# 0x3
	lw	$5,%lo(gs)($2)
	move	$7,$0
	li	$3,7			# 0x7
	.p2align 3
$L8:
	div	$0,$5,$6
	.set	noreorder
	beql	$6,$7,1f
	break	7
1:
	.set	reorder
	addu	$3,$3,-1
	mfhi	$2
	#nop
	.set	noreorder
	.set	nomacro
	bgez	$3,$L8
	move	$4,$2
	.set	macro
	.set	reorder

	lui	$2,%hi(ga) # high
	lh	$4,%lo(ga)($2)
$L3:
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L21
	move	$3,$0
	.set	macro
	.set	reorder

	addu	$3,$3,1
	.p2align 3
$L20:
	sltu	$2,$3,$4
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L20
	addu	$3,$3,1
	.set	macro
	.set	reorder

$L21:
	j	$31
	.end	f1
