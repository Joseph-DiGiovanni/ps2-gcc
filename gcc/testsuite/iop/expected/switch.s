	.file	1 "switch.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$3,$4,-1
	sltu	$2,$3,9
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L10
	sll	$2,$3,2
	.set	macro
	.set	reorder

	lw	$2,$L11($2)
	#nop
	j	$2
	.rdata
	.align	3
$L11:
	.word	$L3
	.word	$L4
	.word	$L5
	.word	$L6
	.word	$L7
	.word	$L8
	.word	$L10
	.word	$L10
	.word	$L9
	.text
$L3:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,5			# 0x00000005
	.set	macro
	.set	reorder

$L4:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,17			# 0x00000011
	.set	macro
	.set	reorder

$L5:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,9			# 0x00000009
	.set	macro
	.set	reorder

$L6:
	sll	$2,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

$L7:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,-1			# 0xffffffff
	.set	macro
	.set	reorder

$L8:
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$4,0x0003
	.set	macro
	.set	reorder

$L9:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,77			# 0x0000004d
	.set	macro
	.set	reorder

$L10:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f
	.align	2
	.globl	g
	.ent	g
g:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,1			# 0x00000001
	.set	noreorder
	.set	nomacro
	beq	$4,$2,$L15
	slt	$2,$4,2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L20
	li	$2,-131072			# 0xfffe0000
	.set	macro
	.set	reorder

	ori	$2,$2,0xee90
	.set	noreorder
	.set	nomacro
	beq	$4,$2,$L17
	move	$2,$4
	.set	macro
	.set	reorder

	j	$L22
$L20:
	li	$2,1000			# 0x000003e8
	.set	noreorder
	.set	nomacro
	beq	$4,$2,$L16
	move	$2,$4
	.set	macro
	.set	reorder

	j	$L22
$L15:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,5			# 0x00000005
	.set	macro
	.set	reorder

$L16:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,4			# 0x00000004
	.set	macro
	.set	reorder

$L17:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,3			# 0x00000003
	.set	macro
	.set	reorder

$L22:
	j	$31
	.end	g
