	.file	1 "embedded-cxx.cc"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	_Z1fv
	.ent	_Z1fv
_Z1fv:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	jal	_Z1gv
	.set	noreorder
	.set	nomacro
	jal	_ZN1DD1Ev
	move	$4,$sp
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	_Z1fv
	.size	_Z1fv, .-_Z1fv
