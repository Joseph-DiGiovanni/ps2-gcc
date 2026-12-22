	.file	1 "soft-float-2.c"
	.section .mdebug.eabi64
	.previous
	.sdata
	.align	2
$LC0:
	.word	1055286886
	.text
	.align	2
	.p2align 3,,7
	.globl	f0
	.ent	f0
f0:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi($LC0) # high
	addiu	$15,$15,%lo($LC0) # low
	.set	noreorder
	.set	nomacro
	j	$31
	l.s	$f0,0($15)
	.set	macro
	.set	reorder

	.end	f0
	.size	f0, .-f0
	.sdata
	.align	2
$LC1:
	.word	1065353216
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi($LC1) # high
	addiu	$15,$15,%lo($LC1) # low
	.set	noreorder
	.set	nomacro
	j	$31
	l.s	$f0,0($15)
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.sdata
	.align	2
$LC2:
	.word	1055286886
	.text
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi($LC2) # high
	addiu	$15,$15,%lo($LC2) # low
	l.s	$f0,0($15)
	.set	noreorder
	.set	nomacro
	j	$31
	s.s	$f0,0($4)
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.sdata
	.align	2
$LC3:
	.word	1055286886
	.text
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi($LC3) # high
	addiu	$15,$15,%lo($LC3) # low
	l.s	$f1,0($15)
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f1
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.sdata
	.align	2
$LC4:
	.word	1055286886
	.text
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f0,$f12,$f12
	lui	$15,%hi($LC4) # high
	addiu	$15,$15,%lo($LC4) # low
	l.s	$f1,0($15)
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f1
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.sdata
	.align	3
$LC5:
	.word	-858993459
	.word	1071434956
	.text
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	lui	$15,%hi($LC5) # high
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	dpmul
	ld	$5,%lo($LC5)($15)
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
	.sdata
	.align	3
$LC6:
	.word	-1073741824
	.word	1071434956
	.align	2
$LC7:
	.word	1055286886
	.text
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	lui	$15,%hi($LC6) # high
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	ld	$4,%lo($LC6)($15)
	.set	macro
	.set	reorder

	lui	$15,%hi($LC7) # high
	ld	$31,0($sp)
	addiu	$15,$15,%lo($LC7) # low
	l.s	$f0,0($15)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
	.sdata
	.align	2
$LC8:
	.word	1055286886
	.text
	.align	2
	.p2align 3,,7
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$4,$4,-1
	li	$15,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	beq	$4,$15,$L14
	mtc1	$0,$f1
	.set	macro
	.set	reorder

	lui	$14,%hi($LC8) # high
	addiu	$14,$14,%lo($LC8) # low
	l.s	$f0,0($14)
	mul.s	$f12,$f12,$f0
$L12:
	addu	$4,$4,-1
	.set	noreorder
	.set	nomacro
	bne	$4,$15,$L12
	add.s	$f1,$f1,$f12
	.set	macro
	.set	reorder

$L14:
	.set	noreorder
	.set	nomacro
	j	$31
	mov.s	$f0,$f1
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
	.sdata
	.align	2
$LC9:
	.word	1055286886
	.text
	.align	2
	.p2align 3,,7
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi($LC9) # high
	addiu	$15,$15,%lo($LC9) # low
	l.s	$f1,0($15)
	c.lt.s	$f12,$f1
	.set	noreorder
	.set	nomacro
	bc1t	$L19
	mov.s	$f0,$f12
	.set	macro
	.set	reorder

	mov.s	$f0,$f1
$L19:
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
	.set	noreorder
	.set	nomacro
	j	$31
	neg.s	$f0,$f12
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
	mtc1	$0,$f0
	c.lt.s	$f12,$f0
	.set	noreorder
	.set	nomacro
	bc1tl	$L22
	neg.s	$f12,$f12
	.set	macro
	.set	reorder

$L22:
	.set	noreorder
	.set	nomacro
	j	$31
	mov.s	$f0,$f12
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
	mtc1	$4,$f0
	.set	noreorder
	.set	nomacro
	j	$31
	cvt.s.w $f0,$f0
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
	cvt.w.s $f0,$f12
	.set	noreorder
	.set	nomacro
	j	$31
	mfc1	$2,$f0
	.set	macro
	.set	reorder

	.end	f12
	.size	f12, .-f12
	.align	2
	.p2align 3,,7
	.globl	f13
	.ent	f13
f13:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	fptodp
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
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
	l.s	$f1,0($4)
	l.s	$f0,4($4)
	mula.s	$f1,$f12
	.set	noreorder
	.set	nomacro
	j	$31
	madd.s	$f0,$f0,$f12
	.set	macro
	.set	reorder

	.end	f14
	.size	f14, .-f14
