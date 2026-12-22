	.file	1 "balance-converted.c"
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
	slt	$4,$4,$5
	addu	$6,$6,$9
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L2
	addu	$2,$8,$7
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$6,$2
	.set	macro
	.set	reorder

$L2:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$9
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
	addu	$4,$4,$8
	addu	$6,$6,$5
	addu	$4,$4,$6
	addu	$4,$4,$7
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
	addu	$5,$5,3
	addu	$4,$4,$7
	addu	$4,$4,$5
	addu	$4,$4,$6
	addu	$4,$4,-3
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
	sll	$5,$5,16
	sll	$7,$7,24
	sra	$5,$5,16
	sra	$7,$7,24
	addu	$2,$4,$5
	addu	$2,$2,$6
	slt	$5,$5,$4
	addu	$2,$2,$7
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$5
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
	xor	$2,$4,$5
	sltu	$2,$2,1
	addu	$2,$6,$2
	xor	$6,$6,$7
	addu	$2,$2,$4
	sltu	$6,$0,$6
	slt	$7,$7,$5
	addu	$2,$2,$6
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$7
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
	daddu	$6,$5,$6
	dsll	$4,$4,1
	dsll	$7,$7,32
	daddu	$4,$4,$6
	dsrl	$7,$7,32
	daddu	$4,$4,$7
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
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	slt	$6,$6,$7
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L10
	mult	$4,$4,$7
	.set	macro
	.set	reorder

	mult	$15,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sll	$2,$15,2
	.set	macro
	.set	reorder

$L10:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
	.align	2
	.p2align 3,,7
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$7,$7,$4
	andi	$5,$5,0xff
	and	$4,$4,$7
	and	$4,$4,$5
	and	$4,$4,$6
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f8
	.size	f8, .-f8
