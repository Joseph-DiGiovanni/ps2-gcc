	.file	1 "vu0.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	t_vabs
	.ent	t_vabs
t_vabs:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vabs.xyz	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vabs
	.size	t_vabs, .-t_vabs
	.align	2
	.p2align 3,,7
	.globl	t_vadd
	.ent	t_vadd
t_vadd:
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

	.end	t_vadd
	.size	t_vadd, .-t_vadd
	.align	2
	.p2align 3,,7
	.globl	t_vaddbc
	.ent	t_vaddbc
t_vaddbc:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vaddz.xyz	vf1,vf3,vf2z
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vaddbc
	.size	t_vaddbc, .-t_vaddbc
	.align	2
	.p2align 3,,7
	.globl	t_vaddf
	.ent	t_vaddf
t_vaddf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$15,$f12
	qmtc2 $4,vf2
	qmtc2	$15,vf3
	qmtc2 $5,vf1
	vaddx.xyz	vf1,vf2,vf3
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vaddf
	.size	t_vaddf, .-t_vaddf
	.align	2
	.p2align 3,,7
	.globl	t_vclip
	.ent	t_vclip
t_vclip:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	.set	noreorder
	.set	nomacro
	j	$31
	vclipw.xyz	vf2,vf1
	.set	macro
	.set	reorder

	.end	t_vclip
	.size	t_vclip, .-t_vclip
	.align	2
	.p2align 3,,7
	.globl	t_vdiv
	.ent	t_vdiv
t_vdiv:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	qmtc2 $5,vf2
	vdiv	Q,vf1z,vf2z
	vwaitq
	cfc2	$15,$vi22
	vnop
	.set	noreorder
	.set	nomacro
	j	$31
	mtc1	$15,$f0
	.set	macro
	.set	reorder

	.end	t_vdiv
	.size	t_vdiv, .-t_vdiv
	.align	2
	.p2align 3,,7
	.globl	t_vftoi0
	.ent	t_vftoi0
t_vftoi0:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vftoi0.xyz	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vftoi0
	.size	t_vftoi0, .-t_vftoi0
	.align	2
	.p2align 3,,7
	.globl	t_vftoi4
	.ent	t_vftoi4
t_vftoi4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vftoi4.xyz	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vftoi4
	.size	t_vftoi4, .-t_vftoi4
	.align	2
	.p2align 3,,7
	.globl	t_vftoi12
	.ent	t_vftoi12
t_vftoi12:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vftoi12.xyz	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vftoi12
	.size	t_vftoi12, .-t_vftoi12
	.align	2
	.p2align 3,,7
	.globl	t_vftoi15
	.ent	t_vftoi15
t_vftoi15:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vftoi15.xyz	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vftoi15
	.size	t_vftoi15, .-t_vftoi15
	.align	2
	.p2align 3,,7
	.globl	t_vitof0
	.ent	t_vitof0
t_vitof0:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vitof0.xyz	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vitof0
	.size	t_vitof0, .-t_vitof0
	.align	2
	.p2align 3,,7
	.globl	t_vitof4
	.ent	t_vitof4
t_vitof4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vitof4.xyz	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vitof4
	.size	t_vitof4, .-t_vitof4
	.align	2
	.p2align 3,,7
	.globl	t_vitof12
	.ent	t_vitof12
t_vitof12:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vitof12.xyz	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vitof12
	.size	t_vitof12, .-t_vitof12
	.align	2
	.p2align 3,,7
	.globl	t_vitof15
	.ent	t_vitof15
t_vitof15:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vitof15.xyz	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vitof15
	.size	t_vitof15, .-t_vitof15
	.align	2
	.p2align 3,,7
	.globl	t_vmadd
	.ent	t_vmadd
t_vmadd:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf4
	qmtc2 $5,vf3
	qmtc2 $6,vf2
	qmtc2 $7,vf1
	vaddax ACC,vf4,vf0x
	vmadd.xyz	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmadd
	.size	t_vmadd, .-t_vmadd
	.align	2
	.p2align 3,,7
	.globl	t_vmaddbc
	.ent	t_vmaddbc
t_vmaddbc:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf4
	qmtc2 $5,vf3
	qmtc2 $6,vf2
	qmtc2 $7,vf1
	vaddax ACC,vf4,vf0x
	vmaddz.xyz	vf1,vf3,vf2z
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmaddbc
	.size	t_vmaddbc, .-t_vmaddbc
	.align	2
	.p2align 3,,7
	.globl	t_vmaddf
	.ent	t_vmaddf
