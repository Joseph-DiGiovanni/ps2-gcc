	.file	1 "regroup-product.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.text
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	mflo	$2
	#nop
	#nop
	mult	$6,$6,$7
	mult	$3,$8,$9
	addu	$5,$3,$5
	mult	$3,$2,$6
	addu	$2,$3,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$2
	.set	macro
	.set	reorder

	.end	f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	addu	$8,$9,$8
	mflo	$2
	#nop
	#nop
	mult	$6,$6,$7
	mult	$3,$2,$6
	addu	$2,$3,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$8
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$2,$4,$5
	addu	$3,$6,$7
	addu	$2,$2,$3
	mult	$8,$8,$7
	mult1	$2,$2,$6
	mult	$2,$2,$8
	.set	noreorder
	.set	nomacro
	j	$31
	mult1	$2,$2,$9
	.set	macro
	.set	reorder

	.end	f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.text
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$6,$6,$7
	xor	$2,$4,$5
	xor	$2,$2,$6
	and	$8,$8,$5
	and	$2,$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	and	$2,$2,$8
	.set	macro
	.set	reorder

	.end	f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.text
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$4,$6
	mult1	$5,$5,$7
	mult	$8,$8,$10
	mult1	$2,$2,$5
	mult	$2,$2,$9
	.set	noreorder
	.set	nomacro
	j	$31
	mult1	$2,$2,$8
	.set	macro
	.set	reorder

	.end	f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.text
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$7,$5,$7
	addu	$5,$5,$6
	mult1	$2,$4,$6
	addu	$5,$5,$4
	mult	$3,$2,$7
	addu	$2,$3,$8
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$5
	.set	macro
	.set	reorder

	.end	f6
	.align	2
	.p2align 3,,7
	.globl	f7
	.text
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$8,$9
	mult1	$4,$4,$5
	addu	$6,$6,$7
	subu	$2,$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$6
	.set	macro
	.set	reorder

	.end	f7
