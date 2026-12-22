	.file	1 "vu0-operands.c"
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
 #APP
	# xyzw 
 #NO_APP
	j	$31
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
 #APP
	# x x
 #NO_APP
	j	$31
	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# y y
 #NO_APP
	j	$31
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
 #APP
	# xy ?
 #NO_APP
	j	$31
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
 #APP
	# z z
 #NO_APP
	j	$31
	.end	f4
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# w w
 #NO_APP
	j	$31
	.end	f8
	.size	f8, .-f8
	.align	2
	.p2align 3,,7
	.globl	f16
	.ent	f16
f16:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# xyzw x
 #NO_APP
	j	$31
	.end	f16
	.size	f16, .-f16
	.align	2
	.p2align 3,,7
	.globl	f32
	.ent	f32
f32:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# xyzw y
 #NO_APP
	j	$31
	.end	f32
	.size	f32, .-f32
	.align	2
	.p2align 3,,7
	.globl	f64
	.ent	f64
f64:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# xyzw z
 #NO_APP
	j	$31
	.end	f64
	.size	f64, .-f64
	.align	2
	.p2align 3,,7
	.globl	f128
	.ent	f128
f128:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# xyzw w
 #NO_APP
	j	$31
	.end	f128
	.size	f128, .-f128
	.align	2
	.p2align 3,,7
	.globl	f256
	.ent	f256
f256:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# x 
 #NO_APP
	j	$31
	.end	f256
	.size	f256, .-f256
	.align	2
	.p2align 3,,7
	.globl	f512
	.ent	f512
f512:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# y 
 #NO_APP
	j	$31
	.end	f512
	.size	f512, .-f512
	.align	2
	.p2align 3,,7
	.globl	f1024
	.ent	f1024
f1024:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# z 
 #NO_APP
	j	$31
	.end	f1024
	.size	f1024, .-f1024
	.align	2
	.p2align 3,,7
	.globl	f2048
	.ent	f2048
f2048:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# w 
 #NO_APP
	j	$31
	.end	f2048
	.size	f2048, .-f2048
	.align	2
	.p2align 3,,7
	.globl	all
	.ent	all
all:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# xyzw
 #NO_APP
	j	$31
	.end	all
	.size	all, .-all
	.align	2
	.p2align 3,,7
	.globl	zero
	.ent	zero
zero:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# $0 x x vf0
 #NO_APP
	j	$31
	.end	zero
	.size	zero, .-zero
	.align	2
	.p2align 3,,7
	.globl	one
	.ent	one
one:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# 1.00000000000000000000e0 w w vf0
 #NO_APP
	j	$31
	.end	one
	.size	one, .-one
	.align	2
	.p2align 3,,7
	.globl	none
	.ent	none
none:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	# <1> <> <>
 #NO_APP
	j	$31
	.end	none
	.size	none, .-none
	.align	2
	.p2align 3,,7
	.globl	vector
	.ent	vector
vector:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	qmtc2 $5,vf2
 #APP
	vaddx.xyz vf1,vf1,vf2
 #NO_APP
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	vector
	.size	vector, .-vector
