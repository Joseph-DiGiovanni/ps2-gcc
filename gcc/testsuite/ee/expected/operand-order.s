	.file	1 "operand-order.cc"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	main
$LFB1:
	.ent	main
main:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	sd	$31,8($sp)
$LCFI1:
	sd	$16,0($sp)
$LCFI2:
	.set	noreorder
	.set	nomacro
	jal	_Z3fooIiEiT_
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	move	$16,$2
	.set	noreorder
	.set	nomacro
	jal	_Z4condIiEiT_
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	addu	$16,$16,$2
	ld	$31,8($sp)
	move	$2,$16
	ld	$16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	main
$LFE1:
	.size	main, .-main
	.section	.gnu.linkonce.t._Z3fooIiEiT_,"ax",@progbits
	.align	2
	.p2align 3,,7
	.weak	_Z3fooIiEiT_
$LFB2:
	.ent	_Z3fooIiEiT_
_Z3fooIiEiT_:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI3:
	sd	$31,8($sp)
$LCFI4:
	sd	$16,0($sp)
$LCFI5:
	jal	_Z3barILi8EEiv
	.set	noreorder
	.set	nomacro
	jal	_Z3barILi15EEiv
	move	$16,$2
	.set	macro
	.set	reorder

	addu	$16,$16,$2
	ld	$31,8($sp)
	move	$2,$16
	ld	$16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_Z3fooIiEiT_
$LFE2:
	.size	_Z3fooIiEiT_, .-_Z3fooIiEiT_
	.section	.gnu.linkonce.t._Z4condIiEiT_,"ax",@progbits
	.align	2
	.p2align 3,,7
	.weak	_Z4condIiEiT_
$LFB3:
	.ent	_Z4condIiEiT_
_Z4condIiEiT_:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI6:
	sd	$31,0($sp)
$LCFI7:
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L4
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	_Z3barILi5EEiv
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

$L4:
	.set	noreorder
	.set	nomacro
	j	_Z3barILi6EEiv
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_Z4condIiEiT_
$LFE3:
	.size	_Z4condIiEiT_, .-_Z4condIiEiT_
	.section	.gnu.linkonce.t._Z3barILi8EEiv,"ax",@progbits
	.align	2
	.p2align 3,,7
	.weak	_Z3barILi8EEiv
$LFB4:
	.ent	_Z3barILi8EEiv
_Z3barILi8EEiv:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,8			# 0x8
	.set	macro
	.set	reorder

	.end	_Z3barILi8EEiv
$LFE4:
	.size	_Z3barILi8EEiv, .-_Z3barILi8EEiv
	.section	.gnu.linkonce.t._Z3barILi15EEiv,"ax",@progbits
	.align	2
	.p2align 3,,7
	.weak	_Z3barILi15EEiv
$LFB5:
	.ent	_Z3barILi15EEiv
_Z3barILi15EEiv:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,15			# 0xf
	.set	macro
	.set	reorder

	.end	_Z3barILi15EEiv
$LFE5:
	.size	_Z3barILi15EEiv, .-_Z3barILi15EEiv
	.section	.gnu.linkonce.t._Z3barILi5EEiv,"ax",@progbits
	.align	2
	.p2align 3,,7
	.weak	_Z3barILi5EEiv
$LFB6:
	.ent	_Z3barILi5EEiv
_Z3barILi5EEiv:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,5			# 0x5
	.set	macro
	.set	reorder

	.end	_Z3barILi5EEiv
$LFE6:
	.size	_Z3barILi5EEiv, .-_Z3barILi5EEiv
	.section	.gnu.linkonce.t._Z3barILi6EEiv,"ax",@progbits
	.align	2
	.p2align 3,,7
	.weak	_Z3barILi6EEiv
$LFB7:
	.ent	_Z3barILi6EEiv
_Z3barILi6EEiv:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,6			# 0x6
	.set	macro
	.set	reorder

	.end	_Z3barILi6EEiv
$LFE7:
	.size	_Z3barILi6EEiv, .-_Z3barILi6EEiv
	.section	.eh_frame,"aw",@progbits
$Lframe1:
	.4byte	$LECIE1-$LSCIE1
$LSCIE1:
	.4byte	0x0
	.byte	0x1
	.ascii	"zP\000"
	.uleb128 0x1
	.sleb128 4
	.byte	0x1f
	.uleb128 0x5
	.byte	0x0
	.4byte	__gxx_personality_v0
	.byte	0xc
	.uleb128 0x1d
	.uleb128 0x0
	.align	2
$LECIE1:
$LSFDE1:
	.4byte	$LEFDE1-$LASFDE1
$LASFDE1:
	.4byte	$LASFDE1-$Lframe1
	.4byte	$LFB1
	.4byte	$LFE1-$LFB1
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI0-$LFB1
	.byte	0xe
	.uleb128 0x10
	.byte	0x4
	.4byte	$LCFI2-$LCFI0
	.byte	0x11
	.uleb128 0x10
	.sleb128 -4
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -2
	.align	2
$LEFDE1:
$LSFDE3:
	.4byte	$LEFDE3-$LASFDE3
$LASFDE3:
	.4byte	$LASFDE3-$Lframe1
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI3-$LFB2
	.byte	0xe
	.uleb128 0x10
	.byte	0x4
	.4byte	$LCFI5-$LCFI3
	.byte	0x11
	.uleb128 0x10
	.sleb128 -4
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -2
	.align	2
$LEFDE3:
$LSFDE5:
	.4byte	$LEFDE5-$LASFDE5
$LASFDE5:
	.4byte	$LASFDE5-$Lframe1
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI6-$LFB3
	.byte	0xe
	.uleb128 0x10
	.byte	0x4
	.4byte	$LCFI7-$LCFI6
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -4
	.align	2
$LEFDE5:
	.align	0
