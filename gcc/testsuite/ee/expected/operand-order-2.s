	.file	1 "operand-order-2.cc"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	_Z1f1S
$LFB1:
	.ent	_Z1f1S
_Z1f1S:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	move	$4,$0
	sd	$31,0($sp)
$LCFI1:
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	_Z3fooI1SEiT_
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_Z1f1S
$LFE1:
	.size	_Z1f1S, .-_Z1f1S
	.align	2
	.p2align 3,,7
	.globl	_Z1gv
$LFB2:
	.ent	_Z1gv
_Z1gv:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI2:
	li	$4,1			# 0x1
	sd	$31,0($sp)
$LCFI3:
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	_Z3barIiEiT_
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_Z1gv
$LFE2:
	.size	_Z1gv, .-_Z1gv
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
	.4byte	$LCFI1-$LCFI0
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -4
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
	.4byte	$LCFI2-$LFB2
	.byte	0xe
	.uleb128 0x10
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -4
	.align	2
$LEFDE3:
	.align	0
