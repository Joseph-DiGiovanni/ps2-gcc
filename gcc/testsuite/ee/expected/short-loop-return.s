	.file	1 "short-loop-return.cc"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.align	2
	.p2align 3,,7
	.globl	find_or_first__Fv
$LFB1:
	.ent	find_or_first__Fv
find_or_first__Fv:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	sd	$31,0($sp)
$LCFI1:
	jal	find__Fv
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L5
	lui	$2,%hi(first) # high
	.set	macro
	.set	reorder

$L3:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.p2align 3,,7
$L5:
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	b	$L3
	lw	$2,%lo(first)($2)
	.set	macro
	.set	reorder

	.end	find_or_first__Fv
$LFE1:

	.section .eh_frame,"aw",@progbits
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
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE1:
	.align	0
