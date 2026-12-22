	.file	1 "vector-conversion.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	to_integer
	.ent	to_integer
to_integer:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	por $2,$0,$4
	.set	macro
	.set	reorder

	.end	to_integer
	.size	to_integer, .-to_integer
	.align	2
	.p2align 3,,7
	.globl	to_vector
	.ent	to_vector
to_vector:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	to_vector
	.size	to_vector, .-to_vector
	.align	2
	.p2align 3,,7
	.globl	both
	.ent	both
both:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	lq	$4,0($4)
	lq	$5,0($5)
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	g
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	both
	.size	both, .-both
	.align	2
	.p2align 3,,7
	.globl	copy
	.ent	copy
copy:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $15,0($5)
	sq $15,0($4)
	lq $15,16($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sq $15,16($5)
	.set	macro
	.set	reorder

	.end	copy
	.size	copy, .-copy
