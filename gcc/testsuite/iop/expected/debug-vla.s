	.file	1 "debug-vla.c"
gcc2_compiled.:
__gnu_compiled_c:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "debug-vla.c",100,0,0,$Ltext0
	.text
$Ltext0:
.stabs "int:t1=r1;-2147483648;2147483647;",128,0,0,0
.stabs "char:t2=r2;0;127;",128,0,0,0
.stabs "long int:t3=r3;-2147483648;2147483647;",128,0,0,0
.stabs "unsigned int:t4=r4;0;-1;",128,0,0,0
.stabs "long unsigned int:t5=r5;0;-1;",128,0,0,0
.stabs "long long int:t6=r1;01000000000000000000000;0777777777777777777777;",128,0,0,0
.stabs "long long unsigned int:t7=r1;0000000000000;01777777777777777777777;",128,0,0,0
.stabs "short int:t8=r8;-32768;32767;",128,0,0,0
.stabs "short unsigned int:t9=r9;0;65535;",128,0,0,0
.stabs "signed char:t10=r10;-128;127;",128,0,0,0
.stabs "unsigned char:t11=r11;0;255;",128,0,0,0
.stabs "float:t12=r1;4;0;",128,0,0,0
.stabs "double:t13=r1;8;0;",128,0,0,0
.stabs "long double:t14=r1;8;0;",128,0,0,0
.stabs "complex int:t15=s8real:1,0,32;imag:1,32,32;;",128,0,0,0
.stabs "complex float:t16=r16;4;0;",128,0,0,0
.stabs "complex double:t17=r17;8;0;",128,0,0,0
.stabs "complex long double:t18=r18;8;0;",128,0,0,0
.stabs "void:t19=19",128,0,0,0
	.align	2
	.globl	f
$LM1:
	.stabn 68,0,2,$LM1
.stabs "debug-vla.c",132,0,0,$Ltext0
	.ent	f
f:
	.frame	$fp,24,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-8
	.fmask	0x00000000,0
$LBB2:
$LBB3:
$LBE3:
$LBB4:
$LBE4:
$LBE2:
	subu	$sp,$sp,24
	sw	$fp,16($sp)
	move	$fp,$sp
	move	$2,$4
	lw	$fp,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	f
.stabs "f:F1",36,0,2,f
.stabs "n:P1",64,0,2,4
.stabn 192,0,0,$LBB2
.stabs "unused:r20=*21=ar0;0;-1;2",64,0,2,1
.stabn 192,0,0,$LBB3
.stabn 224,0,0,$LBE3
.stabs "other:r22=*23=ar0;0;-1;1",64,0,2,256
.stabn 192,0,0,$LBB4
.stabn 224,0,0,$LBE4
.stabn 224,0,0,$LBE2
