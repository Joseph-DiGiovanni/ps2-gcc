	.file	1 "madd-increment.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	increment
	.text
	.ent	increment
increment:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L7
	addu	$3,$4,-1
	.set	macro
	.set	reorder

	li	$4,-1			# 0xffffffffffffffff
	.p2align 3,,7
$L5:
	mult	$2,$6,$5
	addu	$3,$3,-1
	addu	$6,$2,$5
	andi	$2,$6,0x7
	sll	$2,$2,2
	addu	$2,$2,$7
	.set	noreorder
	.set	nomacro
	bne	$3,$4,$L5
	sw	$6,0($2)
	.set	macro
	.set	reorder

$L7:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	increment
	.align	2
	.p2align 3,,7
	.globl	increment_other
	.text
	.ent	increment_other
increment_other:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$3,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$5
	.set	macro
	.set	reorder

	.end	increment_other
