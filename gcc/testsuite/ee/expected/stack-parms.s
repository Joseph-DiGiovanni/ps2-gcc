	.file	1 "stack-parms.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "stack-parms.c",100,0,0,$Ltext0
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
.stabs "signed char:t10=@s8;r10;-128;127;",128,0,0,0
.stabs "unsigned char:t11=@s8;r11;0;255;",128,0,0,0
.stabs "float:t12=r1;4;0;",128,0,0,0
.stabs "double:t13=r1;8;0;",128,0,0,0
.stabs "long double:t14=r1;8;0;",128,0,0,0
.stabs "complex int:t15=s8real:1,0,32;imag:1,32,32;;",128,0,0,0
.stabs "complex float:t16=r16;8;0;",128,0,0,0
.stabs "complex double:t17=r17;16;0;",128,0,0,0
.stabs "complex long double:t18=r18;16;0;",128,0,0,0
.stabs "__builtin_va_list:t19=*20=20",128,0,0,0
	.align	2
	.p2align 3,,7
	.globl	lives_on_stack
	.text
$LM1:
	.stabn 68,0,10,$LM1
.stabs "stack-parms.c",132,0,0,$Ltext0
	.ent	lives_on_stack
lives_on_stack:
	.frame	$sp,96,$31		# vars= 16, regs= 10/0, args= 0, extra= 0
	.mask	0xc0ff0000,-8
	.fmask	0x00000000,0
$LBB2:
$LBE2:
	subu	$sp,$sp,96
	sd	$18,32($sp)
	lw	$18,104($sp)
	sd	$19,40($sp)
	move	$19,$5
$LM2:
	.stabn 68,0,13,$LM2
	lw	$5,96($sp)
$LM3:
	.stabn 68,0,10,$LM3
	sd	$16,16($sp)
	move	$16,$6
	sd	$17,24($sp)
	move	$17,$4
$LM4:
	.stabn 68,0,13,$LM4
	move	$6,$18
	move	$4,$sp
$LM5:
	.stabn 68,0,10,$LM5
	sd	$20,48($sp)
	move	$20,$7
	sd	$21,56($sp)
	move	$21,$11
	sd	$22,64($sp)
	move	$22,$9
	sd	$23,72($sp)
	move	$23,$10
	sd	$fp,80($sp)
	sd	$31,88($sp)
$LM6:
	.stabn 68,0,13,$LM6
	.set	noreorder
	.set	nomacro
	jal	h
	move	$fp,$8
	.set	macro
	.set	reorder

$LM7:
	.stabn 68,0,14,$LM7
	addu	$17,$17,$20
	addu	$16,$16,$19
	lw	$7,4($sp)
	addu	$4,$17,$16
	addu	$5,$fp,$22
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$6,$23,$21
	.set	macro
	.set	reorder

	lw	$5,96($sp)
	lw	$4,0($sp)
	sll	$3,$5,1
	ld	$16,16($sp)
	addu	$3,$3,$5
	addu	$2,$2,$4
	addu	$18,$18,$3
	lw	$3,112($sp)
	addu	$2,$2,$18
	ld	$18,32($sp)
	ld	$17,24($sp)
	addu	$2,$2,$3
	ld	$19,40($sp)
	ld	$20,48($sp)
	ld	$21,56($sp)
	ld	$22,64($sp)
	ld	$23,72($sp)
	ld	$fp,80($sp)
	ld	$31,88($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	lives_on_stack
.stabs "lives_on_stack:F1",36,0,10,lives_on_stack
.stabs "a:P1",64,0,8,17
.stabs "b:P1",64,0,8,19
.stabs "c:P1",64,0,8,16
.stabs "d:P1",64,0,8,20
.stabs "e:P1",64,0,8,30
.stabs "f:P1",64,0,8,22
.stabs "g1:P1",64,0,8,23
.stabs "h1:P1",64,0,8,21
.stabs "i:p1",160,0,9,0
.stabs "j:p1",160,0,9,8
.stabs "k:p1",160,0,9,16
.stabs "i:1",128,0,9,0
.stabs "j:r1",64,0,9,18
.stabs "k:1",128,0,9,16
.stabs "x:21=ar22=r22;000000000000000000000000;000000000000037777777777;;0;3;1",128,0,11,-96
$Lscope0:
.stabs "",36,0,0,$Lscope0-lives_on_stack
	.align	2
	.p2align 3,,7
	.globl	lives_in_register
	.text
$LM8:
	.stabn 68,0,20,$LM8
.stabs "stack-parms.c",132,0,0,$Ltext0
	.ent	lives_in_register
lives_in_register:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
$LBB3:
$LBE3:
	subu	$sp,$sp,16
	sd	$16,0($sp)
	lw	$16,16($sp)
	sd	$31,8($sp)
$LM9:
	.stabn 68,0,21,$LM9
	.set	noreorder
	.set	nomacro
	jal	g
	move	$7,$16
	.set	macro
	.set	reorder

$LM10:
	.stabn 68,0,23,$LM10
	addu	$2,$2,$16
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	lives_in_register
.stabs "lives_in_register:F1",36,0,20,lives_in_register
.stabs "a:P1",64,0,18,4
.stabs "b:P1",64,0,18,5
.stabs "c:P1",64,0,18,6
.stabs "d:P1",64,0,18,7
.stabs "e:P1",64,0,18,8
.stabs "f:P1",64,0,18,9
.stabs "g1:P1",64,0,18,10
.stabs "h1:P1",64,0,18,11
.stabs "i:p1",160,0,19,0
.stabs "i:r1",64,0,19,16
.stabn 192,0,0,$LBB3
.stabn 224,0,0,$LBE3
$Lscope1:
.stabs "",36,0,0,$Lscope1-lives_in_register
