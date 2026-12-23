	.file	1 "reference-parm-stabs.cc"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_cplusplus:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "reference-parm-stabs.cc",100,0,0,$Ltext0
	.text
$Ltext0:
.stabs "int:t1=r1;-2147483648;2147483647;",128,0,0,0
.stabs "char:t2=r2;0;127;",128,0,0,0
.stabs "long int:t3=@s64;r3;001000000000000000000000;000777777777777777777777;",128,0,0,0
.stabs "unsigned int:t4=r4;000000000000000000000000;000000000000037777777777;",128,0,0,0
.stabs "long unsigned int:t5=@s64;r5;000000000000000000000000;001777777777777777777777;",128,0,0,0
.stabs "long long int:t6=@s64;r6;001000000000000000000000;000777777777777777777777;",128,0,0,0
.stabs "long long unsigned int:t7=@s64;r7;000000000000000000000000;001777777777777777777777;",128,0,0,0
.stabs "short int:t8=@s16;r8;-32768;32767;",128,0,0,0
.stabs "short unsigned int:t9=@s16;r9;0;65535;",128,0,0,0
.stabs "__int128_t:t10=@s128;r10;000000000000000000000000;0377777777777777777777777777777777;",128,0,0,0
.stabs "__uint128_t:t11=@s128;r11;000000000000000000000000;0377777777777777777777777777777777;",128,0,0,0
.stabs "signed char:t12=@s8;r12;-128;127;",128,0,0,0
.stabs "unsigned char:t13=@s8;r13;0;255;",128,0,0,0
.stabs "bool:t14=@s32;-16;",128,0,0,0
.stabs "float:t15=r1;4;0;",128,0,0,0
.stabs "double:t16=r1;8;0;",128,0,0,0
.stabs "long double:t17=r1;8;0;",128,0,0,0
.stabs "complex int:t18=s8real:1,0,32;imag:1,32,32;;",128,0,0,0
.stabs "complex float:t19=r19;8;0;",128,0,0,0
.stabs "complex double:t20=r20;16;0;",128,0,0,0
.stabs "complex long double:t21=r21;16;0;",128,0,0,0
.stabs "__builtin_va_list:t22=*23=23",128,0,0,0
.stabs "__wchar_t:t24=r24;000000000000000000000000;000000000000037777777777;",128,0,0,0
.stabs "__vtbl_ptr_type:t25=s8__delta:8,0,16;__index:8,16,16;__pfn:22,32,32;__delta2:8,32,16;;",128,0,0,0
.stabs "c:T26=s4i:1,0,32;operator=::27=##28=&26;:__as__1cRC1c;2A.;c::29=##30=*26;:RC1c;2A.;;",128,0,0,0
.stabs "c:Tt26",128,0,4,0
	.align	2
	.globl	f1__FG1c
$LFB1:
$LM1:
	.stabn 68,0,7,$LM1
.stabs "reference-parm-stabs.cc",132,0,0,$Ltext0
	.ent	f1__FG1c
f1__FG1c:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
$LBB2:
	subu	$sp,$sp,32
$LCFI0:
	sd	$fp,16($sp)
$LCFI1:
	sd	$31,24($sp)
$LCFI2:
	move	$fp,$sp
$LCFI3:
	jal	g__Fv
	move	$sp,$fp
	ld	$fp,16($sp)
	ld	$31,24($sp)
	addu	$sp,$sp,32
	j	$31
$LBE2:
	.end	f1__FG1c
$LFE1:
.stabs "f1__FG1c:F23",36,0,7,f1__FG1c
.stabs "a:p26",160,0,7,0
.stabn 192,0,0,$LBB2
.stabn 224,0,0,$LBE2
$Lscope0:
.stabs "",36,0,0,$Lscope0-f1__FG1c
	.align	2
	.globl	f2__FiG1cT1
$LFB2:
$LM2:
	.stabn 68,0,8,$LM2
.stabs "reference-parm-stabs.cc",132,0,0,$Ltext0
	.ent	f2__FiG1cT1
f2__FiG1cT1:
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
$LBB3:
	jal	g__Fv
	move	$sp,$fp
	ld	$fp,16($sp)
	ld	$31,24($sp)
	addu	$sp,$sp,32
	j	$31
$LBE3:
	.end	f2__FiG1cT1
$LFE2:
.stabs "f2__FiG1cT1:F23",36,0,8,f2__FiG1cT1
.stabs "i:p1",160,0,8,-32
.stabs "a:p26",160,0,8,0
.stabs "a:28",128,0,8,4
.stabs "b:p26",160,0,8,0
.stabs "b:28",128,0,8,8
.stabn 192,0,0,$LBB3
.stabn 224,0,0,$LBE3
$Lscope1:
.stabs "",36,0,0,$Lscope1-f2__FiG1cT1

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
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x9e
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x5
	.byte	0x40
	.byte	0x1
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0xc
	.byte	0x1e
	.byte	0x20
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.byte	0x4
	.4byte	$LCFI4-$LFB2
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI5-$LCFI4
	.byte	0x9e
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI6-$LCFI5
	.byte	0x5
	.byte	0x40
	.byte	0x1
	.byte	0x4
	.4byte	$LCFI7-$LCFI6
	.byte	0xc
	.byte	0x1e
	.byte	0x20
	.align	2
$LEFDE3:
	.align	0
