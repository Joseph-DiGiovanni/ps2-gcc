	.file	1 "asm-template.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	f__H1Zi_X01_X01
$LFB1:
	.file	2 "asm-template.cc"
	.ent	f__H1Zi_X01_X01
f__H1Zi_X01_X01:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	x $2,$4
	y $2
 #NO_APP
	j	$31
	.end	f__H1Zi_X01_X01
$LFE1:
	.p2align 3
	.globl	f__H1Zl_X01_X01
$LFB2:
	.ent	f__H1Zl_X01_X01
f__H1Zl_X01_X01:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	x $2,$4
	y $2
 #NO_APP
	j	$31
	.end	f__H1Zl_X01_X01
$LFE2:

	.data
	.align	2
	.globl	_GLOBAL_$F$f__H1Zi_X01_X01
_GLOBAL_$F$f__H1Zi_X01_X01:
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
	.4byte	0x0
	.align	0
