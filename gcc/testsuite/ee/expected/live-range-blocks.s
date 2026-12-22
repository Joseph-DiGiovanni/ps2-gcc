	.file	1 "live-range-blocks.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "live-range-blocks.c"
	.ent	f1
f1:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sll	$5,$5,24
	li	$2,-32768			# 0xffffffffffff8000
	sra	$5,$5,24
	move	$7,$4
	sd	$31,0($sp)
	xor	$4,$5,$2
	lui	$6,%hi(gi) # high
	.p2align 3
$L5:
	lw	$2,%lo(gi)($6)
	#nop
	move	$3,$2
	addu	$2,$2,-1
	slt	$3,$4,$3
	sw	$2,%lo(gi)($6)
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L5
	nop
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	h
	move	$5,$7
	.set	macro
	.set	reorder

	lui	$3,%hi(gs) # high
	ld	$31,0($sp)
	lw	$4,%lo(gs)($3)
	#nop
	mult	$2,$4,$2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
