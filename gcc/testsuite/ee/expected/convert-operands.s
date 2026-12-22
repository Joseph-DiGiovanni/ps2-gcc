	.file	1 "convert-operands.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f0
	.ent	f0
f0:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$2,$6,$4
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L3
	subu	$15,$5,$4
	.set	macro
	.set	reorder

	addu	$2,$2,$15
$L3:
	j	$31
	.end	f0
	.size	f0, .-f0
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$6,$6,$4
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L5
	subu	$15,$5,$4
	.set	macro
	.set	reorder

	addu	$6,$6,$15
$L5:
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$6,gu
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
	subu	$2,$6,$4
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L8
	subu	$15,$5,$4
	.set	macro
	.set	reorder

	addu	$2,$2,$15
$L8:
	j	$31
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
	subu	$2,$6,$4
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L11
	subu	$15,$5,$4
	.set	macro
	.set	reorder

	addu	$2,$2,$15
$L11:
	j	$31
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
	subu	$2,$6,$4
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L14
	subu	$15,$5,$4
	.set	macro
	.set	reorder

	addu	$2,$2,$15
$L14:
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
	move	$2,$6
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L17
	subu	$15,$5,$4
	.set	macro
	.set	reorder

	addu	$2,$6,$15
$L17:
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
	move	$2,$6
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L20
	subu	$15,$5,$4
	.set	macro
	.set	reorder

	addu	$2,$6,$15
$L20:
	j	$31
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
	move	$2,$6
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L23
	subu	$15,$5,$4
	.set	macro
	.set	reorder

	addu	$2,$6,$15
$L23:
	j	$31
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
	move	$2,$6
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L27
	subu	$15,$5,$4
	.set	macro
	.set	reorder

	addu	$2,$15,$6
$L27:
	j	$31
	.end	f8
	.size	f8, .-f8
	.align	2
	.p2align 3,,7
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$6,$6,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	f9
	.size	f9, .-f9
	.align	2
	.p2align 3,,7
	.globl	f10
	.ent	f10
f10:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$6,$6,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	f10
	.size	f10, .-f10
	.align	2
	.p2align 3,,7
	.globl	f11
	.ent	f11
f11:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$6,$6,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	f11
	.size	f11, .-f11
	.align	2
	.p2align 3,,7
	.globl	f12
	.ent	f12
f12:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L40
	mult	$2,$6,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

$L40:
	j	$31
	.end	f12
	.size	f12, .-f12
	.align	2
	.p2align 3,,7
	.globl	f13
	.ent	f13
f13:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L44
	mult	$2,$6,$4
	.set	macro
	.set	reorder

	sll	$15,$2,1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$15,$2
	.set	macro
	.set	reorder

$L44:
	j	$31
	.end	f13
	.size	f13, .-f13
	.align	2
	.p2align 3,,7
	.globl	f14
	.ent	f14
f14:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L48
	mult	$2,$6,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$0,$2
	.set	macro
	.set	reorder

$L48:
	j	$31
	.end	f14
	.size	f14, .-f14
	.align	2
	.p2align 3,,7
	.globl	f15
	.ent	f15
f15:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	f15
	.size	f15, .-f15
	.align	2
	.p2align 3,,7
	.globl	f16
	.ent	f16
f16:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f16
	.size	f16, .-f16
	.align	2
	.p2align 3,,7
	.globl	f17
	.ent	f17
f17:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	.end	f17
	.size	f17, .-f17
	.align	2
	.p2align 3,,7
	.globl	f18
	.ent	f18
f18:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L57
	mult	$2,$6,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

$L57:
	j	$31
	.end	f18
	.size	f18, .-f18
	.align	2
	.p2align 3,,7
	.globl	f19
	.ent	f19
f19:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L59
	mult	$15,$6,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$15,$4
	.set	macro
	.set	reorder

$L59:
	.set	noreorder
	.set	nomacro
	j	$31
	move $2,$15
	.set	macro
	.set	reorder

	.end	f19
	.size	f19, .-f19

	.comm	gu,4,4
