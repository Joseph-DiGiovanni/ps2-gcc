	.file	1 "hard-float.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	add
	.ent	add
add:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	add.d	$f0,$f12,$f14
	.set	macro
	.set	reorder

	.end	add
	.align	2
	.globl	sub
	.ent	sub
sub:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	cvt.d.s	$f0,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	sub.d	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	sub
	.align	2
	.globl	mul
	.ent	mul
mul:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f14
	.set	macro
	.set	reorder

	.end	mul
	.align	2
	.globl	quo
	.ent	quo
quo:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	div.d	$f0,$f12,$f14
	.set	macro
	.set	reorder

	.end	quo
	.align	2
	.globl	neg
	.ent	neg
neg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	neg.d	$f0,$f12
	.set	macro
	.set	reorder

	.end	neg
	.align	2
	.globl	negf
	.ent	negf
negf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	neg.s	$f0,$f12
	.set	macro
	.set	reorder

	.end	negf
	.align	2
	.globl	cmp
	.ent	cmp
cmp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.lt.d	$f12,$f14
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L8
	li	$2,1			# 0x00000001
	.set	macro
	.set	reorder

	move	$2,$0
$L8:
	c.eq.d	$f12,$f14
	#nop
	bc1f	$L9
	addu	$2,$2,2
$L9:
	c.le.d	$f14,$f12
	#nop
	bc1f	$L10
	addu	$2,$2,4
$L10:
	c.eq.d	$f12,$f14
	#nop
	bc1t	$L12
	addu	$2,$2,8
$L12:
	j	$31
	.end	cmp
	.align	2
	.globl	cmpf
	.ent	cmpf
cmpf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.lt.s	$f12,$f14
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L14
	li	$2,1			# 0x00000001
	.set	macro
	.set	reorder

	move	$2,$0
$L14:
	c.eq.s	$f12,$f14
	#nop
	bc1f	$L15
	addu	$2,$2,2
$L15:
	c.lt.s	$f14,$f12
	#nop
	bc1f	$L16
	addu	$2,$2,4
$L16:
	c.le.s	$f12,$f14
	#nop
	bc1f	$L18
	addu	$2,$2,8
$L18:
	j	$31
	.end	cmpf
	.align	2
	.globl	fix
	.ent	fix
fix:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	trunc.w.d $f0,$f12,$3
	mfc1	$2,$f0
	j	$31
	.end	fix
	.align	2
	.globl	fixuns
	.ent	fixuns
fixuns:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.d	$f0,2.14748364800000000000e9
	#nop
	c.le.d	$f0,$f12
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L21
	li	$2,-2147483648			# 0x80000000
	.set	macro
	.set	reorder

	trunc.w.d $f2,$f12,$4
	mfc1	$3,$f2
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

$L21:
	sub.d	$f0,$f12,$f0
	trunc.w.d $f2,$f0,$4
	mfc1	$3,$f2
	#nop
	or	$3,$3,$2
	move	$2,$3
	j	$31
	.end	fixuns
	.align	2
	.globl	fixf
	.ent	fixf
fixf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	trunc.w.s $f0,$f12,$3
	mfc1	$2,$f0
	j	$31
	.end	fixf
	.align	2
	.globl	flt
	.ent	flt
flt:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtc1	$4,$f0
	cvt.d.w	$f0,$f0
	j	$31
	.end	flt
	.align	2
	.globl	fltuns
	.ent	fltuns
fltuns:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtc1	$4,$f2
	cvt.d.w	$f2,$f2
	bgez	$4,$L27
	li.d	$f0,4.29496729600000000000e9
	#nop
	add.d	$f2,$f2,$f0
$L27:
	.set	noreorder
	.set	nomacro
	j	$31
	mov.d	$f0,$f2
	.set	macro
	.set	reorder

	.end	fltuns
	.align	2
	.globl	fltf
	.ent	fltf
fltf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtc1	$4,$f0
	cvt.s.w	$f0,$f0
	j	$31
	.end	fltf
	.align	2
	.globl	ext
	.ent	ext
ext:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	cvt.d.s	$f0,$f12
	.set	macro
	.set	reorder

	.end	ext
	.align	2
	.globl	trunc_
	.ent	trunc_
trunc_:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	cvt.s.d	$f0,$f12
	.set	macro
	.set	reorder

	.end	trunc_
	.align	2
	.globl	konst
	.ent	konst
konst:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.d	$f0,3.14159265358979000737e0
	j	$31
	.end	konst