t_vmaddf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$15,$f12
	qmtc2 $4,vf3
	qmtc2	$15,vf4
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vaddax ACC,vf3,vf0x
	vmaddx.xyz	vf1,vf2,vf4
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmaddf
	.size	t_vmaddf, .-t_vmaddf
	.align	2
	.p2align 3,,7
	.globl	t_vmax
	.ent	t_vmax
t_vmax:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vmax.xyz	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmax
	.size	t_vmax, .-t_vmax
	.align	2
	.p2align 3,,7
	.globl	t_vmaxbc
	.ent	t_vmaxbc
t_vmaxbc:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vmaxz.xyz	vf1,vf3,vf2z
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmaxbc
	.size	t_vmaxbc, .-t_vmaxbc
	.align	2
	.p2align 3,,7
	.globl	t_vmaxf
	.ent	t_vmaxf
t_vmaxf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$15,$f12
	qmtc2 $4,vf2
	qmtc2	$15,vf3
	qmtc2 $5,vf1
	vmaxi.xyz	vf1,vf2,vf3
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmaxf
	.size	t_vmaxf, .-t_vmaxf
	.align	2
	.p2align 3,,7
	.globl	t_vmini
	.ent	t_vmini
t_vmini:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vmini.xyz	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmini
	.size	t_vmini, .-t_vmini
	.align	2
	.p2align 3,,7
	.globl	t_vminibc
	.ent	t_vminibc
t_vminibc:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vminiz.xyz	vf1,vf3,vf2z
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vminibc
	.size	t_vminibc, .-t_vminibc
	.align	2
	.p2align 3,,7
	.globl	t_vminif
	.ent	t_vminif
t_vminif:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$15,$f12
	qmtc2 $4,vf2
	ctc2	$15,$vi21
	vnop
	qmtc2 $5,vf1
	vminii.xyz	vf1,vf2,I
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vminif
	.size	t_vminif, .-t_vminif
	.align	2
	.p2align 3,,7
	.globl	t_vmove
	.ent	t_vmove
t_vmove:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vmove.xyz	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmove
	.size	t_vmove, .-t_vmove
	.align	2
	.p2align 3,,7
	.globl	t_vmr32
	.ent	t_vmr32
t_vmr32:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vmr32.xyz	vf1,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmr32
	.size	t_vmr32, .-t_vmr32
	.align	2
	.p2align 3,,7
	.globl	t_vmsub
	.ent	t_vmsub
t_vmsub:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf4
	qmtc2 $5,vf3
	qmtc2 $6,vf2
	qmtc2 $7,vf1
	vaddax ACC,vf4,vf0x
	vmsub.xyz	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmsub
	.size	t_vmsub, .-t_vmsub
	.align	2
	.p2align 3,,7
	.globl	t_vmsubbc
	.ent	t_vmsubbc
t_vmsubbc:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf4
	qmtc2 $5,vf3
	qmtc2 $6,vf2
	qmtc2 $7,vf1
	vaddax ACC,vf4,vf0x
	vmsubz.xyz	vf1,vf3,vf2z
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmsubbc
	.size	t_vmsubbc, .-t_vmsubbc
	.align	2
	.p2align 3,,7
	.globl	t_vmsubf
	.ent	t_vmsubf
t_vmsubf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$15,$f12
	qmtc2 $4,vf3
	qmtc2	$15,vf4
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vaddax ACC,vf3,vf0x
	vmsubx.xyz	vf1,vf2,vf4
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmsubf
	.size	t_vmsubf, .-t_vmsubf
	.align	2
	.p2align 3,,7
	.globl	t_vmul
	.ent	t_vmul
t_vmul:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vmul.xyz	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmul
	.size	t_vmul, .-t_vmul
	.align	2
	.p2align 3,,7
	.globl	t_vmulbc
	.ent	t_vmulbc
t_vmulbc:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vmulz.xyz	vf1,vf3,vf2z
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmulbc
	.size	t_vmulbc, .-t_vmulbc
	.align	2
	.p2align 3,,7
	.globl	t_vmulf
	.ent	t_vmulf
t_vmulf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$15,$f12
	qmtc2 $4,vf2
	qmtc2	$15,vf3
	qmtc2 $5,vf1
	vmulx.xyz	vf1,vf2,vf3
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vmulf
	.size	t_vmulf, .-t_vmulf
	.align	2
	.p2align 3,,7
	.globl	t_vnop
	.ent	t_vnop
t_vnop:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	vnop
	j	$31
	.end	t_vnop
	.size	t_vnop, .-t_vnop
	.align	2
	.p2align 3,,7
	.globl	t_vopmula
	.ent	t_vopmula
