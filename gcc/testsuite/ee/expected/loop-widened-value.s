	.file	1 "loop-widened-value.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	product
	.text
	.ent	product
product:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,24
	move	$3,$0
	sra	$4,$4,26
	li	$2,3			# 0x3
	.p2align 3,,7
$L6:
	addu	$2,$2,-1
	move	$5,$3
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bgez	$2,$L6
	addu	$3,$3,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sd	$5,l
	.set	macro
	.set	reorder

	.end	product
	.align	2
	.p2align 3,,7
	.globl	sum
	.text
	.ent	sum
sum:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$3,$0
	li	$5,6			# 0x6
	.p2align 3,,7
$L13:
	addu	$3,$3,$4
	addu	$5,$5,-1
	sll	$2,$3,2
	addu	$3,$3,3
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bgez	$5,$L13
	move	$2,$2
	.set	macro
	.set	reorder

	sd	$2,l
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$3,n
	.set	macro
	.set	reorder

	.end	sum

	.extern	n, 4
	.extern	l, 8
