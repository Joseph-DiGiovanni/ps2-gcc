	.file	1 "vu0-moves.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	save
	.ent	save
save:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	qmtc2 $5,vf1
	subu	$sp,$sp,32
	qmtc2 $4,vf2
	sd	$31,16($sp)
	vadd.xyzw	vf2,vf2,vf1
	qmfc2 $4,vf2
	.set	noreorder
	.set	nomacro
	jal	g
	sqc2 vf2,0($sp)
	.set	macro
	.set	reorder

	qmtc2 $2,vf1
	lqc2 vf2,0($sp)
	ld	$31,16($sp)
	vmul.xyzw	vf1,vf1,vf2
	qmfc2 $2,vf1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	save
	.size	save, .-save
	.align	2
	.p2align 3,,7
	.globl	two_zeros
	.ent	two_zeros
two_zeros:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtc1	$0,$f1
	por $15,$0,$4
	l.s	$f0,0($7)
	mov.s	$f2,$f1
	c.lt.s	$f1,$f0
	.set	noreorder
	.set	nomacro
	bc1f	$L8
	qmtc2 $5,vf3
	.set	macro
	.set	reorder

	qmtc2 $4,vf1
	vaddx.xy	vf1,vf3,vf0
	qmfc2 $13,vf1
	mfc1	$14,$f1
$L9:
	vmove vf1,vf3
	qmtc2 $15,vf2
	addu	$7,$7,4
	ctc2	$14,$vi22
	vnop
	add.s	$f1,$f1,$f2
	sq $13,16($6)
	vaddq.xy	vf1,vf2,Q
	sqc2 vf1,0($6)
	l.s	$f0,0($7)
	c.lt.s	$f1,$f0
	.set	noreorder
	.set	nomacro
	bc1t	$L9
	mfc1	$14,$f1
	.set	macro
	.set	reorder

$L8:
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f1,$f2
	.set	macro
	.set	reorder

	.end	two_zeros
	.size	two_zeros, .-two_zeros
	.align	2
	.p2align 3,,7
	.globl	pressure
	.ent	pressure
pressure:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $8,0($4)
	lqc2 vf2,16($4)
	qmtc2 $8,vf1
	lq $14,48($4)
	vadd.xyzw	vf1,vf1,vf2
	lq $15,64($4)
	lqc2 vf3,32($4)
	qmfc2 $12,vf1
	qmtc2 $14,vf1
	sq $12,0($4)
	vmax.xyzw	vf1,vf2,vf1
	qmtc2 $15,vf2
	qmfc2 $13,vf1
	vmini.xyzw	vf2,vf3,vf2
	qmtc2 $15,vf1
	sq $13,48($4)
	qmfc2 $10,vf2
	qmtc2 $8,vf2
	sq $10,64($4)
	vmul.xyzw	vf1,vf1,vf2
	qmfc2 $15,vf1
	qmtc2 $14,vf1
	sq $15,32($4)
	vsub.xyzw	vf3,vf3,vf1
	.set	noreorder
	.set	nomacro
	j	$31
	sqc2 vf3,16($4)
	.set	macro
	.set	reorder

	.end	pressure
	.size	pressure, .-pressure
	.align	2
	.p2align 3,,7
	.globl	pair
	.ent	pair
pair:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $5,vf1
	neg.s	$f0,$f12
	lw	$15,12($4)
	vaddy.xyzw	vf2,vf0,vf1y
	qmtc2	$15,vf3
	mul.s	$f12,$f12,$f13
	s.s	$f0,8($4)
	vaddx.xyzw	vf1,vf1,vf3
	qmfc2	$15,vf2
	s.s	$f12,0($4)
	sw	$15,4($4)
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	pair
	.size	pair, .-pair
