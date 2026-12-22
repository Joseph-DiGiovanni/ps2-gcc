	.file	1 "int128-types.ii"
	#@stabs
gcc2_compiled.:
__gnu_compiled_cplusplus:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "int128-types.ii",100,0,0,$Ltext0
	.text
$Ltext0:
.stabs "int:t1=r1;00000000000000000000000000000000020000000000;00000000000000000000000000000000017777777777;",128,0,0,0
.stabs "char:t2=r2;0;127;",128,0,0,0
.stabs "long int:t3=r1;00000000000000000000001000000000000000000000;00000000000000000000000777777777777777777777;",128,0,0,0
.stabs "unsigned int:t4=r1;00000000000000000000000000000000000000000000;00000000000000000000000000000000037777777777;",128,0,0,0
.stabs "long unsigned int:t5=r1;00000000000000000000000000000000000000000000;00000000000000000000001777777777777777777777;",128,0,0,0
.stabs "long long int:t6=r1;00000000000000000000001000000000000000000000;00000000000000000000000777777777777777777777;",128,0,0,0
.stabs "long long unsigned int:t7=r1;00000000000000000000000000000000000000000000;00000000000000000000001777777777777777777777;",128,0,0,0
.stabs "short int:t8=r8;-32768;32767;",128,0,0,0
.stabs "short unsigned int:t9=r9;0;65535;",128,0,0,0
.stabs "signed char:t10=r10;-128;127;",128,0,0,0
.stabs "unsigned char:t11=r11;0;255;",128,0,0,0
.stabs "__int128_t:t12=r1;02000000000000000000000000000000000000000000;01777777777777777777777777777777777777777777;",128,0,0,0
.stabs "__uint128_t:t13=r1;00000000000000000000000000000000000000000000;03777777777777777777777777777777777777777777;",128,0,0,0
.stabs "float:t14=r1;4;0;",128,0,0,0
.stabs "double:t15=r1;8;0;",128,0,0,0
.stabs "long double:t16=r1;8;0;",128,0,0,0
.stabs "complex int:t17=s8real:1,0,32;imag:1,32,32;;",128,0,0,0
.stabs "complex float:t18=r18;4;0;",128,0,0,0
.stabs "complex double:t19=r19;8;0;",128,0,0,0
.stabs "complex long double:t20=r20;8;0;",128,0,0,0
.stabs "bool:t21=@s32;-16;",128,0,0,0
.stabs "void:t22=22",128,0,0,0
.stabs "__wchar_t:t23=r1;00000000000000000000000000000000020000000000;00000000000000000000000000000000017777777777;",128,0,0,0
.stabs "__vtbl_ptr_type:t24=s8__delta:8,0,16;__index:8,16,16;__pfn:25=*22,32,32;__delta2:8,32,16;;",128,0,0,0
.stabs "ti:t26=27=r1;02000000000000000000000000000000000000000000;01777777777777777777777777777777777777777777;",128,0,3,0
.stabs "tu:t28=29=r1;00000000000000000000000000000000000000000000;03777777777777777777777777777777777777777777;",128,0,4,0
	.p2align 3
	.globl	f__FI80I80UI80UI80
$LFB1:
.stabs "int128-types.cc",132,0,0,$Ltext1
$Ltext1:
$LM1:
	.stabn 68,0,5,$LM1
.stabs "int128-types.cc",132,0,0,$Ltext0
	.ent	f__FI80I80UI80UI80
f__FI80I80UI80UI80:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$LBB2:
$LBE2:
	j	$31
	.end	f__FI80I80UI80UI80
$LFE1:
.stabs "f__FI80I80UI80UI80:F22",36,0,5,f__FI80I80UI80UI80
.stabn 192,0,0,$LBB2
.stabn 224,0,0,$LBE2
$Lscope0:
.stabs "",36,0,0,$Lscope0-f__FI80I80UI80UI80
	.p2align 3
	.globl	g__FPI80PI80T0
