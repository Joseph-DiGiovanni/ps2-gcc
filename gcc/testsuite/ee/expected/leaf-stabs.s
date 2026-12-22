	.file	1 "leaf-stabs.c"
	.section .mdebug.eabi64
	.previous
	.stabs	"DIR/",100,0,0,$Ltext0
	.stabs	"leaf-stabs.c",100,0,0,$Ltext0
	.text
$Ltext0:
	.stabs	"gcc2_compiled.",60,0,0,0
	.stabs	"int:t1=r1;-2147483648;2147483647;",128,0,0,0
	.stabs	"char:t2=r2;0;127;",128,0,0,0
	.stabs	"long int:t3=@s64;r3;001000000000000000000000;000777777777777777777777;",128,0,0,0
	.stabs	"unsigned int:t4=r4;000000000000000000000000;000000000000037777777777;",128,0,0,0
	.stabs	"long unsigned int:t5=@s64;r5;000000000000000000000000;001777777777777777777777;",128,0,0,0
	.stabs	"long long int:t6=@s64;r6;001000000000000000000000;000777777777777777777777;",128,0,0,0
	.stabs	"long long unsigned int:t7=@s64;r7;000000000000000000000000;001777777777777777777777;",128,0,0,0
	.stabs	"short int:t8=@s16;r8;-32768;32767;",128,0,0,0
	.stabs	"short unsigned int:t9=@s16;r9;0;65535;",128,0,0,0
	.stabs	"signed char:t10=@s8;r10;-128;127;",128,0,0,0
	.stabs	"unsigned char:t11=@s8;r11;0;255;",128,0,0,0
	.stabs	"__int128_t:t12=@s128;r12;000000000000000000000000;0377777777777777777777777777777777;",128,0,0,0
	.stabs	"__uint128_t:t13=@s128;r13;000000000000000000000000;0377777777777777777777777777777777;",128,0,0,0
	.stabs	"float:t14=r1;4;0;",128,0,0,0
	.stabs	"double:t15=r1;8;0;",128,0,0,0
	.stabs	"long double:t16=r1;8;0;",128,0,0,0
	.stabs	"complex int:t17=s8real:1,0,32;imag:1,32,32;;",128,0,0,0
	.stabs	"complex float:t18=r18;8;0;",128,0,0,0
	.stabs	"complex double:t19=r19;16;0;",128,0,0,0
	.stabs	"complex long double:t20=r20;16;0;",128,0,0,0
	.stabs	"__builtin_va_list:t21=*22=22",128,0,0,0
	.stabs	"_Bool:t23=@s8;-16;",128,0,0,0
	.align	2
	.p2align 3,,7
	.globl	foo
$LM1:
	.stabn	68,0,4,$LM1
	.stabs	"leaf-stabs.c",132,0,0,$Ltext0
	.ent	foo
foo:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$LBB2:
	subu	$sp,$sp,16
$LM2:
	.stabn	68,0,6,$LM2
$LM3:
	.stabn	68,0,8,$LM3
$LBE2:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	foo
	.size	foo, .-foo
	.stabs	"foo:F3",36,0,4,foo
	.stabs	"x:3",128,0,5,-16
	.stabn	192,0,0,$LBB2
	.stabn	224,0,0,$LBE2
$Lscope0:
	.stabs	"",36,0,0,$Lscope0-foo
