	.file	1 "dead-loop-eh.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	f__FUl
$LFB1:
	.file	2 "dead-loop-eh.cc"
	.ent	f__FUl
f__FUl:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI0:
	sd	$16,0($sp)
$LCFI1:
	sd	$31,16($sp)
$LCFI2:
	.set	noreorder
	.set	nomacro
	bltz	$4,$L4
	li	$16,-1			# 0xffffffffffffffff
	.set	macro
	.set	reorder

	jal	__floatdisf
	.set	noreorder
	.set	nomacro
	b	$L15
	slt	$2,$16,2
	.set	macro
	.set	reorder

	.p2align 2
$L4:
	dsrl	$2,$4,1
	andi	$4,$4,0x1
	.set	noreorder
	.set	nomacro
	jal	__floatdisf
	or	$4,$4,$2
	.set	macro
	.set	reorder

	add.s	$f0,$f0,$f0
	slt	$2,$16,2
$L15:
	cvt.w.s $f1,$f0
	mfc1	$4,$f1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L17
	lui	$3,%hi(gp) # high
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bltz	$16,$L17
	slt	$2,$16,4
	.set	macro
	.set	reorder

	lui	$3,%hi(gp) # high
$L8:
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	beq	$2,$0,$L8
	.set	noreorder
	.set	nomacro
	b	$L16
	lw	$2,%lo(gp)($3)
	.set	macro
	.set	reorder

	.p2align 2
$L17:
	#nop
	lw	$2,%lo(gp)($3)
$L16:
	ld	$31,16($sp)
	lw	$3,4($2)
	ld	$16,0($sp)
	lh	$2,0($3)
	#nop
	addu	$2,$4,$2
	subu	$2,$0,$2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f__FUl
$LFE1:

	.data
	.align	2
	.globl	_GLOBAL_$F$f__FUl
_GLOBAL_$F$f__FUl:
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
	.byte	0x4
	.4byte	$LCFI0-$LFB1
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE1:
	.4byte	0x0
	.align	0
