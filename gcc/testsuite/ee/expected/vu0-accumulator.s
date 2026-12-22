	.file	1 "vu0-accumulator.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	transform
	.ent	transform
transform:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $5,vf2
	lqc2 vf1,0($4)
	lqc2 vf4,16($4)
	vmulax.xyzw	ACC,vf1,vf2x
	lqc2 vf5,32($4)
	vmadday.xyzw	ACC,vf4,vf2y
	lqc2 vf3,48($4)
	vmaddaz.xyzw	ACC,vf5,vf2z
	vmaddw.xyzw	vf1,vf3,vf2w
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	transform
	.size	transform, .-transform
	.align	2
	.p2align 3,,7
	.globl	cross
	.ent	cross
cross:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	qmtc2 $5,vf2
	vopmula.xyz	ACC,vf1,vf2
	vopmsub.xyz	vf2,vf2,vf1
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf2
	.set	macro
	.set	reorder

	.end	cross
	.size	cross, .-cross
	.align	2
	.p2align 3,,7
	.globl	copy
	.ent	copy
copy:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf3
	qmtc2 $6,vf1
	vopmula.xyz	ACC,vf2,vf3
	vmaddx vf4,vf0,vf0x
	vmsub.xyz	vf4,vf2,vf3
	vmaddx vf3,vf0,vf0x
	vabs.x	vf2,vf3
	vadd.xy	vf1,vf4,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	copy
	.size	copy, .-copy
	.align	2
	.p2align 3,,7
	.globl	wait
	.ent	wait
wait:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$15,0($8)
	qmtc2 $5,vf2
	qmtc2 $4,vf6
	lw	$14,0($15)
	vmul.xyzw	vf5,vf6,vf2
	lw	$15,0($14)
	lqc2 vf4,16($8)
	lqc2 vf1,16($15)
	vaddax ACC,vf5,vf0x
	vmadd.xyzw	vf3,vf2,vf1
	qmtc2 $6,vf7
	vaddax ACC,vf4,vf0x
	vmadda.xyzw	ACC,vf2,vf7
	vmadd.xyzw	vf1,vf2,vf6
	sqc2 vf3,0($7)
	.set	noreorder
	.set	nomacro
	j	$31
	sqc2 vf1,16($7)
	.set	macro
	.set	reorder

	.end	wait
	.size	wait, .-wait
	.align	2
	.p2align 3,,7
	.globl	wait2
	.ent	wait2
wait2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $5,vf2
	qmtc2 $4,vf3
	lqc2 vf4,16($8)
	vmul.xyzw	vf6,vf3,vf2
	lw	$15,0($8)
	qmtc2 $6,vf1
	lw	$14,0($15)
	vaddax ACC,vf6,vf0x
	lw	$15,0($14)
	vmadd.xyzw	vf7,vf2,vf3
	vaddax ACC,vf4,vf0x
	vmadda.xyzw	ACC,vf2,vf1
	vmadd.xyzw	vf4,vf2,vf3
	lqc2 vf1,16($15)
	sqc2 vf7,32($7)
	vaddax ACC,vf6,vf0x
	vmadd.xyzw	vf3,vf2,vf1
	sqc2 vf4,16($7)
	.set	noreorder
	.set	nomacro
	j	$31
	sqc2 vf3,0($7)
	.set	macro
	.set	reorder

	.end	wait2
	.size	wait2, .-wait2
