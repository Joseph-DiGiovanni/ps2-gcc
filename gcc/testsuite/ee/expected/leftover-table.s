	.file	1 "leftover-table.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "leftover-table.c"
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$5,%hi(gi) # high
	sll	$4,$4,24
	lw	$7,%lo(gi)($5)
	sra	$4,$4,24
	lb	$3,2($6)
	li	$2,4			# 0x4
	subu	$2,$2,$3
	xor	$2,$2,$4
	sll	$2,$2,30
	mult	$7,$7,$2
	.p2align 3
$L18:
	lw	$2,%lo(gi)($5)
	#nop
	move	$3,$2
	addu	$2,$2,-1
	sltu	$3,$7,$3
	sw	$2,%lo(gi)($5)
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L18
	nop
	.set	macro
	.set	reorder

	j	$31
	.end	f
