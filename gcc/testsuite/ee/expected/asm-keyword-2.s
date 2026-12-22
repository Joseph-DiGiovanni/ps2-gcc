	.file	1 "asm-keyword-2.cc"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	_Z2f1i
$LFB1:
	.ent	_Z2f1i
_Z2f1i:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	move	$4,$4
 #NO_APP
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	_Z2f1i
$LFE1:
	.size	_Z2f1i, .-_Z2f1i
	.align	2
	.p2align 3,,7
	.globl	_Z2f2v
$LFB2:
	.ent	_Z2f2v
_Z2f2v:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	nop
 #NO_APP
	j	$31
	.end	_Z2f2v
$LFE2:
	.size	_Z2f2v, .-_Z2f2v
	.align	2
	.p2align 3,,7
	.globl	_Z2f4v
$LFB3:
	.ent	_Z2f4v
_Z2f4v:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	sd	$31,0($sp)
$LCFI1:
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	f3_name
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_Z2f4v
$LFE3:
	.size	_Z2f4v, .-_Z2f4v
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
$LSFDE5:
	.4byte	$LEFDE5-$LASFDE5
$LASFDE5:
	.4byte	$LASFDE5-$Lframe1
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI0-$LFB3
	.byte	0xe
	.uleb128 0x10
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -4
	.align	2
$LEFDE5:
	.align	0