t_vopmula:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	qmtc2 $5,vf2
	vopmula.xyz	ACC,vf1,vf2
	vmaddx vf1,vf0,vf0x
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vopmula
	.size	t_vopmula, .-t_vopmula
	.align	2
	.p2align 3,,7
	.globl	t_vopmsub
	.ent	t_vopmsub
t_vopmsub:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	qmtc2 $5,vf3
	qmtc2 $6,vf2
	vaddax ACC,vf1,vf0x
	vopmsub.xyz	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vopmsub
	.size	t_vopmsub, .-t_vopmsub
	.align	2
	.p2align 3,,7
	.globl	t_vrinit
	.ent	t_vrinit
t_vrinit:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	j	$31
	.end	t_vrinit
	.size	t_vrinit, .-t_vrinit
	.align	2
	.p2align 3,,7
	.globl	t_vrsqrt
	.ent	t_vrsqrt
t_vrsqrt:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	qmtc2 $5,vf2
	vrsqrt	Q,vf1z,vf2z
	vwaitq
	cfc2	$15,$vi22
	vnop
	.set	noreorder
	.set	nomacro
	j	$31
	mtc1	$15,$f0
	.set	macro
	.set	reorder

	.end	t_vrsqrt
	.size	t_vrsqrt, .-t_vrsqrt
	.align	2
	.p2align 3,,7
	.globl	t_vsqrt
	.ent	t_vsqrt
t_vsqrt:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	vsqrt	Q,vf1z
	vwaitq
	cfc2	$15,$vi22
	vnop
	.set	noreorder
	.set	nomacro
	j	$31
	mtc1	$15,$f0
	.set	macro
	.set	reorder

	.end	t_vsqrt
	.size	t_vsqrt, .-t_vsqrt
	.align	2
	.p2align 3,,7
	.globl	t_vsub
	.ent	t_vsub
t_vsub:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vsub.xyz	vf1,vf3,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vsub
	.size	t_vsub, .-t_vsub
	.align	2
	.p2align 3,,7
	.globl	t_vsubbc
	.ent	t_vsubbc
t_vsubbc:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf3
	qmtc2 $5,vf2
	qmtc2 $6,vf1
	vsubz.xyz	vf1,vf3,vf2z
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vsubbc
	.size	t_vsubbc, .-t_vsubbc
	.align	2
	.p2align 3,,7
	.globl	t_vsubf
	.ent	t_vsubf
t_vsubf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$15,$f12
	qmtc2 $4,vf2
	qmtc2	$15,vf3
	qmtc2 $5,vf1
	vsubx.xyz	vf1,vf2,vf3
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vsubf
	.size	t_vsubf, .-t_vsubf
	.align	2
	.p2align 3,,7
	.globl	t_vwaitq
	.ent	t_vwaitq
t_vwaitq:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$15,$f12
	ctc2	$15,$vi22
	vnop
	vwaitq
	vwaitq
	cfc2	$15,$vi22
	vnop
	.set	noreorder
	.set	nomacro
	j	$31
	mtc1	$15,$f0
	.set	macro
	.set	reorder

	.end	t_vwaitq
	.size	t_vwaitq, .-t_vwaitq
	.align	2
	.p2align 3,,7
	.globl	t_vgetf
	.ent	t_vgetf
t_vgetf:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	vaddz.xyzw	vf2,vf0,vf1z
	qmfc2 $15,vf2
	.set	noreorder
	.set	nomacro
	j	$31
	mtc1	$15,$f0
	.set	macro
	.set	reorder

	.end	t_vgetf
	.size	t_vgetf, .-t_vgetf
	.align	2
	.p2align 3,,7
	.globl	t_vpromotef
	.ent	t_vpromotef
t_vpromotef:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mfc1	$15,$f12
	qmtc2	$15,vf1
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vpromotef
	.size	t_vpromotef, .-t_vpromotef
	.align	2
	.p2align 3,,7
	.globl	t_vrget
	.ent	t_vrget
t_vrget:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf1
	qmtc2 $5,vf2
	vrinit	R,vf1x
	vrget.xyz	vf2,R
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf2
	.set	macro
	.set	reorder

	.end	t_vrget
	.size	t_vrget, .-t_vrget
	.align	2
	.p2align 3,,7
	.globl	t_vrnext
	.ent	t_vrnext
t_vrnext:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	qmtc2 $4,vf2
	qmtc2 $5,vf1
	vrinit	R,vf2x
	vrnext.xyz	vf1,R
	.set	noreorder
	.set	nomacro
	j	$31
	qmfc2 $2,vf1
	.set	macro
	.set	reorder

	.end	t_vrnext
	.size	t_vrnext, .-t_vrnext
