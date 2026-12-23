	.file	1 "symbol-compare.cc"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.sdata
	.align	3
$LC0:
	.ascii	"\000"
	.text
	.align	2
	.p2align 3,,7
	.globl	main
	.text
$LFB1:
	.ent	main
main:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	sd	$31,0($sp)
$LCFI1:
	jal	__main
	la	$3,$LC0
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L2
	li	$2,2			# 0x2
	.set	macro
	.set	reorder

	li	$2,4			# 0x4
	movn	$2,$0,$3
$L2:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	main
$LFE1:
