	.file	1 "regroup-float.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	m1
	.text
	.ent	m1
m1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f13
	.set	macro
	.set	reorder

	.end	m1
	.align	2
	.p2align 3,,7
	.globl	m2
	.text
	.ent	m2
m2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f13
	.set	macro
	.set	reorder

	.end	m2
	.align	2
	.p2align 3,,7
	.globl	m3
	.text
	.ent	m3
m3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f12,$f13
	.set	macro
	.set	reorder

	.end	m3
	.align	2
	.p2align 3,,7
	.globl	m4
	.text
	.ent	m4
m4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f13,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m4
	.align	2
	.p2align 3,,7
	.globl	m5
	.text
	.ent	m5
m5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f0,$f13,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m5
	.align	2
	.p2align 3,,7
	.globl	m6
	.text
	.ent	m6
m6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sub.s	$f0,$f13,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m6
	.align	2
	.p2align 3,,7
	.globl	m7
	.text
	.ent	m7
m7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	m7
	.align	2
	.p2align 3,,7
	.globl	m8
	.text
	.ent	m8
m8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f0,$f12,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	m8
	.align	2
	.p2align 3,,7
	.globl	m9
	.text
	.ent	m9
m9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sub.s	$f0,$f12,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	m9
	.align	2
	.p2align 3,,7
	.globl	m10
	.text
	.ent	m10
m10:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f12,$f12,$f13
	mul.s	$f0,$f14,$f15
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m10
	.align	2
	.p2align 3,,7
	.globl	m11
	.text
	.ent	m11
m11:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f14,$f14,$f15
	add.s	$f0,$f13,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m11
	.align	2
	.p2align 3,,7
	.globl	m12
	.text
	.ent	m12
m12:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sub.s	$f14,$f14,$f15
	sub.s	$f0,$f13,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m12
	.align	2
	.p2align 3,,7
	.globl	m13
	.text
	.ent	m13
m13:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f12,$f12,$f13
	mul.s	$f0,$f15,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m13
	.align	2
	.p2align 3,,7
	.globl	m14
	.text
	.ent	m14
m14:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f0,$f13,$f14
	add.s	$f0,$f0,$f15
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m14
	.align	2
	.p2align 3,,7
	.globl	m15
	.text
	.ent	m15
m15:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sub.s	$f0,$f13,$f14
	sub.s	$f0,$f0,$f15
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m15
	.align	2
	.p2align 3,,7
	.globl	m16
	.text
	.ent	m16
m16:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f12,$f12,$f14
	mul.s	$f0,$f13,$f15
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m16
	.align	2
	.p2align 3,,7
	.globl	m17
	.text
	.ent	m17
m17:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f12,$f12,$f13
	add.s	$f0,$f14,$f15
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m17
	.align	2
	.p2align 3,,7
	.globl	m18
	.text
	.ent	m18
m18:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sub.s	$f12,$f12,$f13
	sub.s	$f0,$f14,$f15
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m18
	.align	2
	.p2align 3,,7
	.globl	m19
	.text
	.ent	m19
m19:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f12,$f12,$f15
	mul.s	$f0,$f13,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m19
	.align	2
	.p2align 3,,7
	.globl	m20
	.text
	.ent	m20
m20:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f13,$f13,$f14
	add.s	$f0,$f12,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f15
	.set	macro
	.set	reorder

	.end	m20
	.align	2
	.p2align 3,,7
	.globl	m21
	.text
	.ent	m21
m21:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sub.s	$f13,$f13,$f14
	sub.s	$f0,$f12,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f0,$f15
	.set	macro
	.set	reorder

	.end	m21
	.align	2
	.p2align 3,,7
	.globl	m22
	.text
	.ent	m22
m22:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f12,$f12,$f15
	mul.s	$f0,$f14,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m22
	.align	2
	.p2align 3,,7
	.globl	m23
	.text
	.ent	m23
m23:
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

	.end	m23
	.align	2
	.p2align 3,,7
	.globl	m24
	.text
	.ent	m24
m24:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sub.s	$f0,$f12,$f13
	sub.s	$f0,$f0,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f0,$f15
	.set	macro
	.set	reorder

	.end	m24
	.align	2
	.p2align 3,,7
	.globl	m25
	.text
	.ent	m25
m25:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f13
	mul.s	$f15,$f15,$f16
	mul.s	$f0,$f0,$f15
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	m25
	.align	2
	.p2align 3,,7
	.globl	m26
	.text
	.ent	m26
m26:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f13
	mul.s	$f15,$f16,$f15
	mul.s	$f0,$f0,$f15
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	m26
	.align	2
	.p2align 3,,7
	.globl	m27
	.text
	.ent	m27
m27:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f13
	mul.s	$f14,$f14,$f16
	mul.s	$f0,$f0,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f15
	.set	macro
	.set	reorder

	.end	m27
	.align	2
	.p2align 3,,7
	.globl	m28
	.text
	.ent	m28
m28:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f13
	mul.s	$f14,$f14,$f15
	mul.s	$f0,$f0,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f16
	.set	macro
	.set	reorder

	.end	m28
	.align	2
	.p2align 3,,7
	.globl	m29
	.text
	.ent	m29
m29:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f13
	mul.s	$f14,$f15,$f14
	mul.s	$f0,$f0,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f16
	.set	macro
	.set	reorder

	.end	m29
	.align	2
	.p2align 3,,7
	.globl	m30
	.text
	.ent	m30
m30:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f14
	mul.s	$f13,$f13,$f15
	mul.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f16
	.set	macro
	.set	reorder

	.end	m30
	.align	2
	.p2align 3,,7
	.globl	m31
	.text
	.ent	m31
