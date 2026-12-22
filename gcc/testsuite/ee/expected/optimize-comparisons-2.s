	.file	1 "optimize-comparisons-2.c"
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
	andi	$6,$6,0x10
	xor	$4,$4,$5
	xor	$6,$6,$7
	or	$4,$4,$6
	sltu	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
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
	addu	$6,$6,$7
	xor	$6,$6,$4
	xor	$4,$4,$5
	or	$4,$4,$6
	sltu	$4,$0,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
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
	nor	$6,$0,$6
	or	$4,$4,$6
	sltu	$4,$4,1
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
	mult	$6,$6,$7
	.set	noreorder
	.set	nomacro
	bne	$4,$5,$L6
	move	$2,$0
	.set	macro
	.set	reorder

	xori	$15,$6,0x3
	sltu	$2,$15,1
$L6:
	j	$31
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
	.set	noreorder
	.set	nomacro
	bne	$4,$5,$L9
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$15,0($6)
	xor	$15,$15,$7
	sltu	$2,$15,1
$L9:
	j	$31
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
	sll	$6,$6,2
	xor	$4,$4,$5
	xor	$6,$6,$7
	or	$4,$4,$6
	sltu	$4,$0,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
	.align	2
	.p2align 3,,7
	.globl	negative
	.ent	negative
negative:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	or	$4,$4,$5
	srl	$4,$4,31
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	negative
	.size	negative, .-negative
	.align	2
	.p2align 3,,7
	.globl	both_negative
	.ent	both_negative
both_negative:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	and	$4,$4,$5
	dsrl	$4,$4,63
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	both_negative
	.size	both_negative, .-both_negative
	.align	2
	.p2align 3,,7
	.globl	positive
	.ent	positive
positive:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,16
	sll	$5,$5,16
	sra	$5,$5,16
	sra	$4,$4,16
	nor	$4,$4,$5
	srl	$4,$4,31
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	positive
	.size	positive, .-positive
	.align	2
	.p2align 3,,7
	.globl	negative_bits
	.ent	negative_bits
negative_bits:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	and	$5,$5,$6
	li	$15,7			# 0x7
	or	$4,$4,$5
	li	$2,4			# 0x4
	slt	$4,$4,0
	.set	noreorder
	.set	nomacro
	j	$31
	movz	$2,$15,$4
	.set	macro
	.set	reorder

	.end	negative_bits
	.size	negative_bits, .-negative_bits
	.align	2
	.p2align 3,,7
	.globl	chars
	.ent	chars
chars:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$5,$5,24
	andi	$4,$4,0x00ff
	sra	$5,$5,24
	or	$5,$5,$4
	sll	$5,$5,24
	sra	$5,$5,24
	sltu	$5,$5,1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$5
	.set	macro
	.set	reorder

	.end	chars
	.size	chars, .-chars
	.align	2
	.p2align 3,,7
	.globl	other_chars
	.ent	other_chars
other_chars:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,24
	andi	$5,$5,0x00ff
	sra	$4,$4,24
	xori	$5,$5,0x7
	xori	$4,$4,0x3
	or	$4,$4,$5
	sll	$4,$4,24
	sra	$4,$4,24
	sltu	$4,$0,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	other_chars
	.size	other_chars, .-other_chars
	.align	2
	.p2align 3,,7
	.globl	shorts_and_bits
	.ent	shorts_and_bits
shorts_and_bits:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,16
	sll	$5,$5,16
	sra	$5,$5,16
	sra	$4,$4,16
	andi	$6,$6,0x3
	xor	$4,$4,$5
	or	$4,$4,$6
	sll	$4,$4,16
	sra	$4,$4,16
	sltu	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	shorts_and_bits
	.size	shorts_and_bits, .-shorts_and_bits
