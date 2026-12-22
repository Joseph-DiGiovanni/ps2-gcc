	.file	1 "trapv.c"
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
	add	$4,$4,$5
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
	sub	$4,$4,$5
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
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	__mulvsi3
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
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
	sub	$4,$0,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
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
	.set	noreorder
	bltzl	$4,1f
	sub	$4,$0,$4
1:
	.set	reorder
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
	.set	noreorder
	bltzl	$4,1f
	sub	$4,$0,$4
1:
	.set	reorder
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
	add	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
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
	add	$4,$4,-1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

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
	li	$15,65536			# 0x10000
	ori	$15,$15,0x86a0
	add	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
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
	li	$15,-131072			# 0xfffffffffffe0000
	ori	$15,$15,0x7960
	add	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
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
	sll	$4,$4,2
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f11
	.size	f11, .-f11
	.align	2
	.p2align 3,,7
	.globl	f12
	.ent	f12
f12:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	__mulvsi3
	li	$5,7			# 0x7
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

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
	li	$15,7			# 0x7
	div	$0,$4,$15
	.set	noreorder
	beql	$15,$0,1f
	break	7
1:
	.set	reorder
	.set	noreorder
	.set	nomacro
	j	$31
	mflo	$2
	.set	macro
	.set	reorder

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
	slt	$14,$4,0
	addu	$15,$4,3
	movz	$15,$4,$14
	sra	$2,$15,2
	sll	$14,$2,2
	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$4,$14
	.set	macro
	.set	reorder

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
	move	$2,$4
	add	$4,$4,1
	j	$31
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
	lw	$2,0($4)
	add	$2,$2,1
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,0($4)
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
	sll	$5,$5,2
	addu	$5,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,0($5)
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
	sll	$5,$5,2
	addu	$5,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,4($5)
	.set	macro
	.set	reorder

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
	lw	$15,12($4)
	add	$15,$15,5
	lw	$2,16($4)
	sw	$15,12($4)
	add	$2,$2,-6
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,16($4)
	.set	macro
	.set	reorder

	.end	f19
	.size	f19, .-f19
	.align	2
	.p2align 3,,7
	.globl	f20
	.ent	f20
f20:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dadd	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f20
	.size	f20, .-f20
	.align	2
	.p2align 3,,7
	.globl	f21
	.ent	f21
f21:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dsub	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f21
	.size	f21, .-f21
	.align	2
	.p2align 3,,7
	.globl	f22
	.ent	f22
f22:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	__mulvdi3
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f22
	.size	f22, .-f22
	.align	2
	.p2align 3,,7
	.globl	f23
	.ent	f23
f23:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dsub	$4,$0,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f23
	.size	f23, .-f23
	.align	2
	.p2align 3,,7
	.globl	f24
	.ent	f24
f24:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	bltzl	$4,1f
	dsub	$4,$0,$4
1:
	.set	reorder
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f24
	.size	f24, .-f24
	.align	2
	.p2align 3,,7
	.globl	f25
	.ent	f25
f25:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	bltzl	$4,1f
	dsub	$4,$0,$4
1:
	.set	reorder
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f25
	.size	f25, .-f25
	.align	2
	.p2align 3,,7
	.globl	f26
	.ent	f26
f26:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	daddi	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f26
	.size	f26, .-f26
	.align	2
	.p2align 3,,7
	.globl	f27
	.ent	f27
f27:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dli	$15,0x10000		# 65536
	ori	$15,$15,0x86a0
	dadd	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f27
	.size	f27, .-f27
	.align	2
	.p2align 3,,7
	.globl	f28
	.ent	f28
f28:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dli	$15,0xfffffffffffe0000		# -131072
	ori	$15,$15,0x7960
	dadd	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f28
	.size	f28, .-f28
	.align	2
	.p2align 3,,7
	.globl	f29
	.ent	f29
f29:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,16
	sll	$5,$5,16
	sra	$5,$5,16
	sra	$4,$4,16
	add	$4,$4,$5
	sll	$4,$4,16
	sra	$4,$4,16
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f29
	.size	f29, .-f29
	.align	2
	.p2align 3,,7
	.globl	f30
	.ent	f30
f30:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,24
	sll	$5,$5,24
	sra	$5,$5,24
	sra	$4,$4,24
	sub	$4,$4,$5
	sll	$4,$4,24
	sra	$4,$4,24
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f30
	.size	f30, .-f30
