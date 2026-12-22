	.file	1 "trap.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bnel	$4,$0,$L3
	teq	$0,$0
	.set	macro
	.set	reorder

$L3:
	j	$31
	.end	f
	.size	f, .-f
	.align	2
	.p2align 3,,7
	.globl	g
	.ent	g
g:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	mflo	$2
	.set	macro
	.set	reorder

	.end	g
	.size	g, .-g
