	.file	1 "split-clobber.c"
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
	sll	$4,$4,16
	adda.s	$f12,$f12
	sra	$4,$4,16
	mtc1	$4,$f0
	cvt.s.w $f0,$f0
	.set	noreorder
	.set	nomacro
	j	$31
	madd.s	$f0,$f0,$f12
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
	lwc1	$f0,0($4)
	adda.s	$f12,$f12
	cvt.s.w $f0,$f0
	.set	noreorder
	.set	nomacro
	j	$31
	madd.s	$f0,$f0,$f12
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.sdata
	.align	2
$LC0:
	.word	1065353216
	.text
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtc1	$4,$f0
	lui	$15,%hi($LC0) # high
	addiu	$15,$15,%lo($LC0) # low
	cvt.s.w $f0,$f0
	l.s	$f1,0($15)
	add.s	$f0,$f0,$f1
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f12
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
	mtc1	$4,$f0
	cvt.s.w $f0,$f0
	add.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f12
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
	mtc1	$4,$f0
	cvt.s.w $f0,$f0
	mul.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f12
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
	mtc1	$4,$f1
	adda.s	$f12,$f12
	cvt.s.w $f1,$f1
	madd.s	$f0,$f1,$f12
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f1
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
	.sdata
	.align	2
$LC1:
	.word	1073741824
	.text
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi($LC1) # high
	mtc1	$4,$f2
	addiu	$15,$15,%lo($LC1) # low
	l.s	$f1,0($15)
	cvt.s.w $f2,$f2
	add.s	$f0,$f12,$f1
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f2
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
	.sdata
	.align	2
$LC2:
	.word	1073741824
	.text
	.align	2
	.p2align 3,,7
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$16,$4
	.set	macro
	.set	reorder

	mtc1	$2,$f0
	lui	$15,%hi($LC2) # high
	addiu	$15,$15,%lo($LC2) # low
	mtc1	$16,$f2
	cvt.s.w $f0,$f0
	ld	$31,8($sp)
	l.s	$f1,0($15)
	cvt.s.w $f2,$f2
	ld	$16,0($sp)
	add.s	$f0,$f0,$f1
	mul.s	$f0,$f0,$f2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
	.sdata
	.align	2
$LC3:
	.word	1073741824
	.text
	.align	2
	.p2align 3,,7
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtc1	$4,$f0
	lui	$15,%hi($LC3) # high
	addiu	$15,$15,%lo($LC3) # low
	cvt.s.w $f0,$f0
	l.s	$f1,0($15)
	add.s	$f0,$f0,$f1
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f0
	.set	macro
	.set	reorder

	.end	f8
	.size	f8, .-f8
	.align	2
	.p2align 3,,7
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,16,$31		# vars= 0, regs= 1/1, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00100000,-8
	subu	$sp,$sp,16
	s.s	$f20,8($sp)
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	h
	mov.s	$f20,$f12
	.set	macro
	.set	reorder

	adda.s	$f20,$f20
	ld	$31,0($sp)
	madd.s	$f0,$f0,$f20
	l.s	$f20,8($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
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
	l.s	$f0,0($4)
	adda.s	$f12,$f12
	.set	noreorder
	.set	nomacro
	j	$31
	madd.s	$f0,$f0,$f12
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
	l.s	$f1,4($4)
	l.s	$f0,0($4)
	adda.s	$f12,$f12
	mul.s	$f0,$f0,$f1
	.set	noreorder
	.set	nomacro
	j	$31
	madd.s	$f0,$f0,$f12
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
	l.s	$f0,4($4)
	adda.s	$f12,$f12
	mul.s	$f0,$f0,$f12
	.set	noreorder
	.set	nomacro
	j	$31
	madd.s	$f0,$f0,$f12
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
	abs.s	$f0,$f13
	adda.s	$f12,$f12
	.set	noreorder
	.set	nomacro
	j	$31
	madd.s	$f0,$f0,$f12
	.set	macro
	.set	reorder

	.end	f13
	.size	f13, .-f13
