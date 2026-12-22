	.file	1 "sched-mult1.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$12,112			# 0x70
	li	$10,28			# 0x1c
	mult	$6,$12
	mult1	$4,$12
	lui	$11,%hi(t) # high
	addiu	$8,$11,%lo(t) # low
	madd1	$3,$5,$10
	madd	$9,$7,$10
	addu	$6,$3,$8
	addu	$2,$9,$8
	lw	$3,8($6)
	lw	$4,12($2)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$4
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
	.align	2
	.p2align 3,,7
	.globl	g
	.ent	g
g:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult1	$4,$5
	madd1	$0,$6,$7
	.set	noat
	pmfhl.lw	$at
	pcpyud	$at,$at,$0
	move	$2,$at
	.set	at
	j	$31
	.end	g
	.size	g, .-g

	.comm	t,448,8
