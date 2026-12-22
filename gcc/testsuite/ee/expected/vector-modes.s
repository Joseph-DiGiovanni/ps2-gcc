	.file	1 "vector-modes.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	load
	.ent	load
load:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lq	$2,0($4)
	.set	macro
	.set	reorder

	.end	load
	.size	load, .-load
	.align	2
	.p2align 3,,7
	.globl	copy
	.ent	copy
copy:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq	$15,0($5)
	.set	noreorder
	.set	nomacro
	j	$31
	sq	$15,0($4)
	.set	macro
	.set	reorder

	.end	copy
	.size	copy, .-copy
	.align	2
	.p2align 3,,7
	.globl	keep
	.ent	keep
keep:
	.frame	$sp,32,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq	$16,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	por	$16,$0,$4
	.set	macro
	.set	reorder

	por	$2,$0,$16
	ld	$31,16($sp)
	lq	$16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	keep
	.size	keep, .-keep
