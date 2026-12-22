	.file	1 "balance-product.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult1	$15,$4,$5
	mult	$6,$6,$7
	mult	$8,$8,$9
	mult1	$15,$15,$6
	addu	$8,$8,$5
	addu	$4,$4,$15
	addu	$8,$8,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$8
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6,$7
	mult1	$5,$4,$5
	addu	$9,$9,$8
	mult	$5,$5,$6
	addu	$5,$5,$4
	addu	$5,$5,$9
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$5
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$4,$4,$5
	addu	$15,$6,$7
	addu	$4,$4,$15
	mult1	$8,$8,$7
	mult	$4,$4,$6
	mult	$4,$4,$8
	mult1	$4,$4,$9
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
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
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$4,$6
	mult1	$5,$5,$7
	mult	$8,$8,$10
	mult1	$4,$4,$5
	mult	$4,$4,$9
	mult1	$4,$4,$8
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$7,$5,$7
	mult1	$2,$4,$6
	mult	$2,$2,$7
	addu	$5,$5,$6
	addu	$5,$5,$4
	addu	$2,$2,$8
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$5
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
	.align	2
	.p2align 3,,7
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$8,$8,$9
	mult1	$4,$4,$5
	addu	$6,$6,$7
	subu	$8,$8,$4
	addu	$8,$8,$6
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$8
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
