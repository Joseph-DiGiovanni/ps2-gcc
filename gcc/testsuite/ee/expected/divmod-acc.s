	.file	1 "divmod-acc.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "divmod-acc.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$4,$6
	.set	noreorder
	beql	$6,$0,1f
	break	7
1:
	.set	reorder
	mflo	$4
	#nop
	#nop
	mfhi	$2
	#nop
	#nop
	mult	$5,$5,$6
	addu	$5,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$2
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
	mult	$5,$5,$6
	li	$3,10			# 0xa
	div	$0,$4,$3
	.set	noreorder
	beql	$3,$0,1f
	break	7
1:
	.set	reorder
	li	$6,10			# 0xa
	mflo	$4
	#nop
	#nop
	mfhi	$2
	#nop
	addu	$5,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$2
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
	div	$0,$4,$6
	.set	noreorder
	beql	$6,$0,1f
	break	7
1:
	.set	reorder
	lui	$3,%hi(gi) # high
	mfhi	$2
	#nop
	#nop
	sw	$2,%lo(gi)($3)
	.set	noreorder
	.set	nomacro
	j	$31
	madd	$2,$5,$6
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
	div	$0,$4,$6
	.set	noreorder
	beql	$6,$0,1f
	break	7
1:
	.set	reorder
	lui	$7,%hi(gi) # high
	mflo	$4
	#nop
	#nop
	mfhi	$3
	#nop
	sw	$4,%lo(gi)($7)
	mult	$2,$5,$6
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,3
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$4,$6
	.set	noreorder
	beql	$6,$0,1f
	break	7
1:
	.set	reorder
	mflo	$4
	#nop
	#nop
	mult	$2,$5,$6
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

	.end	f5
	.p2align 3
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$4,$6
	.set	noreorder
	beql	$6,$0,1f
	break	7
1:
	.set	reorder
	mflo	$4
	#nop
	#nop
	div	$0,$5,$6
	mfhi	$2
	#nop
	#nop
	mult	$5,$5,$6
	addu	$5,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$2
	.set	macro
	.set	reorder

	.end	f6
	.p2align 3
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	divu	$0,$4,$6
	.set	noreorder
	beql	$6,$0,1f
	break	7
1:
	.set	reorder
	mflo	$4
	#nop
	#nop
	mfhi	$2
	#nop
	#nop
	mult	$5,$5,$6
	addu	$5,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$2
	.set	macro
	.set	reorder

	.end	f7
