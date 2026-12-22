	.file	1 "fast-math.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	s
	.ent	s
s:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	nop
	nop
	sqrt.s	$f0,$f12
	.set	reorder
	j	$31
	.end	s
	.size	s, .-s
	.sdata
	.align	2
$LC0:
	.word	1065353216
	.text
	.align	2
	.p2align 3,,7
	.globl	r
	.ent	r
r:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi($LC0) # high
	addiu	$15,$15,%lo($LC0) # low
	l.s	$f0,0($15)
	.set	noreorder
	nop
	nop
	rsqrt.s	$f0,$f0,$f12
	.set	reorder
	j	$31
	.end	r
	.size	r, .-r
	.align	2
	.p2align 3,,7
	.globl	m
	.ent	m
m:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	min.s	$f0,$f13,$f12
	.set	macro
	.set	reorder

	.end	m
	.size	m, .-m
	.align	2
	.p2align 3,,7
	.globl	sum
	.ent	sum
sum:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f0,$f12,$f13
	add.s	$f0,$f0,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f15
	.set	macro
	.set	reorder

	.end	sum
	.size	sum, .-sum
