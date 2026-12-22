	.file	1 "vu0-class.cc"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	_ZNK3mat5applyEU8__vectorf
$LFB1:
	.ent	_ZNK3mat5applyEU8__vectorf
_ZNK3mat5applyEU8__vectorf:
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

	.end	_ZNK3mat5applyEU8__vectorf
$LFE1:
	.size	_ZNK3mat5applyEU8__vectorf, .-_ZNK3mat5applyEU8__vectorf
	.align	2
	.p2align 3,,7
	.globl	_Z3addP3vecf
$LFB2:
	.ent	_Z3addP3vecf
_Z3addP3vecf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$15,$f12
	lqc2 vf1,32($4)
	qmtc2	$15,vf3
	lqc2 vf2,16($4)
	vmulx.xyzw	vf1,vf1,vf3
	vadd.xyzw	vf2,vf2,vf1
	.set	noreorder
	.set	nomacro
	j	$31
	sqc2 vf2,0($4)
	.set	macro
	.set	reorder

	.end	_Z3addP3vecf
$LFE2:
	.size	_Z3addP3vecf, .-_Z3addP3vecf
	.align	2
	.p2align 3,,7
	.globl	_Z5firstRK3vecS1_
$LFB3:
	.ent	_Z5firstRK3vecS1_
_Z5firstRK3vecS1_:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lqc2 vf1,0($4)
	lqc2 vf2,0($5)
	vadd.xyzw	vf1,vf1,vf2
	qmfc2 $15,vf1
	.set	noreorder
	.set	nomacro
	j	$31
	mtc1	$15,$f0
	.set	macro
	.set	reorder

	.end	_Z5firstRK3vecS1_
$LFE3:
	.size	_Z5firstRK3vecS1_, .-_Z5firstRK3vecS1_
	.align	2
	.p2align 3,,7
	.globl	_Z6unpackU8__vectors
$LFB4:
	.ent	_Z6unpackU8__vectors
_Z6unpackU8__vectors:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pextlh	$4,$4,$0
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	_Z6unpackU8__vectors
$LFE4:
	.size	_Z6unpackU8__vectors, .-_Z6unpackU8__vectors
