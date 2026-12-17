	.file	1 "float-insns.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	mn__Fff
$LFB1:
	.file	2 "float-insns.cc"
	.ent	mn__Fff
mn__Fff:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mov.s	$f0,$f12
	c.ole.s	$f0,$f13
	#nop
	.set	noreorder
	.set	nomacro
	bc1fl	$L5
	mov.s	$f0,$f13
	.set	macro
	.set	reorder

$L5:
	j	$31
	.end	mn__Fff
$LFE1:
	.p2align 3
	.globl	mx__Fff
$LFB2:
	.ent	mx__Fff
mx__Fff:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mov.s	$f0,$f12
	c.ole.s	$f13,$f0
	#nop
	.set	noreorder
	.set	nomacro
	bc1fl	$L9
	mov.s	$f0,$f13
	.set	macro
	.set	reorder

$L9:
	j	$31
	.end	mx__Fff
$LFE2:
	.p2align 3
	.globl	lt__Fff
$LFB3:
	.ent	lt__Fff
lt__Fff:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.olt.s	$f12,$f13
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L13
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	move	$2,$0
$L13:
	j	$31
	.end	lt__Fff
$LFE3:
	.p2align 3
	.globl	le__Fff
$LFB4:
	.ent	le__Fff
le__Fff:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.ole.s	$f12,$f13
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L17
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	move	$2,$0
$L17:
	j	$31
	.end	le__Fff
$LFE4:
	.p2align 3
	.globl	gt__Fff
$LFB5:
	.ent	gt__Fff
gt__Fff:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.olt.s	$f13,$f12
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L21
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	move	$2,$0
$L21:
	j	$31
	.end	gt__Fff
$LFE5:
	.p2align 3
	.globl	ge__Fff
$LFB6:
	.ent	ge__Fff
ge__Fff:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.ole.s	$f13,$f12
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L25
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	move	$2,$0
$L25:
	j	$31
	.end	ge__Fff
$LFE6:
	.p2align 3
	.globl	eq__Fff
$LFB7:
	.ent	eq__Fff
eq__Fff:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	c.eq.s	$f12,$f13
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L29
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	move	$2,$0
$L29:
	j	$31
	.end	eq__Fff
$LFE7:
	.p2align 3
	.globl	tr__Ff
$LFB8:
	.ent	tr__Ff
tr__Ff:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	sd	$31,0($sp)
$LCFI1:
	jal	fptosi
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	tr__Ff
$LFE8:
	.p2align 3
	.globl	tu__Ff
$LFB9:
	.ent	tu__Ff
tu__Ff:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI2:
	sd	$31,0($sp)
$LCFI3:
	jal	fptoui
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	tu__Ff
$LFE9:
	.p2align 3
	.globl	fl__Fi
$LFB10:
	.ent	fl__Fi
fl__Fi:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtc1	$4,$f0
	cvt.s.w	$f0,$f0
	j	$31
	.end	fl__Fi
$LFE10:

	.data
	.align	2
	.globl	_GLOBAL_$F$mn__Fff
_GLOBAL_$F$mn__Fff:
__FRAME_BEGIN__:
	.4byte	$LECIE1-$LSCIE1
$LSCIE1:
	.4byte	0x0
	.byte	0x1
	.byte	0x0
	.byte	0x1
	.byte	0x78
	.byte	0x40
	.byte	0xc
	.byte	0x1d
	.byte	0x0
	.byte	0x9
	.byte	0x40
	.byte	0x1f
	.align	2
$LECIE1:
	.4byte	$LEFDE1-$LSFDE1
$LSFDE1:
	.4byte	$LSFDE1-__FRAME_BEGIN__
	.4byte	$LFB1
	.4byte	$LFE1-$LFB1
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.align	2
$LEFDE3:
	.4byte	$LEFDE5-$LSFDE5
$LSFDE5:
	.4byte	$LSFDE5-__FRAME_BEGIN__
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.align	2
$LEFDE5:
	.4byte	$LEFDE7-$LSFDE7
$LSFDE7:
	.4byte	$LSFDE7-__FRAME_BEGIN__
	.4byte	$LFB4
	.4byte	$LFE4-$LFB4
	.align	2
$LEFDE7:
	.4byte	$LEFDE9-$LSFDE9
$LSFDE9:
	.4byte	$LSFDE9-__FRAME_BEGIN__
	.4byte	$LFB5
	.4byte	$LFE5-$LFB5
	.align	2
$LEFDE9:
	.4byte	$LEFDE11-$LSFDE11
$LSFDE11:
	.4byte	$LSFDE11-__FRAME_BEGIN__
	.4byte	$LFB6
	.4byte	$LFE6-$LFB6
	.align	2
$LEFDE11:
	.4byte	$LEFDE13-$LSFDE13
$LSFDE13:
	.4byte	$LSFDE13-__FRAME_BEGIN__
	.4byte	$LFB7
	.4byte	$LFE7-$LFB7
	.align	2
$LEFDE13:
	.4byte	$LEFDE15-$LSFDE15
$LSFDE15:
	.4byte	$LSFDE15-__FRAME_BEGIN__
	.4byte	$LFB8
	.4byte	$LFE8-$LFB8
	.byte	0x4
	.4byte	$LCFI0-$LFB8
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE15:
	.4byte	$LEFDE17-$LSFDE17
$LSFDE17:
	.4byte	$LSFDE17-__FRAME_BEGIN__
	.4byte	$LFB9
	.4byte	$LFE9-$LFB9
	.byte	0x4
	.4byte	$LCFI2-$LFB9
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE17:
	.4byte	$LEFDE19-$LSFDE19
$LSFDE19:
	.4byte	$LSFDE19-__FRAME_BEGIN__
	.4byte	$LFB10
	.4byte	$LFE10-$LFB10
	.align	2
$LEFDE19:
	.4byte	0x0
	.align	0
