	.file	1 "sched-products.c"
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
	addu	$15,$5,$7
	mult	$15,$6
	madd	$0,$5,$7
	madd	$5,$5,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$5
	.set	macro
	.set	reorder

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
	mult1	$14,$5,$6
	mult	$13,$5,$5
	mult1	$12,$6,$6
	mult	$15,$7,$7
	mult1	$5,$5,$7
	sw	$13,12($4)
	mult	$6,$6,$7
	sw	$15,20($4)
	sw	$14,0($4)
	sw	$12,16($4)
	sw	$5,8($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$6,4($4)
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
	mult	$15,$5,$6
	mult1	$14,$6,$7
	mult	$13,$5,$7
	addu	$6,$6,4
	sw	$15,0($4)
	sll	$5,$5,1
	sw	$14,4($4)
	addu	$7,$7,5
	sw	$13,8($4)
	sw	$7,20($4)
	sw	$5,12($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$6,16($4)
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
	mult1	$15,$5,$6
	sw	$0,12($4)
	mult	$14,$6,$6
	addu	$5,$5,$7
	sw	$15,0($4)
	mult	$6,$6,$7
	sw	$5,8($4)
	sw	$14,16($4)
	addu	$7,$7,5
	sw	$6,4($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$7,20($4)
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
	div	$0,$5,$6
	.set	noreorder
	beql	$6,$0,1f
	break	7
1:
	.set	reorder
	sw	$0,12($4)
	mflo	$13
	addu	$5,$5,$7
	mult	$15,$6,$7
	sw	$5,8($4)
	mult	$14,$6,$6
	sw	$13,0($4)
	addu	$7,$7,5
	sw	$15,4($4)
	sw	$7,20($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$14,16($4)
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
	div	$0,$5,$6
	addu	$15,$7,5
	.set	noreorder
	beql	$6,$0,1f
	break	7
1:
	.set	reorder
	mflo	$14
	addu	$5,$5,$7
	div	$0,$6,$7
	sw	$14,0($4)
	sw	$15,20($4)
	sw	$5,8($4)
	sw	$0,12($4)
	mflo	$13
	mult	$6,$6,$6
	sw	$13,4($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$6,16($4)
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
	mult	$5,$6
	mult1	$15,$6,$6
	addu	$14,$7,5
	sd	$14,40($4)
	.set	noat
	pmfhl.lw	$at
	move	$14,$at
	.set	at
	mult1	$6,$7
	mult	$7,$7
	move $15,$15
	sd	$14,0($4)
	sd	$15,32($4)
	addu	$5,$5,$7
	sd	$5,16($4)
	.set	noat
	pmfhl.lw	$at
	pcpyud	$at,$at,$0
	move	$14,$at
	.set	at
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	sd	$14,8($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$15,24($4)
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
	mult	$9,$5,$6
	lw	$15,36($4)
	lw	$12,40($4)
	addu	$13,$5,3
	lw	$10,28($4)
	lw	$11,32($4)
	mult	$12,$7,$12
	mult1	$6,$6,$15
	lw	$14,44($4)
	mult	$10,$10,$7
	sw	$13,24($4)
	mult1	$11,$11,$5
	sw	$9,0($4)
	addu	$12,$12,$14
	sll	$15,$5,3
	sw	$6,16($4)
	subu	$15,$15,$5
	sw	$10,8($4)
	sw	$15,4($4)
	sw	$11,12($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$12,20($4)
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
	addu	$6,$6,-1
	li	$15,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	beq	$6,$15,$L16
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$15,16($4)
	li	$7,-1			# 0xffffffffffffffff
	lw	$14,28($5)
	mult	$8,$15,$14
$L13:
	sll	$15,$6,2
	addu	$11,$15,$5
	addu	$6,$6,-1
	addu	$15,$15,$4
	lw	$10,12($11)
	lw	$14,8($15)
	lw	$13,4($15)
	lw	$12,0($15)
	mult	$14,$14,$10
	lw	$9,4($11)
	lw	$15,0($11)
	mult	$13,$13,$9
	mult	$12,$12,$15
	addu	$14,$2,$14
	addu	$13,$8,$13
	addu	$14,$14,$13
	.set	noreorder
	.set	nomacro
	bne	$6,$7,$L13
	addu	$2,$14,$12
	.set	macro
	.set	reorder

$L16:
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
	addu	$11,$6,$7
	mult	$14,$5,$6
	mult	$11,$11,$5
	mult	$12,$5,$7
	mult1	$15,$7,$7
	mult1	$13,$6,$7
	addu	$14,$14,1
	addu	$5,$5,$6
	sw	$14,0($4)
	mult	$5,$5,$7
	addu	$15,$15,$6
	addu	$11,$11,4
	sw	$15,20($4)
	addu	$13,$13,2
	sw	$11,16($4)
	addu	$12,$12,3
	sw	$13,4($4)
	sw	$12,8($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$5,12($4)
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
	mult	$6,$6
	mult1	$7,$7
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	sd	$15,32($4)
	mult	$5,$5
	.set	noat
	pmfhl.lw	$at
	pcpyud	$at,$at,$0
	move	$15,$at
	.set	at
	sd	$15,24($4)
	mult1	$5,$6
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	sd	$15,40($4)
	mult	$6,$7
	.set	noat
	pmfhl.lw	$at
	pcpyud	$at,$at,$0
	move	$15,$at
	.set	at
	sd	$15,0($4)
	mult1	$5,$7
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	sd	$15,8($4)
	.set	noat
	pmfhl.lw	$at
	pcpyud	$at,$at,$0
	move	$15,$at
	.set	at
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$15,16($4)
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
	mult	$12,$6,$6
	mult	$15,$5,$5
	mult1	$13,$7,$7
	mult1	$14,$5,$7
	mult	$5,$6
	move $15,$15
	sd	$15,40($4)
	move $12,$12
	mult1	$6,$7
	move $13,$13
	move $14,$14
	sd	$13,24($4)
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	sd	$14,16($4)
	sd	$15,0($4)
	sd	$12,32($4)
	.set	noat
	pmfhl.lw	$at
	pcpyud	$at,$at,$0
	move	$15,$at
	.set	at
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$15,8($4)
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
	mult1	$13,$7,$7
	mult1	$14,$6,$7
	mult	$12,$6,$6
	mult	$15,$5,$5
	mult	$7,$5,$7
	move $13,$13
	move $15,$15
	sd	$13,24($4)
	sd	$15,40($4)
	move $12,$12
	move $14,$14
	sd	$12,32($4)
	mult	$5,$6
	move $7,$7
	sd	$14,8($4)
	sd	$7,16($4)
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$15,0($4)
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
	mult	$13,$6,$6
	mult1	$14,$5,$7
	sll	$15,$5,1
	move $15,$15
	sd	$15,40($4)
	mult	$5,$6
	sll	$7,$7,1
	move $7,$7
	move $14,$14
	move $13,$13
	sd	$14,16($4)
	sd	$7,24($4)
	xor	$5,$5,$6
	sd	$13,32($4)
	move $5,$5
	.set	noat
	pmfhl.lw	$at
	move	$12,$at
	.set	at
	sd	$5,8($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$12,0($4)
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
	addu	$6,$6,-1
	li	$15,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	beq	$6,$15,$L29
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$15,16($4)
	li	$7,-1			# 0xffffffffffffffff
	lw	$14,28($5)
	mult	$15,$15,$14
	move $8,$15
$L26:
	sll	$13,$6,2
	addu	$11,$13,$5
	addu	$6,$6,-1
	addu	$13,$13,$4
	lw	$10,12($11)
	lw	$12,8($13)
	lw	$15,0($13)
	mult	$12,$10
	lw	$9,0($11)
	lw	$14,4($13)
	.set	noat
	pmfhl.lw	$at
	move	$12,$at
	.set	at
	lw	$10,4($11)
	mult	$15,$9
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	mult	$14,$14,$10
	daddu	$15,$2,$15
	daddu	$12,$14,$12
	daddu	$15,$15,$12
	.set	noreorder
	.set	nomacro
	bne	$6,$7,$L26
	daddu	$2,$15,$8
	.set	macro
	.set	reorder

$L29:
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
	mult	$4,$5
	madd	$0,$6,$7
	madd	$0,$4,$7
	.set	noat
	pmfhl.lw	$at
	move	$2,$at
	.set	at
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
	li	$15,12			# 0xc
	li	$14,100			# 0x64
	div	$0,$4,$15
	li	$13,10			# 0xa
	li	$12,7			# 0x7
	.set	noreorder
	beql	$15,$0,1f
	break	7
1:
	.set	reorder
	mflo	$4
	div	$0,$7,$14
	mflo	$7
	div	$0,$6,$13
	addu	$4,$4,$7
	mflo	$6
	div	$0,$5,$12
	mflo	$5
	addu	$6,$6,$5
	addu	$4,$4,$6
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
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
	li	$15,12			# 0xc
	li	$13,100			# 0x64
	.set	noreorder
	beql	$15,$0,1f
	break	7
1:
	.set	reorder
	li	$9,10			# 0xa
	li	$10,7			# 0x7
	lw	$2,0($4)
	lw	$12,12($4)
	div	$0,$2,$15
	lw	$11,8($4)
	lw	$14,4($4)
	lw	$8,28($4)
	lw	$7,20($4)
	mflo	$2
	lw	$15,16($4)
	div	$0,$12,$13
	mult1	$15,$15,$7
	mflo	$12
	lw	$13,24($4)
	div	$0,$11,$9
	mflo	$11
	div	$0,$14,$10
	addu	$12,$12,$11
	mflo	$14
	mult	$13,$13,$8
	addu	$14,$14,$15
	addu	$2,$2,$13
	addu	$2,$2,$12
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$14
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
	li	$14,12			# 0xc
	li	$9,10			# 0xa
	.set	noreorder
	beql	$14,$0,1f
	break	7
1:
	.set	reorder
	lw	$15,0($4)
	li	$13,7			# 0x7
	lw	$11,4($4)
	div	$0,$15,$14
	lw	$12,8($4)
	lw	$10,16($4)
	mfhi	$2
	lw	$14,12($4)
	div	$0,$11,$13
	mflo	$11
	div	$0,$12,$9
	mfhi	$15
	mult	$14,$14,$10
	addu	$15,$15,$11
	addu	$2,$2,$14
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$15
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
	li	$14,12			# 0xc
	li	$9,10			# 0xa
	.set	noreorder
	beql	$14,$0,1f
	break	7
1:
	.set	reorder
	lw	$15,0($4)
	li	$13,7			# 0x7
	lw	$11,4($4)
	divu	$0,$15,$14
	lw	$12,8($4)
	lw	$10,16($4)
	mfhi	$2
	lw	$14,12($4)
	divu	$0,$11,$13
	mflo	$11
	divu	$0,$12,$9
	mfhi	$15
	mult	$14,$14,$10
	addu	$15,$15,$11
	addu	$2,$2,$14
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$15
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
	li	$13,3			# 0x3
	li	$14,7			# 0x7
	.set	noreorder
	beql	$13,$0,1f
	break	7
1:
	.set	reorder
	lw	$12,4($4)
	divu	$0,$12,$14
	lw	$15,20($4)
	lw	$11,8($4)
	lw	$10,24($4)
	mflo	$12
	lw	$14,12($4)
	divu	$0,$15,$13
	mfhi	$9
	lw	$13,16($4)
	mult	$11,$11,$14
	lw	$15,0($4)
	sll	$2,$15,1
	addu	$2,$2,$15
	mult	$11,$13
	addu	$2,$2,$9
	madd	$12,$12,$10
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$12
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
	div	$0,$5,$8
	mult1	$6,$7
	dli	$2,0x1		# 1
	mflo	$15
	mult	$5,$6
	move $15,$15
	.set	noat
	pmfhl.lw	$at
	move	$14,$at
	.set	at
	sd	$14,0($4)
	mult	$7,$8
	.set	noat
	pmfhl.lw	$at
	pcpyud	$at,$at,$0
	move	$14,$at
	.set	at
	sd	$14,8($4)
	.set	noreorder
	beql	$8,$0,1f
	break	7
1:
	.set	reorder
	.set	noat
	pmfhl.lw	$at
	move	$14,$at
	.set	at
	sd	$15,16($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$14,24($4)
	.set	macro
	.set	reorder

	.end	f21
	.size	f21, .-f21
	.align	2
	.p2align 3,,7
	.globl	f22
	.ent	f22
f22:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$5,$8
	mult1	$5,$6
	dli	$2,0x1		# 1
	mflo	$15
	div	$0,$7,$8
	move $15,$15
	mflo	$14
	mult	$6,$7
	move $14,$14
	.set	noat
	pmfhl.lw	$at
	move	$13,$at
	.set	at
	sd	$13,8($4)
	.set	noat
	pmfhl.lw	$at
	pcpyud	$at,$at,$0
	move	$13,$at
	.set	at
	sd	$13,0($4)
	.set	noreorder
	beql	$8,$0,1f
	break	7
1:
	.set	reorder
	sd	$15,16($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$14,24($4)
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
	div	$0,$5,$6
	dli	$2,0x1		# 1
	mflo	$12
	mult	$5,$6
	move $12,$12
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	div	$0,$7,$8
	daddu	$15,$7,$15
	sd	$15,0($4)
	mflo	$13
	mult	$6,$7
	move $13,$13
	.set	noat
	pmfhl.lw	$at
	move	$14,$at
	.set	at
	mult	$5,$7
	daddu	$14,$8,$14
	sd	$14,8($4)
	.set	noat
	pmfhl.lw	$at
	move	$7,$at
	.set	at
	mult	$5,$5,$6
	daddiu	$7,$7,7
	sd	$7,16($4)
	move $5,$5
	sd	$5,24($4)
	.set	noreorder
	beql	$6,$0,1f
	break	7
1:
	.set	reorder
	sd	$12,32($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$13,40($4)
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
	mult	$5,$6
	dli	$2,0x1		# 1
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	mult	$6,$7
	sd	$15,0($4)
	daddu	$14,$5,$15
	daddiu	$13,$15,4
	sd	$14,40($4)
	sd	$13,16($4)
	.set	noat
	pmfhl.lw	$at
	move	$6,$at
	.set	at
	mult	$5,$7
	daddiu	$12,$6,5
	sd	$12,24($4)
	sd	$6,8($4)
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$15,32($4)
	.set	macro
	.set	reorder

	.end	f24
	.size	f24, .-f24
	.align	2
	.p2align 3,,7
	.globl	f25
	.ent	f25
f25:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x00070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	move	$25,$0
	sd	$16,0($sp)
	move	$2,$0
	sd	$17,8($sp)
	addu	$24,$6,-1
	sd	$18,16($sp)
	move	$16,$5
	li	$15,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	beq	$24,$15,$L46
	move	$17,$4
	.set	macro
	.set	reorder

	li	$18,-1			# 0xffffffffffffffff
$L44:
	sll	$15,$24,2
	addu	$13,$15,$16
	addu	$24,$24,-1
	addu	$15,$15,$17
	lw	$14,32($13)
	lw	$5,28($15)
	lw	$11,0($15)
	mult	$5,$5,$14
	lw	$10,0($13)
	lw	$12,4($15)
	lw	$8,8($15)
	lw	$9,12($13)
	mult	$11,$10
	lw	$14,4($13)
	lw	$3,28($13)
	lw	$4,36($13)
	lw	$6,20($13)
	.set	noat
	pmfhl.lw	$at
	move	$11,$at
	.set	at
	lw	$10,16($15)
	mult	$12,$12,$14
	lw	$7,24($13)
	mult	$8,$9
	lw	$14,36($15)
	daddu	$11,$12,$11
	lw	$12,24($15)
	.set	noat
	pmfhl.lw	$at
	move	$8,$at
	.set	at
	lw	$9,20($15)
	mult	$10,$10,$3
	mult	$14,$4
	daddu	$8,$10,$8
	xor	$11,$11,$8
	daddu	$25,$25,$11
	.set	noat
	pmfhl.lw	$at
	move	$14,$at
	.set	at
	mult	$9,$9,$6
	mult	$12,$7
	daddu	$14,$9,$14
	.set	noat
	pmfhl.lw	$at
	move	$12,$at
	.set	at
	daddu	$12,$5,$12
	xor	$14,$14,$12
	.set	noreorder
	.set	nomacro
	bne	$24,$18,$L44
	dsubu	$2,$2,$14
	.set	macro
	.set	reorder

$L46:
	ld	$16,0($sp)
	xor	$2,$25,$2
	ld	$17,8($sp)
	ld	$18,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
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
	mult	$6,$7
	dli	$2,0x1		# 1
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	mult	$14,$7,$8
	mult	$5,$6
	dsubu	$15,$15,$14
	.set	noat
	pmfhl.lw	$at
	move	$6,$at
	.set	at
	mult	$7,$5,$7
	mult	$5,$5,$8
	daddu	$6,$7,$6
	xor	$6,$6,$15
	dsll	$6,$6,32
	dsra	$6,$6,32
	sw	$6,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$5,4($4)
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
	mult	$6,$7
	sll	$15,$5,2
	addu	$15,$15,$4
	dli	$2,0x1		# 1
	lw	$14,0($15)
	.set	noat
	pmfhl.lw	$at
	move	$13,$at
	.set	at
	mult	$5,$6
	.set	noat
	pmfhl.lw	$at
	move	$5,$at
	.set	at
	mult	$14,$14,$7
	move $14,$14
	dsubu	$13,$13,$14
	daddu	$5,$5,$14
	xor	$5,$5,$13
	dsll	$5,$5,32
	dsra	$5,$5,32
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$5,0($4)
	.set	macro
	.set	reorder

	.end	f27
	.size	f27, .-f27
