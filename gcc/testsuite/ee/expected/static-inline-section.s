	.file	1 "static-inline-section.cc"
	.section .mdebug.eabi64
	.previous
	.weak	_ZZ1fvE5count
	.section	.gnu.linkonce.s._ZZ1fvE5count,"aw",@progbits
	.align	2
	.type	_ZZ1fvE5count,@object
	.size	_ZZ1fvE5count,4
_ZZ1fvE5count:
	.word	1
	.text
	.align	2
	.p2align 3,,7
	.globl	_Z1hv
$LFB1:
	.ent	_Z1hv
_Z1hv:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	lw	$15,_ZZ1fvE5count
	sd	$16,0($sp)
$LCFI1:
	li	$4,1			# 0x1
	sd	$31,8($sp)
$LCFI2:
	move	$16,$15
	addu	$15,$15,1
	.set	noreorder
	.set	nomacro
	jal	_Z1gIiEiT_
	sw	$15,_ZZ1fvE5count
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

	.end	_Z1hv
$LFE1:
	.size	_Z1hv, .-_Z1hv
	.weak	_ZZ1gIiEiT_E1n
	.section	.gnu.linkonce.s._ZZ1gIiEiT_E1n,"aw",@progbits
	.align	2
	.type	_ZZ1gIiEiT_E1n,@object
	.size	_ZZ1gIiEiT_E1n,4
_ZZ1gIiEiT_E1n:
	.word	2
	.section	.gnu.linkonce.t._Z1gIiEiT_,"ax",@progbits
	.align	2
	.p2align 3,,7
	.weak	_Z1gIiEiT_
$LFB2:
	.ent	_Z1gIiEiT_
_Z1gIiEiT_:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$15,_ZZ1gIiEiT_E1n
	move	$2,$15
	addu	$15,$15,1
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$15,_ZZ1gIiEiT_E1n
	.set	macro
	.set	reorder

	.end	_Z1gIiEiT_
$LFE2:
	.size	_Z1gIiEiT_, .-_Z1gIiEiT_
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
	.uleb128 0x1f
	.sleb128 -2
	.byte	0x11
	.uleb128 0x10
	.sleb128 -4
	.align	2
$LEFDE1:
	.align	0
