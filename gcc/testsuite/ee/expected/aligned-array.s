	.file	1 "aligned-array.i"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	sizes
	.data
	.align	4
	.type	 sizes,@object
sizes:
	.word	32
	.word	32
	.word	17
	.word	32
	.size	 sizes,16
	.text
	.p2align 3
	.globl	f1
	.file	2 "aligned-array.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$2,17($4)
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
	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,20($4)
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
	j	$31
	lb	$2,1($5)
	.set	macro
	.set	reorder

	.end	f3

	.comm	v2,16,8
