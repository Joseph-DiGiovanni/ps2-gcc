	.file	1 "set-once.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "set-once.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	movz	$3,$0,$4
	li	$2,3			# 0x3
	div	$0,$3,$2
	mflo	$3
	#nop
	.set	noreorder
	beql	$2,$0,1f
	break	7
1:
	.set	reorder
	slt	$3,$3,2
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L4
	lui	$2,%hi(gi) # high
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,%lo(gi)($2)
	.set	macro
	.set	reorder

	.p2align 2
$L4:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,5			# 0x5
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,7			# 0x7
	movz	$3,$2,$4
	andi	$3,$3,0x7
	lui	$2,%hi(gi) # high
	lw	$2,%lo(gi)($2)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$2
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beql	$4,$0,$L10
	andi	$2,$3,0x1
	.set	macro
	.set	reorder

	slt	$3,$5,$4
	lui	$2,%hi(gi) # high
	sw	$3,%lo(gi)($2)
	andi	$2,$3,0x1
$L10:
	.set	noreorder
	.set	nomacro
	j	$31
	or	$2,$2,$5
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	slt	$3,$4,4
	li	$2,1			# 0x1
	movz	$5,$2,$3
	lui	$2,%hi(gs) # high
	addiu	$2,$2,%lo(gs) # low
	sll	$4,$4,1
	addu	$4,$4,$2
	sll	$2,$5,1
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,0($4)
	.set	macro
	.set	reorder

	.end	f4
