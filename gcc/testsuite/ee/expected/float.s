	.file	1 "float.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	dot
	.ent	dot
dot:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	l.s	$f1,0($4)
	l.s	$f0,0($5)
	l.s	$f4,4($4)
	l.s	$f2,4($5)
	mula.s	$f1,$f0
	l.s	$f5,8($4)
	l.s	$f3,8($5)
	madda.s	$f4,$f2
	l.s	$f0,12($4)
	l.s	$f1,12($5)
	madda.s	$f5,$f3
	.set	noreorder
	.set	nomacro
	j	$31
	madd.s	$f0,$f0,$f1
	.set	macro
	.set	reorder

	.end	dot
	.size	dot, .-dot
	.align	2
	.p2align 3,,7
	.globl	less
	.ent	less
less:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.lt.s	$f12,$f13
	.set	noreorder
	.set	nomacro
	bc1t	$L4
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	move	$2,$0
$L4:
	j	$31
	.end	less
	.size	less, .-less
	.align	2
	.p2align 3,,7
	.globl	toint
	.ent	toint
toint:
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

	.end	toint
	.size	toint, .-toint
	.align	2
	.p2align 3,,7
	.globl	touns
	.ent	touns
touns:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	fptoui
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	touns
	.size	touns, .-touns
	.align	2
	.p2align 3,,7
	.globl	tofloat
	.ent	tofloat
tofloat:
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

	.end	tofloat
	.size	tofloat, .-tofloat
	.sdata
	.align	2
$LC0:
	.word	1036831949
	.text
	.align	2
	.p2align 3,,7
	.globl	ftenth
	.ent	ftenth
ftenth:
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

	.end	ftenth
	.size	ftenth, .-ftenth
	.align	2
	.p2align 3,,7
	.globl	max
	.ent	max
max:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.lt.s	$f13,$f12
	.set	noreorder
	.set	nomacro
	bc1t	$L13
	mov.s	$f0,$f12
	.set	macro
	.set	reorder

	mov.s	$f0,$f13
$L13:
	j	$31
	.end	max
	.size	max, .-max
	.align	2
	.p2align 3,,7
	.globl	quot
	.ent	quot
quot:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	nop
	nop
	div.s	$f0,$f12,$f13
	.set	reorder
	j	$31
	.end	quot
	.size	quot, .-quot
	.align	2
	.p2align 3,,7
	.globl	dadd
	.ent	dadd
dadd:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	dpadd
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	dadd
	.size	dadd, .-dadd
	.align	2
	.p2align 3,,7
	.globl	zero
	.ent	zero
zero:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sw	$0,8($4)
	sw	$0,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	s.s	$f12,4($4)
	.set	macro
	.set	reorder

	.end	zero
	.size	zero, .-zero
