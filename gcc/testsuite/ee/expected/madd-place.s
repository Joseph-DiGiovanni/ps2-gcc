	.file	1 "madd-place.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "madd-place.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(gna) # high
	addiu	$2,$2,%lo(gna) # low
	li	$5,88			# 0x58
	mult	$4,$4,$5
	addu	$4,$4,$2
	lh	$3,8($4)
	#nop
	mult	$4,$3,$5
	addu	$3,$4,$2
	lui	$2,%hi(gn+84) # high
	lw	$2,%lo(gn+84)($2)
	#nop
	srl	$2,$2,3
	andi	$2,$2,0x7f
	andi	$2,$2,0x00ff
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,8($3)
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
	li	$2,88			# 0x58
	mult	$3,$5,$2
	addu	$4,$3,$4
	lui	$2,%hi(gb) # high
	addiu	$2,$2,%lo(gb) # low
	addu	$6,$6,$2
	lbu	$2,0($6)
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,8($4)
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
	lui	$2,%hi(gna) # high
	addiu	$2,$2,%lo(gna) # low
	li	$6,88			# 0x58
	mult	$4,$4,$6
	addu	$4,$4,$2
	lh	$3,8($4)
	#nop
	mult	$4,$3,$6
	addu	$3,$4,$2
	lui	$2,%hi(gn+8) # high
	lh	$2,%lo(gn+8)($2)
	#nop
	sra	$2,$2,$5
	andi	$2,$2,0x00ff
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,8($3)
	.set	macro
	.set	reorder

	.end	f3