$LFB2:
$LM2:
	.stabn 68,0,6,$LM2
.stabs "int128-types.cc",132,0,0,$Ltext0
	.ent	g__FPI80PI80T0
g__FPI80PI80T0:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$LBB3:
$LBE3:
	j	$31
	.end	g__FPI80PI80T0
$LFE2:
.stabs "g__FPI80PI80T0:F22",36,0,6,g__FPI80PI80T0
.stabn 192,0,0,$LBB3
.stabn 224,0,0,$LBE3
$Lscope1:
.stabs "",36,0,0,$Lscope1-g__FPI80PI80T0
	.p2align 3
	.globl	u__FPI80PI80
$LFB3:
$LM3:
	.stabn 68,0,8,$LM3
.stabs "int128-types.cc",132,0,0,$Ltext0
	.ent	u__FPI80PI80
u__FPI80PI80:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
$LBB4:
	subu	$sp,$sp,48
$LCFI0:
	sd	$17,16($sp)
$LCFI1:
	sd	$16,0($sp)
$LCFI2:
	sd	$31,32($sp)
$LCFI3:
	.set	noreorder
	.set	nomacro
	jal	sz__H1ZI80_PX01_i
	move	$17,$5
	.set	macro
	.set	reorder

	move	$16,$2
	.set	noreorder
	.set	nomacro
	jal	sz__H1ZI80_PX01_i
	move	$4,$17
	.set	macro
	.set	reorder

	addu	$2,$16,$2
	ld	$31,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

$LBE4:
	.end	u__FPI80PI80
$LFE3:
.stabs "u__FPI80PI80:F1",36,0,8,u__FPI80PI80
.stabs "a:P30=*12",64,0,8,4
.stabs "b:P31=*26",64,0,8,17
.stabn 192,0,0,$LBB4
.stabn 224,0,0,$LBE4
$Lscope2:
.stabs "",36,0,0,$Lscope2-u__FPI80PI80
	.p2align 3
	.weak	sz__H1ZI80_PX01_i
$LFB4:
$LM4:
	.stabn 68,0,7,$LM4
.stabs "int128-types.cc",132,0,0,$Ltext0
	.ent	sz__H1ZI80_PX01_i
sz__H1ZI80_PX01_i:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$LBB5:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,16			# 0x10
	.set	macro
	.set	reorder

$LBE5:
	.end	sz__H1ZI80_PX01_i
$LFE4:
.stabs "sz__H1ZI80_PX01_i:F1",36,0,7,sz__H1ZI80_PX01_i
.stabn 192,0,0,$LBB5
.stabn 224,0,0,$LBE5
$Lscope3:
.stabs "",36,0,0,$Lscope3-sz__H1ZI80_PX01_i
	.p2align 3
	.weak	sz__H1ZI80_PX01_i
$LFB5:
$LM5:
	.stabn 68,0,7,$LM5
.stabs "int128-types.cc",132,0,0,$Ltext0
	.ent	sz__H1ZI80_PX01_i
sz__H1ZI80_PX01_i:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$LBB6:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,16			# 0x10
	.set	macro
	.set	reorder

$LBE6:
	.end	sz__H1ZI80_PX01_i
$LFE5:
.stabs "sz__H1ZI80_PX01_i:F1",36,0,7,sz__H1ZI80_PX01_i
.stabn 192,0,0,$LBB6
.stabn 224,0,0,$LBE6
$Lscope4:
.stabs "",36,0,0,$Lscope4-sz__H1ZI80_PX01_i

	.data
	.align	2
	.globl	_GLOBAL_$F$f__FI80I80UI80UI80
_GLOBAL_$F$f__FI80I80UI80UI80:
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
	.byte	0x4
	.4byte	$LCFI0-$LFB3
	.byte	0xe
	.byte	0x30
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x91
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x90
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0x5
	.byte	0x40
	.byte	0x2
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
	.4byte	0x0
	.align	0
