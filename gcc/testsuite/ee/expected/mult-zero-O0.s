	.file	1 "mult-zero-O0.cc"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	_Z2f1i
$LFB1:
	.ent	_Z2f1i
_Z2f1i:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI0:
	sd	$fp,16($sp)
$LCFI1:
	sd	$31,24($sp)
$LCFI2:
	move	$fp,$sp
$LCFI3:
	sw	$4,0($fp)
	lw	$15,p
	lw	$15,0($15)
	lw	$15,0($15)
	lw	$4,p
	lw	$5,0($fp)
	jal	$31,$15
	move	$15,$0
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	ld	$31,24($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_Z2f1i
$LFE1:
	.size	_Z2f1i, .-_Z2f1i
	.align	2
	.globl	_Z2f2i
$LFB2:
	.ent	_Z2f2i
_Z2f2i:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI4:
	sd	$fp,16($sp)
$LCFI5:
	sd	$31,24($sp)
$LCFI6:
	move	$fp,$sp
$LCFI7:
	sw	$4,0($fp)
	lw	$15,p
	lw	$15,0($15)
	lw	$15,0($15)
	lw	$4,p
	lw	$5,0($fp)
	jal	$31,$15
	lw	$15,0($fp)
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	ld	$31,24($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_Z2f2i
$LFE2:
	.size	_Z2f2i, .-_Z2f2i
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
	.uleb128 0x20
	.byte	0x4
	.4byte	$LCFI2-$LCFI0
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -2
	.byte	0x11
	.uleb128 0x1e
	.sleb128 -4
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0xc
	.uleb128 0x1e
	.uleb128 0x20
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
	.4byte	$LCFI4-$LFB2
	.byte	0xe
	.uleb128 0x20
	.byte	0x4
	.4byte	$LCFI6-$LCFI4
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -2
	.byte	0x11
	.uleb128 0x1e
	.sleb128 -4
	.byte	0x4
	.4byte	$LCFI7-$LCFI6
	.byte	0xc
	.uleb128 0x1e
	.uleb128 0x20
	.align	2
$LEFDE3:
	.align	0
