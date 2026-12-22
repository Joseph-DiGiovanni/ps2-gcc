	.file	1 "schedule.c"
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
	add.d	$f0,$f12,$f14
	j	$31
	.end	add
	.align	2
	.globl	sub
	.ent	sub
sub:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	cvt.d.s	$f0,$f14
	sub.d	$f0,$f12,$f0
	j	$31
	.end	sub
	.align	2
	.globl	mul
	.ent	mul
mul:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f14
	j	$31
	.end	mul
	.align	2
	.globl	quo
	.ent	quo
quo:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div.d	$f0,$f12,$f14
	j	$31
	.end	quo
	.align	2
	.globl	neg
	.ent	neg
neg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	neg.d	$f0,$f12
	j	$31
	.end	neg
	.align	2
	.globl	negf
	.ent	negf
negf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	neg.s	$f0,$f12
	j	$31
	.end	negf
	.align	2
	.globl	cmp
	.ent	cmp
cmp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,1			# 0x00000001
	c.lt.d	$f12,$f14
	#nop
	bc1t	$L8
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
	bc1t	$L11
	addu	$2,$2,8
$L11:
	j	$31
	.end	cmp
	.align	2
	.globl	cmpf
	.ent	cmpf
cmpf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,1			# 0x00000001
	c.lt.s	$f12,$f14
	#nop
	bc1t	$L13
	move	$2,$0
$L13:
	c.eq.s	$f12,$f14
	#nop
	bc1f	$L14
	addu	$2,$2,2
$L14:
	c.lt.s	$f14,$f12
	#nop
	bc1f	$L15
	addu	$2,$2,4
$L15:
	c.le.s	$f12,$f14
	#nop
	bc1f	$L16
	addu	$2,$2,8
$L16:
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
	bc1t	$L19
	trunc.w.d $f2,$f12,$4
	mfc1	$3,$f2
	j	$L20
$L19:
	sub.d	$f0,$f12,$f0
	li	$2,-2147483648			# 0x80000000
	trunc.w.d $f2,$f0,$4
	mfc1	$3,$f2
	#nop
	or	$3,$3,$2
$L20:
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
	bgez	$4,$L24
	li.d	$f0,4.29496729600000000000e9
	#nop
	add.d	$f2,$f2,$f0
$L24:
	mov.d	$f0,$f2
	j	$31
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
	cvt.d.s	$f0,$f12
	j	$31
	.end	ext
	.align	2
	.globl	trunc_
	.ent	trunc_
trunc_:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	cvt.s.d	$f0,$f12
	j	$31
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
	.align	2
	.globl	sum
	.ent	sum
sum:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$3,$0
	move	$6,$3
	blez	$5,$L31
$L33:
	lw	$2,0($4)
	#nop
	addu	$6,$6,$2
	addu	$4,$4,4
	addu	$3,$3,1
	slt	$2,$3,$5
	bne	$2,$0,$L33
$L31:
	move	$2,$6
	j	$31
	.end	sum
	.align	2
	.globl	fill
	.ent	fill
fill:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$2,$5,-1
	beq	$5,$0,$L37
	li	$3,-1			# 0xffffffff
$L38:
	sh	$6,0($4)
	addu	$4,$4,2
	addu	$2,$2,-1
	bne	$2,$3,$L38
$L37:
	j	$31
	.end	fill
	.align	2
	.globl	nested
	.ent	nested
nested:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$8,$0
	move	$5,$8
$L44:
	move	$6,$5
	slt	$2,$5,10
	beq	$2,$0,$L43
	sll	$7,$5,2
	addu	$2,$7,$5
	sll	$2,$2,3
	addu	$3,$2,$4
$L48:
	addu	$2,$7,$3
	lw	$2,0($2)
	#nop
	addu	$8,$8,$2
	addu	$3,$3,40
	addu	$6,$6,1
	slt	$2,$6,10
	bne	$2,$0,$L48
$L43:
	addu	$5,$5,1
	slt	$2,$5,10
	bne	$2,$0,$L44
	move	$2,$8
	j	$31
	.end	nested
	.align	2
	.globl	scan
	.ent	scan
scan:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$0
	li	$5,120			# 0x00000078
$L52:
	lb	$3,0($4)
	#nop
	bne	$3,$5,$L54
	addu	$2,$2,1
$L54:
	addu	$4,$4,1
	bne	$3,$0,$L52
	j	$31
	.end	scan
