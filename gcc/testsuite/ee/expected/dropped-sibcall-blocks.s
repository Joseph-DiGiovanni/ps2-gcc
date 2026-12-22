	.file	1 "dropped-sibcall-blocks.i"
	#@stabs
gcc2_compiled.:
__gnu_compiled_c:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "dropped-sibcall-blocks.i",100,0,0,$Ltext0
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
.stabs "float:t12=r1;4;0;",128,0,0,0
.stabs "double:t13=r1;8;0;",128,0,0,0
.stabs "long double:t14=r1;8;0;",128,0,0,0
.stabs "complex int:t15=s8real:1,0,32;imag:1,32,32;;",128,0,0,0
.stabs "complex float:t16=r16;4;0;",128,0,0,0
.stabs "complex double:t17=r17;8;0;",128,0,0,0
.stabs "complex long double:t18=r18;8;0;",128,0,0,0
.stabs "void:t19=19",128,0,0,0
	.rdata
	.align	3
$LC0:
	.ascii	"a\000"
	.text
	.p2align 3
	.globl	g1
.stabs "dropped-sibcall-blocks.c",132,0,0,$Ltext1
$Ltext1:
$LM1:
	.stabn 68,0,6,$LM1
.stabs "dropped-sibcall-blocks.c",132,0,0,$Ltext0
	.ent	g1
g1:
	.frame	$sp,32,$31		# vars= 0, regs= 2/0, args= 16, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
$LBB2:
$LBB3:
$LBB4:
$LBE4:
$LBE3:
$LBE2:
$LBB5:
$LBB6:
$LBB7:
$LBE7:
$LBE6:
$LBE5:
$LBB8:
$LM2:
	.stabn 68,0,4,$LM2
$LBB9:
$LBB10:
$LBB11:
$LBE11:
$LBE10:
$LBE9:
$LBB12:
$LBB13:
$LBB14:
$LBE14:
$LBE13:
$LBE12:
$LM3:
	.stabn 68,0,6,$LM3
	subu	$sp,$sp,32
	lui	$4,%hi($LC0) # high
	li	$2,8			# 0x8
	li	$3,9			# 0x9
	sd	$31,16($sp)
	addiu	$4,$4,%lo($LC0) # low
	sw	$2,0($sp)
	li	$5,1			# 0x1
	sw	$3,8($sp)
	li	$6,2			# 0x2
	li	$7,3			# 0x3
	li	$8,4			# 0x4
	li	$9,5			# 0x5
	li	$10,6			# 0x6
	.set	noreorder
	.set	nomacro
	jal	h
	li	$11,7			# 0x7
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

$LBE8:
	.end	g1
.stabs "g1:F19",36,0,6,g1
.stabs "p:P20=*2",64,0,6,4
.stabn 192,0,0,$LBB2
.stabn 192,0,0,$LBB3
.stabn 192,0,0,$LBB4
.stabn 192,0,0,$LBB5
.stabn 224,0,0,$LBE5
.stabn 224,0,0,$LBE4
.stabn 224,0,0,$LBE3
.stabn 192,0,0,$LBB6
.stabn 192,0,0,$LBB7
.stabn 192,0,0,$LBB8
.stabn 224,0,0,$LBE8
.stabn 224,0,0,$LBE7
.stabn 224,0,0,$LBE6
.stabn 192,0,0,$LBB9
.stabn 192,0,0,$LBB10
.stabn 192,0,0,$LBB11
.stabn 224,0,0,$LBE11
.stabn 224,0,0,$LBE10
.stabn 224,0,0,$LBE9
.stabn 192,0,0,$LBB12
.stabn 192,0,0,$LBB13
.stabn 192,0,0,$LBB14
.stabn 224,0,0,$LBE14
.stabn 224,0,0,$LBE13
.stabn 224,0,0,$LBE12
.stabn 224,0,0,$LBE2
$Lscope0:
.stabs "",36,0,0,$Lscope0-g1
	.p2align 3
	.globl	g2
$LM4:
	.stabn 68,0,7,$LM4
.stabs "dropped-sibcall-blocks.c",132,0,0,$Ltext0
	.ent	g2
g2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$LBB15:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

$LBB16:
$LBB17:
$LBB18:
$LBE18:
$LBE17:
$LBE16:
$LBB19:
$LBB20:
$LBB21:
$LBE21:
$LBE20:
$LBE19:
$LBE15:
	.end	g2
.stabs "g2:F1",36,0,7,g2
.stabs "a:P1",64,0,7,4
.stabn 192,0,0,$LBB15
.stabn 192,0,0,$LBB16
.stabn 192,0,0,$LBB17
.stabn 192,0,0,$LBB18
.stabn 224,0,0,$LBE18
.stabn 224,0,0,$LBE17
.stabn 224,0,0,$LBE16
.stabn 192,0,0,$LBB19
.stabn 192,0,0,$LBB20
.stabn 192,0,0,$LBB21
.stabn 224,0,0,$LBE21
.stabn 224,0,0,$LBE20
.stabn 224,0,0,$LBE19
.stabn 224,0,0,$LBE15
$Lscope1:
.stabs "",36,0,0,$Lscope1-g2
	.p2align 3
	.globl	g3
$LM5:
	.stabn 68,0,8,$LM5
.stabs "dropped-sibcall-blocks.c",132,0,0,$Ltext0
	.ent	g3
g3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$LBB22:
	li	$3,2			# 0x2
	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	j	$31
	movz	$2,$3,$4
	.set	macro
	.set	reorder

$LBB23:
$LBB24:
$LBB25:
$LBE25:
$LBE24:
$LBE23:
$LBB26:
$LBB27:
$LBB28:
$LBE28:
$LBE27:
$LBE26:
$LBE22:
	.end	g3
.stabs "g3:F1",36,0,8,g3
.stabs "a:P1",64,0,8,4
.stabn 192,0,0,$LBB22
.stabn 192,0,0,$LBB23
.stabn 192,0,0,$LBB24
.stabn 192,0,0,$LBB25
.stabn 224,0,0,$LBE25
.stabn 224,0,0,$LBE24
.stabn 224,0,0,$LBE23
.stabn 192,0,0,$LBB26
.stabn 192,0,0,$LBB27
.stabn 192,0,0,$LBB28
.stabn 224,0,0,$LBE28
.stabn 224,0,0,$LBE27
.stabn 224,0,0,$LBE26
.stabn 224,0,0,$LBE22
$Lscope2:
.stabs "",36,0,0,$Lscope2-g3
