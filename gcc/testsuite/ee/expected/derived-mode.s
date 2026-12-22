	.file	1 "derived-mode.cc"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	_Z2f1i1bS_
$LFB1:
	.ent	_Z2f1i1bS_
_Z2f1i1bS_:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	s.s	$f12,4($sp)
	addu	$15,$sp,4
	s.s	$f13,0($sp)
	movz	$15,$sp,$4
	l.s	$f0,0($15)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_Z2f1i1bS_
$LFE1:
	.size	_Z2f1i1bS_, .-_Z2f1i1bS_
	.align	2
	.p2align 3,,7
	.globl	_Z2f21b
$LFB2:
	.ent	_Z2f21b
_Z2f21b:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	mov.s	$f0,$f12
	.set	macro
	.set	reorder

	.end	_Z2f21b
$LFE2:
	.size	_Z2f21b, .-_Z2f21b
	.align	2
	.p2align 3,,7
	.globl	_Z2f31d
$LFB3:
	.ent	_Z2f31d
_Z2f31d:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI1:
	sw	$4,0($sp)
	lb	$2,1($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_Z2f31d
$LFE3:
	.size	_Z2f31d, .-_Z2f31d
	.align	2
	.p2align 3,,7
	.globl	_Z2f4P1d
$LFB4:
	.ent	_Z2f4P1d
_Z2f4P1d:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$15,0($5)
	move	$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$15,0($4)
	.set	macro
	.set	reorder

	.end	_Z2f4P1d
$LFE4:
	.size	_Z2f4P1d, .-_Z2f4P1d
	.align	2
	.p2align 3,,7
	.globl	_Z2f51f
$LFB5:
	.ent	_Z2f51f
_Z2f51f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	por $2,$0,$4
	.set	macro
	.set	reorder

	.end	_Z2f51f
$LFE5:
	.size	_Z2f51f, .-_Z2f51f
