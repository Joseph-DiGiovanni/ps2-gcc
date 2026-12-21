	.file	1 "madd-extend.c"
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
	mult	$4,$5
	madd	$0,$6,$7
	.set	noat
	pmfhl.lw	$at
	move	$2,$at
	.set	at
	j	$31
	.end	f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)
	lw	$13,0($5)
	lw	$14,4($4)
	mult	$2,$13
	lw	$12,4($5)
	lw	$15,8($4)
	.set	noat
	pmfhl.lw	$at
	move	$2,$at
	.set	at
	lw	$13,8($5)
	mult	$14,$12
	.set	noat
	pmfhl.lw	$at
	move	$14,$at
	.set	at
	mult	$15,$13
	daddu	$2,$2,$14
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	.set	noreorder
	.set	nomacro
	j	$31
	daddu	$2,$2,$15
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	multu	$4,$5
	.set	noat
	pmfhl.lw	$at
	move	$4,$at
	.set	at
	daddu	$4,$4,$6
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$15,88			# 0x58
	mult	$4,$15
	.set	noat
	pmfhl.lw	$at
	move	$4,$at
	.set	at
	daddu	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	move	$15,$4
	subu	$sp,$sp,16
	lw	$4,0($6)
	move $15,$15
	sd	$16,0($sp)
	sd	$31,8($sp)
	daddu	$4,$5,$4
	move	$16,$6
	.set	noreorder
	.set	nomacro
	jal	__muldi3
	move	$5,$15
	.set	macro
	.set	reorder

	lw	$15,4($16)
	li	$14,15			# 0xf
	ld	$31,8($sp)
	mult	$15,$14
	ld	$16,0($sp)
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	daddu	$2,$2,$15
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f5
