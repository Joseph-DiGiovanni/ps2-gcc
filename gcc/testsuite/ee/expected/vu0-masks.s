	.file	1 "vu0-masks.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	mask0
	.ent	mask0
mask0:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	qmtc2 $5,vf3
	qmtc2 $6,vf2
	vadd.xyzw	vf1,vf1,vf3
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask0
	.size	mask0, .-mask0
	.align	2
	.p2align 3,,7
	.globl	mask1
	.ent	mask1
mask1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.x	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask1
	.size	mask1, .-mask1
	.align	2
	.p2align 3,,7
	.globl	mask2
	.ent	mask2
mask2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.y	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask2
	.size	mask2, .-mask2
	.align	2
	.p2align 3,,7
	.globl	mask3
	.ent	mask3
mask3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.xy	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask3
	.size	mask3, .-mask3
	.align	2
	.p2align 3,,7
	.globl	mask4
	.ent	mask4
mask4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.z	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask4
	.size	mask4, .-mask4
	.align	2
	.p2align 3,,7
	.globl	mask5
	.ent	mask5
mask5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.xz	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask5
	.size	mask5, .-mask5
	.align	2
	.p2align 3,,7
	.globl	mask6
	.ent	mask6
mask6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.yz	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask6
	.size	mask6, .-mask6
	.align	2
	.p2align 3,,7
	.globl	mask7
	.ent	mask7
mask7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.xyz	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask7
	.size	mask7, .-mask7
	.align	2
	.p2align 3,,7
	.globl	mask8
	.ent	mask8
mask8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.w	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask8
	.size	mask8, .-mask8
	.align	2
	.p2align 3,,7
	.globl	mask9
	.ent	mask9
mask9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.xw	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask9
	.size	mask9, .-mask9
	.align	2
	.p2align 3,,7
	.globl	mask10
	.ent	mask10
mask10:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.yw	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask10
	.size	mask10, .-mask10
	.align	2
	.p2align 3,,7
	.globl	mask11
	.ent	mask11
mask11:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.xyw	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask11
	.size	mask11, .-mask11
	.align	2
	.p2align 3,,7
	.globl	mask12
	.ent	mask12
mask12:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.zw	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask12
	.size	mask12, .-mask12
	.align	2
	.p2align 3,,7
	.globl	mask13
	.ent	mask13
mask13:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.xzw	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask13
	.size	mask13, .-mask13
	.align	2
	.p2align 3,,7
	.globl	mask14
	.ent	mask14
mask14:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vadd.yzw	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask14
	.size	mask14, .-mask14
	.align	2
	.p2align 3,,7
	.globl	mask15
	.ent	mask15
mask15:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	qmtc2 $5,vf2
	vadd.xyzw	vf1,vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	mask15
	.size	mask15, .-mask15
	.align	2
	.p2align 3,,7
	.globl	merge
	.ent	merge
merge:
	.frame	$sp,48,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x800a0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sq $17,0($sp)
	sq $19,16($sp)
	sd	$31,32($sp)
	por $17,$0,$4
	.set	noreorder
	.set	nomacro
	jal	g
	por $19,$0,$5
	.set	macro
	.set	reorder

	qmtc2 $19,vf2
	qmtc2 $17,vf1
	lq $19,16($sp)
	vsub.xyzw	vf1,vf1,vf2
	lq $17,0($sp)
	ld	$31,32($sp)
	qmfc2 $2,vf1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	merge
	.size	merge, .-merge
	.align	2
	.p2align 3,,7
	.globl	convert
	.ent	convert
convert:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vitof0.xyzw	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	convert
	.size	convert, .-convert
	.align	2
	.p2align 3,,7
	.globl	field
	.ent	field
field:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	qmtc2 $5,vf2
	vmulw.xyzw	vf1,vf1,vf2w
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	field
	.size	field, .-field
	.align	2
	.p2align 3,,7
	.globl	scale
	.ent	scale
scale:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$5,0($5)
	qmtc2 $4,vf1
	qmtc2	$5,vf2
	vmulx.xyzw	vf1,vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	scale
	.size	scale, .-scale
	.align	2
	.p2align 3,,7
	.globl	add_zero
	.ent	add_zero
add_zero:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vaddx.xyz	vf1,vf2,vf0
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	add_zero
	.size	add_zero, .-add_zero
	.align	2
	.p2align 3,,7
	.globl	add_one
	.ent	add_one
add_one:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$15,1065353216			# 0x3f800000
	qmtc2 $4,vf1
	qmtc2 $5,vf2
	qmtc2	$15,vf3
	vaddx.xyz	vf2,vf1,vf3
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf2
	.set	macro
	.set	reorder

	.end	add_one
	.size	add_one, .-add_one
	.align	2
	.p2align 3,,7
	.globl	divide
	.ent	divide
divide:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	qmtc2 $5,vf2
	vdiv	Q,vf1x,vf2w
	vmulq.xyzw	vf1,vf1,Q
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	divide
	.size	divide, .-divide
	.align	2
	.p2align 3,,7
	.globl	clamp
	.ent	clamp
clamp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$15,$f12
	qmtc2 $4,vf2
	qmtc2	$15,vf1
	mfc1	$15,$f13
	vmaxi.xyzw	vf2,vf2,vf1
	ctc2	$15,$vi21
	vnop
	vminii.xyzw	vf2,vf2,I
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf2
	.set	macro
	.set	reorder

	.end	clamp
	.size	clamp, .-clamp
