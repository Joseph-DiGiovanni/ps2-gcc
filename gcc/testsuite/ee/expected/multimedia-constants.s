	.file	1 "multimedia-constants.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	zero1
	.ent	zero1
zero1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	paddw	$4,$0,$4
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	zero1
	.size	zero1, .-zero1
	.align	2
	.p2align 3,,7
	.globl	zero2
	.ent	zero2
zero2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	psubw	$4,$4,$0
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	zero2
	.size	zero2, .-zero2
	.align	2
	.p2align 3,,7
	.globl	zero_product
	.ent	zero_product
zero_product:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por	$15,$0,$0
	pmultuw	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	zero_product
	.size	zero_product, .-zero_product
	.align	2
	.p2align 3,,7
	.globl	small
	.ent	small
small:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por	$15,$0,$0
	li	$15,5 			# ori
	paddw	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	small
	.size	small, .-small
	.align	2
	.p2align 3,,7
	.globl	wide
	.ent	wide
wide:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por	$15,$0,$0
	dli	$15,81985529216486895 			# general li macro
	paddw	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	wide
	.size	wide, .-wide
	.align	2
	.p2align 3,,7
	.globl	zero
	.ent	zero
zero:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$0
	.set	macro
	.set	reorder

	.end	zero
	.size	zero, .-zero
	.align	2
	.p2align 3,,7
	.globl	count
	.ent	count
count:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	psllh	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	count
	.size	count, .-count
	.align	2
	.p2align 3,,7
	.globl	count2
	.ent	count2
count2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	psrlw	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	count2
	.size	count2, .-count2
	.align	2
	.p2align 3,,7
	.globl	count3
	.ent	count3
count3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	psraw	$4,$4,0
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	count3
	.size	count3, .-count3
	.align	2
	.p2align 3,,7
	.globl	shift_amount
	.ent	shift_amount
shift_amount:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	j	$31
	.end	shift_amount
	.size	shift_amount, .-shift_amount
	.align	2
	.p2align 3,,7
	.globl	shift_register
	.ent	shift_register
shift_register:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $15,16($4)
	lq $14,32($4)
	qfsrv	$15,$15,$14
	.set	noreorder
	.set	nomacro
	j	$31
	sq $15,0($4)
	.set	macro
	.set	reorder

	.end	shift_register
	.size	shift_register, .-shift_register
	.align	2
	.p2align 3,,7
	.globl	known
	.ent	known
known:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
 #APP
	nop
 #NO_APP
	ld	$31,0($sp)
	por	$5,$0,$0
	.set	noreorder
	.set	nomacro
	j	g
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	known
	.size	known, .-known
