	.file	1 "optimize-comparisons.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	both
	.text
	.ent	both
both:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$2,$4,$5
	xor	$6,$6,$7
	or	$2,$2,$6
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	both
	.align	2
	.p2align 3,,7
	.globl	either
	.text
	.ent	either
either:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$2,$4,$5
	xor	$6,$6,$7
	or	$2,$2,$6
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$0,$2
	.set	macro
	.set	reorder

	.end	either
	.align	2
	.p2align 3,,7
	.globl	three
	.text
	.ent	three
three:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xori	$4,$4,0x1
	xori	$5,$5,0x2
	or	$4,$4,$5
	xori	$6,$6,0x3
	or	$4,$4,$6
	li	$3,8			# 0x8
	li	$2,7			# 0x7
	.set	noreorder
	.set	nomacro
	j	$31
	movn	$2,$3,$4
	.set	macro
	.set	reorder

	.end	three
	.align	2
	.p2align 3,,7
	.globl	mixed
	.text
	.ent	mixed
mixed:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$4,$5,$L8
	move	$2,$0
	.set	macro
	.set	reorder

	bne	$6,$7,$L9
$L8:
	li	$2,1			# 0x1
$L9:
	j	$31
	.end	mixed
	.align	2
	.p2align 3,,7
	.globl	widths
	.text
	.ent	widths
widths:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$6,$6,$7
	.set	noreorder
	.set	nomacro
	bne	$4,$5,$L12
	move	$2,$0
	.set	macro
	.set	reorder

	li	$2,1			# 0x1
	movn	$2,$0,$6
$L12:
	j	$31
	.end	widths
	.align	2
	.p2align 3,,7
	.globl	bit
	.text
	.ent	bit
bit:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	andi	$5,$5,0x10
	or	$2,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	bit
	.align	2
	.p2align 3,,7
	.globl	sum
	.text
	.ent	sum
sum:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$6,$6,$7
	xor	$2,$4,$5
	xori	$6,$6,0x9
	or	$2,$2,$6
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$0,$2
	.set	macro
	.set	reorder

	.end	sum
	.align	2
	.p2align 3,,7
	.globl	load
	.text
	.ent	load
load:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L17
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$2,0($5)
	#nop
	sltu	$2,$2,1
$L17:
	j	$31
	.end	load
	.align	2
	.p2align 3,,7
	.globl	shorts
	.text
	.ent	shorts
shorts:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$4,$5,$4
	xor	$2,$7,$6
	or	$2,$2,$4
	sll	$2,$2,16
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	shorts
	.align	2
	.p2align 3,,7
	.globl	negative
	.text
	.ent	negative
negative:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	or	$2,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	srl	$2,$2,31
	.set	macro
	.set	reorder

	.end	negative
	.align	2
	.p2align 3,,7
	.globl	both_negative
	.text
	.ent	both_negative
both_negative:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	and	$2,$4,$5
	dsrl	$2,$2,63
	j	$31
	.end	both_negative
	.align	2
	.p2align 3,,7
	.globl	positive
	.text
	.ent	positive
positive:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	or	$2,$5,$4
	sll	$2,$2,16
	sra	$2,$2,16
	nor	$2,$0,$2
	.set	noreorder
	.set	nomacro
	j	$31
	srl	$2,$2,31
	.set	macro
	.set	reorder

	.end	positive
	.align	2
	.p2align 3,,7
	.globl	negative_bits
	.text
	.ent	negative_bits
negative_bits:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	and	$5,$5,$6
	li	$3,7			# 0x7
	or	$4,$4,$5
	li	$2,4			# 0x4
	slt	$4,$4,0
	.set	noreorder
	.set	nomacro
	j	$31
	movz	$2,$3,$4
	.set	macro
	.set	reorder

	.end	negative_bits
	.align	2
	.p2align 3,,7
	.globl	chars
	.text
	.ent	chars
chars:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	or	$2,$4,$5
	sll	$2,$2,24
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	chars
	.align	2
	.p2align 3,,7
	.globl	other_chars
	.text
	.ent	other_chars
other_chars:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$2,$4,24
	sll	$5,$5,24
	sra	$2,$2,24
	sra	$5,$5,24
	xori	$2,$2,0x3
	xori	$5,$5,0x7
	or	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$0,$2
	.set	macro
	.set	reorder

	.end	other_chars
	.align	2
	.p2align 3,,7
	.globl	shorts_and_bits
	.text
	.ent	shorts_and_bits
shorts_and_bits:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$4,$5,$4
	andi	$2,$6,0x3
	or	$2,$2,$4
	sll	$2,$2,16
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	shorts_and_bits
