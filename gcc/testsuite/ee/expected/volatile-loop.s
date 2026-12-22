	.file	1 "volatile-loop.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "volatile-loop.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v) # high
	lui	$4,%hi(gw) # high
	li	$2,5			# 0x5
	.p2align 3
$L7:
	#.set	volatile
	sw	$2,%lo(v)($3)
	#.set	novolatile
	li	$2,9			# 0x9
	#.set	volatile
	sw	$2,%lo(v)($3)
	#.set	novolatile
	lw	$2,%lo(gw)($4)
	#nop
	addu	$2,$2,1
	slt	$2,$2,100
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L7
	li	$2,5			# 0x5
	.set	macro
	.set	reorder

	j	$31
	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v) # high
	li	$5,-1			# 0xffffffffffffffff
	.p2align 3
$L12:
	#.set	volatile
	sw	$0,%lo(v)($3)
	#.set	novolatile
	li	$2,1			# 0x1
	#.set	volatile
	sw	$2,%lo(v)($3)
	#.set	novolatile
	addu	$4,$4,-1
	.set	noreorder
	nop
	.set	reorder
	bne	$4,$5,$L12
	j	$31
	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$7,$4,3
	move	$3,$0
	lui	$6,%hi(v) # high
	.p2align 3
$L17:
	#.set	volatile
	sw	$3,%lo(v)($6)
	#.set	novolatile
	move	$3,$4
	#.set	volatile
	sw	$3,%lo(v)($6)
	#.set	novolatile
	move	$3,$5
	#.set	volatile
	sw	$3,%lo(v)($6)
	#.set	novolatile
	move	$3,$7
	#.set	volatile
	lw	$2,%lo(v)($6)
	#.set	novolatile
	#nop
	bne	$2,$0,$L17
	j	$31
	.end	f3
