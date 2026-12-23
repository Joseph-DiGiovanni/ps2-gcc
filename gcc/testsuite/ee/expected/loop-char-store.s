	.file	1 "loop-char-store.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.text
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$0
	.p2align 3,,7
$L3:
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L14
	lw	$3,n
	.set	macro
	.set	reorder

	.p2align 3,,7
$L8:
	mult	$2,$4,$3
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
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L8
	move	$4,$2
	.set	macro
	.set	reorder

$L14:
	addu	$2,$2,$6
	move	$3,$0
	addu	$2,$2,16
	.p2align 3,,7
$L13:
	addu	$2,$2,1
	addu	$3,$3,1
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
	bne	$3,$0,$L13
	sb	$5,0($2)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L3
	li	$2,2			# 0x2
	.set	macro
	.set	reorder

	.end	f

	.extern	n, 4
