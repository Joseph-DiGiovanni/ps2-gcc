	.file	1 "vu0-reload.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,64,$31		# vars= 16, regs= 5/0, args= 0, extra= 0
	.mask	0x800f0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	lui	$15,%hi(h) # high
	sd	$16,32($sp)
	andi	$14,$4,0x3
	sd	$17,40($sp)
	sll	$14,$14,4
	sq	$18,16($sp)
	addu	$14,$14,$6
	sd	$19,48($sp)
	move	$16,$4
	sd	$31,56($sp)
	move	$17,$6
	move	$19,$7
	lq	$13,%lo(h)($15)
	por	$18,$0,$8
	por	$4,$0,$8
	sq	$13,96($14)
	.set	noreorder
	.set	nomacro
	jal	g
	sq $5,0($sp)
	.set	macro
	.set	reorder

	lqc2 vf4,32($17)
	li	$15,160			# 0xa0
	lqc2 vf3,0($sp)
	mult	$16,$16,$15
	lqc2 vf2,160($19)
	vrsqrt	Q,vf3z,vf4y
	ld	$31,56($sp)
	vaddax ACC,vf3,vf0x
	lui	$15,%hi(x) # high
	qmtc2 $18,vf5
	lw	$15,%lo(x)($15)
	addu	$16,$16,$19
	lq	$18,16($sp)
	qmtc2	$15,vf1
	sq	$2,80($17)
	ld	$19,48($sp)
	ld	$17,40($sp)
	vmsubx.xyzw	vf3,vf3,vf1
	lqc2 vf1,0($16)
	vaddax ACC,vf1,vf0x
	ld	$16,32($sp)
	vmadd.w	vf2,vf4,vf5
	vaddax ACC,vf2,vf0x
	vmsubq.xyzw	vf2,vf3,Q
	qmfc2 $2,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
