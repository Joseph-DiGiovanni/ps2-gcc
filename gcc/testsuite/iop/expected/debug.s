	.file	1 "debug.c"
gcc2_compiled.:
__gnu_compiled_c:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "debug.c",100,0,0,$Ltext0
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
.stabs "node:T20=s16next:21=*20,0,32;key:1,32,32;bits:4,64,5;more:4,69,11;u:22=u4f:12,0,32;c:23=ar0;0;3;2,0,32;;,96,32;;",128,0,0,0
.stabs "node:t24=20",128,0,2,0
.stabs "color:T25=ered:0,green:5,blue:6,;",128,0,0,0
	.globl	count
	.sdata
.stabs "count:G1",32,0,3,0
	.align	2
count:
	.word	3
	.globl	pi
.stabs "pi:G13",32,0,3,0
	.align	3
pi:
	.word	0x00000000		# 3.5
	.word	0x400c0000
	.text
	.align	2
	.text
$LM1:
	.stabn 68,0,4,$LM1
.stabs "debug.c",132,0,0,$Ltext0
	.ent	walk
walk:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$LBB2:
$LBB3:
	move	$3,$0
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L3
	addu	$5,$5,$6
	.set	macro
	.set	reorder

$L4:
	lw	$2,4($4)
	#nop
	beq	$2,$5,$L3
	lw	$4,0($4)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L4
	addu	$3,$3,1
	.set	macro
	.set	reorder

$L3:
$LBE3:
$LBE2:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	walk
.stabs "walk:f1",36,0,4,walk
.stabs "n:P26=*24",64,0,4,4
.stabs "key:P1",64,0,4,5
.stabs "c:P25",64,0,4,6
.stabs "i:r1",64,0,4,3
.stabn 192,0,0,$LBB2
.stabs "inner:r1",64,0,4,5
.stabn 192,0,0,$LBB3
.stabn 224,0,0,$LBE3
.stabn 224,0,0,$LBE2

	.lcomm	calls.4,4
	.align	2
	.globl	find
	.text
$LM2:
	.stabn 68,0,5,$LM2
.stabs "debug.c",132,0,0,$Ltext0
	.ent	find
find:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
$LBB4:
$LBE4:
	subu	$sp,$sp,24
	move	$5,$4
	lw	$2,calls.4
	lw	$4,head
	sw	$31,16($sp)
	addu	$2,$2,1
	sw	$2,calls.4
	.set	noreorder
	.set	nomacro
	jal	walk
	li	$6,6			# 0x00000006
	.set	macro
	.set	reorder

	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	find
.stabs "find:F1",36,0,5,find
.stabs "key:P1",64,0,5,4
.stabs "calls:V1",40,0,5,calls.4
.stabn 192,0,0,$LBB4
.stabn 224,0,0,$LBE4
.stabs "head:S26",40,0,3,head

	.lcomm	head,4
