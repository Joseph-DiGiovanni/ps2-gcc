	.file	1 "unwind.cc"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	_Z1fi
$LFB1:
	.ent	_Z1fi
_Z1fi:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI0:
	sd	$16,16($sp)
$LCFI1:
	sd	$31,24($sp)
$LCFI2:
$LEHB0:
	.set	noreorder
	.set	nomacro
	jal	_Z1gi
	move	$16,$4
	.set	macro
	.set	reorder

$LEHE0:
	move	$4,$sp
$LEHB1:
	.set	noreorder
	.set	nomacro
	jal	_ZN1DD1Ev
	addu	$16,$16,1
	.set	macro
	.set	reorder

$LEHE1:
	move	$2,$16
	ld	$31,24($sp)
	ld	$16,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

$L6:
	move	$16,$4
	.set	noreorder
	.set	nomacro
	jal	_ZN1DD1Ev
	move	$4,$sp
	.set	macro
	.set	reorder

$LEHB2:
	.set	noreorder
	.set	nomacro
	jal	_Unwind_Resume
	move	$4,$16
	.set	macro
	.set	reorder

$LEHE2:
	.end	_Z1fi
$LFE1:
	.size	_Z1fi, .-_Z1fi
	.section	.gcc_except_table,"aw",@progbits
$LLSDA1:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 $LLSDACSE1-$LLSDACSB1
$LLSDACSB1:
	.uleb128 $LEHB0-$LFB1
	.uleb128 $LEHE0-$LEHB0
	.uleb128 $L6-$LFB1
	.uleb128 0x0
	.uleb128 $LEHB1-$LFB1
	.uleb128 $LEHE1-$LEHB1
	.uleb128 0x0
	.uleb128 0x0
	.uleb128 $LEHB2-$LFB1
	.uleb128 $LEHE2-$LEHB2
	.uleb128 0x0
	.uleb128 0x0
$LLSDACSE1:
	.text
	.align	2
	.p2align 3,,7
	.globl	_Z1ci
$LFB2:
	.ent	_Z1ci
_Z1ci:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI3:
	sd	$16,0($sp)
$LCFI4:
	sd	$31,8($sp)
$LCFI5:
$LEHB3:
	jal	_Z1gi
$LEHE3:
	move	$2,$0
$L8:
	ld	$16,0($sp)
	ld	$31,8($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

$L16:
	dli	$15,0x1		# 1
	beq	$5,$15,$L10
$LEHB4:
	jal	_Unwind_Resume
$LEHE4:
	.p2align 3
$L10:
	jal	__cxa_begin_catch
	.set	noreorder
	.set	nomacro
	jal	__cxa_end_catch
	lw	$16,0($2)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L8
	move	$2,$16
	.set	macro
	.set	reorder

	.end	_Z1ci
$LFE2:
	.size	_Z1ci, .-_Z1ci
	.section	.gcc_except_table
	.align	2
$LLSDA2:
	.byte	0xff
	.byte	0x0
	.uleb128 $LLSDATT2-$LLSDATTD2
$LLSDATTD2:
	.byte	0x1
	.uleb128 $LLSDACSE2-$LLSDACSB2
$LLSDACSB2:
	.uleb128 $LEHB3-$LFB2
	.uleb128 $LEHE3-$LEHB3
	.uleb128 $L16-$LFB2
	.uleb128 0x1
	.uleb128 $LEHB4-$LFB2
	.uleb128 $LEHE4-$LEHB4
	.uleb128 0x0
	.uleb128 0x0
$LLSDACSE2:
	.byte	0x1
	.byte	0x0
	.align	2
	.word	_ZTIi
$LLSDATT2:
	.text
	.section	.eh_frame,"aw",@progbits
$Lframe1:
	.4byte	$LECIE1-$LSCIE1
$LSCIE1:
	.4byte	0x0
	.byte	0x1
	.ascii	"zPL\000"
	.uleb128 0x1
	.sleb128 4
	.byte	0x1f
	.uleb128 0x6
	.byte	0x0
	.4byte	__gxx_personality_v0
	.byte	0x0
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
	.uleb128 0x4
	.4byte	$LLSDA1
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
	.uleb128 0x10
	.sleb128 -4
	.align	2
$LEFDE1:
$LSFDE3:
	.4byte	$LEFDE3-$LASFDE3
$LASFDE3:
	.4byte	$LASFDE3-$Lframe1
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.uleb128 0x4
	.4byte	$LLSDA2
	.byte	0x4
	.4byte	$LCFI3-$LFB2
	.byte	0xe
	.uleb128 0x10
	.byte	0x4
	.4byte	$LCFI5-$LCFI3
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -2
	.byte	0x11
	.uleb128 0x10
	.sleb128 -4
	.align	2
$LEFDE3:
	.align	0
