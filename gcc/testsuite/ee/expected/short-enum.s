	.file	1 "short-enum.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	lt9
	.file	2 "short-enum.c"
	.ent	lt9
lt9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	andi	$2,$4,0x00ff
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,9
	.set	macro
	.set	reorder

	.end	lt9
	.p2align 3
	.globl	lt10
	.ent	lt10
lt10:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	.end	lt10
	.p2align 3
	.globl	eq9
	.ent	eq9
eq9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	andi	$2,$4,0x00ff
	xori	$2,$2,0x9
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	eq9
	.p2align 3
	.globl	ne40
	.ent	ne40
ne40:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	.end	ne40
	.p2align 3
	.globl	eq149
	.ent	eq149
eq149:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	eq149
	.p2align 3
	.globl	gt9
	.ent	gt9
gt9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	gt9
	.p2align 3
	.globl	le16
	.ent	le16
le16:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	.end	le16
	.p2align 3
	.globl	cl10
	.ent	cl10
cl10:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	andi	$2,$4,0x00ff
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,10
	.set	macro
	.set	reorder

	.end	cl10
