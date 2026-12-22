	.file	1 "static-ctor.cc"
	.section .mdebug.eabi64
	.previous
	.globl	s
	.sdata
	.align	3
	.type	s,@object
	.size	s,4
s:
	.space	4
	.text
	.align	2
	.p2align 3,,7
	.ent	_Z41__static_initialization_and_destruction_0ii
_Z41__static_initialization_and_destruction_0ii:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	li	$15,65535			# 0xffff
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$31,16($sp)
	move	$16,$5
	.set	noreorder
	.set	nomacro
	bne	$5,$15,$L4
	move	$17,$4
	.set	macro
	.set	reorder

	li	$15,1			# 0x1
	.set	noreorder
	.set	nomacro
	bne	$4,$15,$L4
	li	$15,65535			# 0xffff
	.set	macro
	.set	reorder

	la	$4,s
	.set	noreorder
	.set	nomacro
	jal	_ZN1SC1Ei
	li	$5,3			# 0x3
	.set	macro
	.set	reorder

	li	$15,65535			# 0xffff
$L4:
	.set	noreorder
	.set	nomacro
	bne	$16,$15,$L5
	ld	$16,0($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$17,$0,$L6
	ld	$17,8($sp)
	.set	macro
	.set	reorder

	ld	$16,0($sp)
	la	$4,s
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	_ZN1SD1Ev
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

$L5:
	ld	$17,8($sp)
$L6:
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	_Z41__static_initialization_and_destruction_0ii
	.size	_Z41__static_initialization_and_destruction_0ii, .-_Z41__static_initialization_and_destruction_0ii
	.align	2
	.p2align 3,,7
	.ent	_GLOBAL__I_s
_GLOBAL__I_s:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$4,1			# 0x1
	sd	$31,0($sp)
	li	$5,65535			# 0xffff
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	_Z41__static_initialization_and_destruction_0ii
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_GLOBAL__I_s
	.size	_GLOBAL__I_s, .-_GLOBAL__I_s
	.section	.ctors,"aw",@progbits
	.align	2
	.word	_GLOBAL__I_s
	.text
	.align	2
	.p2align 3,,7
	.ent	_GLOBAL__D_s
_GLOBAL__D_s:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$4,$0
	sd	$31,0($sp)
	li	$5,65535			# 0xffff
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	_Z41__static_initialization_and_destruction_0ii
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_GLOBAL__D_s
	.size	_GLOBAL__D_s, .-_GLOBAL__D_s
	.section	.dtors,"aw",@progbits
	.align	2
	.word	_GLOBAL__D_s