m31:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f14
	mul.s	$f13,$f13,$f16
	mul.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f15
	.set	macro
	.set	reorder

	.end	m31
	.align	2
	.p2align 3,,7
	.globl	m32
	.text
	.ent	m32
m32:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f15
	mul.s	$f13,$f13,$f16
	mul.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	m32
	.align	2
	.p2align 3,,7
	.globl	m33
	.text
	.ent	m33
m33:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f15
	mul.s	$f14,$f14,$f16
	mul.s	$f0,$f0,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f13
	.set	macro
	.set	reorder

	.end	m33
	.align	2
	.p2align 3,,7
	.globl	m34
	.text
	.ent	m34
m34:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f16
	mul.s	$f14,$f14,$f15
	mul.s	$f0,$f0,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f13
	.set	macro
	.set	reorder

	.end	m34
	.align	2
	.p2align 3,,7
	.globl	m35
	.text
	.ent	m35
m35:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f16
	mul.s	$f14,$f15,$f14
	mul.s	$f0,$f0,$f14
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f13
	.set	macro
	.set	reorder

	.end	m35
	.align	2
	.p2align 3,,7
	.globl	m36
	.text
	.ent	m36
m36:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f16
	mul.s	$f13,$f13,$f15
	mul.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f14
	.set	macro
	.set	reorder

	.end	m36
	.align	2
	.p2align 3,,7
	.globl	m37
	.text
	.ent	m37
m37:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f16
	mul.s	$f13,$f13,$f14
	mul.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f15
	.set	macro
	.set	reorder

	.end	m37
	.align	2
	.p2align 3,,7
	.globl	m38
	.text
	.ent	m38
m38:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f0,$f12,$f16
	mul.s	$f13,$f14,$f13
	mul.s	$f0,$f0,$f13
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f0,$f15
	.set	macro
	.set	reorder

	.end	m38
	.align	2
	.p2align 3,,7
	.globl	m39
	.text
	.ent	m39
m39:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,2.50000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m39
	.align	2
	.p2align 3,,7
	.globl	m40
	.text
	.ent	m40
m40:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,2.50000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m40
	.align	2
	.p2align 3,,7
	.globl	m41
	.text
	.ent	m41
m41:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,2.50000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m41
	.align	2
	.p2align 3,,7
	.globl	m42
	.text
	.ent	m42
m42:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,8.75000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m42
	.align	2
	.p2align 3,,7
	.globl	m43
	.text
	.ent	m43
m43:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,6.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m43
	.align	2
	.p2align 3,,7
	.globl	m44
	.text
	.ent	m44
m44:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,-1.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m44
	.align	2
	.p2align 3,,7
	.globl	m45
	.text
	.ent	m45
m45:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f1,2.50000000000000000000e0
	li.s	$f0,3.50000000000000000000e0
	mul.s	$f12,$f12,$f1
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m45
	.align	2
	.p2align 3,,7
	.globl	m46
	.text
	.ent	m46
m46:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,6.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m46
	.align	2
	.p2align 3,,7
	.globl	m47
	.text
	.ent	m47
m47:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,-6.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m47
	.align	2
	.p2align 3,,7
	.globl	m48
	.text
	.ent	m48
m48:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f1,3.50000000000000000000e0
	li.s	$f0,2.50000000000000000000e0
	mul.s	$f12,$f12,$f1
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m48
	.align	2
	.p2align 3,,7
	.globl	m49
	.text
	.ent	m49
m49:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,6.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m49
	.align	2
	.p2align 3,,7
	.globl	m50
	.text
	.ent	m50
m50:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,6.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f0,$f12
	.set	macro
	.set	reorder

	.end	m50
	.align	2
	.p2align 3,,7
	.globl	m51
	.text
	.ent	m51
m51:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f1,2.50000000000000000000e0
	li.s	$f0,3.50000000000000000000e0
	mul.s	$f12,$f12,$f1
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m51
	.align	2
	.p2align 3,,7
	.globl	m52
	.text
	.ent	m52
m52:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,6.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m52
	.align	2
	.p2align 3,,7
	.globl	m53
	.text
	.ent	m53
m53:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.s	$f0,-1.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	sub.s	$f0,$f0,$f12
	.set	macro
	.set	reorder

	.end	m53
	.align	2
	.p2align 3,,7
	.globl	m54
	.text
	.ent	m54
m54:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f12,$f12,$f13
	li.s	$f0,8.75000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m54
	.align	2
	.p2align 3,,7
	.globl	m55
	.text
	.ent	m55
m55:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f12,$f12,$f13
	li.s	$f0,6.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m55
	.align	2
	.p2align 3,,7
	.globl	m56
	.text
	.ent	m56
m56:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f12,$f12,$f13
	li.s	$f0,-6.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m56
	.align	2
	.p2align 3,,7
	.globl	m57
	.text
	.ent	m57
m57:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f12,$f12,$f13
	li.s	$f0,8.75000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m57
	.align	2
	.p2align 3,,7
	.globl	m58
	.text
	.ent	m58
m58:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f12,$f12,$f13
	li.s	$f0,6.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m58
	.align	2
	.p2align 3,,7
	.globl	m59
	.text
	.ent	m59
m59:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	add.s	$f12,$f12,$f13
	li.s	$f0,1.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m59
	.align	2
	.p2align 3,,7
	.globl	m60
	.text
	.ent	m60
m60:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mul.s	$f12,$f12,$f13
	li.s	$f0,8.75000000000000000000e0
	.set	noreorder
	.set	nomacro
	j	$31
	mul.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	m60
