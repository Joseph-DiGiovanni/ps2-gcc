	.file	1 "madd-unsigned.c"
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
	multu	$4,$4
	maddu	$0,$5,$5
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	.set	noreorder
	.set	nomacro
	j	$31
	daddu	$2,$6,$15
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
	mult	$4,$4
	maddu	$0,$5,$5
	.set	noat
	pmfhl.lw	$at
	move	$15,$at
	.set	at
	.set	noreorder
	.set	nomacro
	j	$31
	daddu	$2,$6,$15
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
	lui	$15,%hi(gi) # high
	multu	$6,$5
	addiu	$15,$15,%lo(gi) # low
	lw	$15,0($15)
	madd	$0,$15,$4
	.set	noat
	pmfhl.lw	$at
	move	$2,$at
	.set	at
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
	lui	$15,%hi(p) # high
	mult	$4,$5
	addiu	$15,$15,%lo(p) # low
	lw	$15,0($15)
	lw	$14,4($15)
	lui	$15,%hi(p) # high
	addiu	$15,$15,%lo(p) # low
	lw	$15,0($15)
	lw	$15,8($15)
	madd	$0,$14,$15
	.set	noat
	pmfhl.lw	$at
	move	$2,$at
	.set	at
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
	lui	$14,%hi(gi) # high
	mult	$4,$5
	addiu	$14,$14,%lo(gi) # low
	lw	$15,0($14)
	lui	$14,%hi(gj) # high
	addiu	$14,$14,%lo(gj) # low
	lw	$14,0($14)
	madd	$0,$15,$14
	.set	noat
	pmfhl.lw	$at
	move	$2,$at
	.set	at
	j	$31
	.end	f5
	.size	f5, .-f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	lui	$15,%hi(up) # high
	sd	$31,0($sp)
	dsll	$4,$4,32
	dsll	$5,$5,32
	dsrl	$4,$4,32
	lw	$14,%lo(up)($15)
	dsrl	$5,$5,32
	lwu	$15,0($14)
	.set	noreorder
	.set	nomacro
	jal	__muldi3
	daddu	$4,$4,$15
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
