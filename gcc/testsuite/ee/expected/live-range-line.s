	.file	1 "live-range-line.c"
	.section .mdebug.eabi64
	.previous
	.stabs	"DIR/",100,0,0,$Ltext0
	.stabs	"live-range-line.c",100,0,0,$Ltext0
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
	.globl	f
$LM1:
	.stabn	68,0,6,$LM1
	.stabs	"live-range-line.c",132,0,0,$Ltext0
	.ent	f
f:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x801f0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LM2:
	.stabn	68,0,7,$LM2
$LBB2:
	sll	$15,$5,1
$LM3:
	.stabn	68,0,6,$LM3
	sd	$18,16($sp)
	sd	$16,0($sp)
	sd	$17,8($sp)
	move	$18,$4
	sd	$19,24($sp)
$LM4:
	.stabn	68,0,7,$LM4
	addu	$16,$15,$5
$LM5:
	.stabn	68,0,6,$LM5
	sd	$20,32($sp)
$LM6:
	.stabn	68,0,7,$LM6
	move	$17,$5
$LM7:
	.stabn	68,0,6,$LM7
	sd	$31,40($sp)
$LM8:
	.stabn	68,0,8,$LM8
	.set	noreorder
	.set	nomacro
	jal	open_it
	move	$4,$5
	.set	macro
	.set	reorder

$LM9:
	.stabn	68,0,9,$LM9
	.set	noreorder
	.set	nomacro
	beql	$18,$0,$L12
	addu	$2,$17,$16
	.set	macro
	.set	reorder

$LM10:
	.stabn	68,0,11,$LM10
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L12
	addu	$2,$17,$16
	.set	macro
	.set	reorder

$LM11:
	.stabn	68,0,14,$LM11
	.set	noreorder
	.set	nomacro
	blez	$18,$L11
	lw	$16,4($2)
	.set	macro
	.set	reorder

$LR0:
	.stabs	 "#1=",68,0,0,$LR0
	move	$19,$16
	move	$20,$2
	move	$16,$18
$L9:
$LM12:
	.stabn	68,0,15,$LM12
	move	$4,$20
	.set	noreorder
	.set	nomacro
	jal	put
	move	$5,$19
	.set	macro
	.set	reorder

$LM13:
	.stabn	68,0,14,$LM13
	addu	$16,$16,-1
$LM14:
	.stabn	68,0,14,$LM14
	.set	noreorder
	.set	nomacro
	bne	$16,$0,$L9
	addu	$17,$17,$2
	.set	macro
	.set	reorder

	move	$16,$19
	move	$2,$20
$LR1:
	.stabs	 "#2=",68,0,0,$LR1
$L11:
$LM15:
	.stabn	68,0,17,$LM15
	sw	$16,12($2)
$LM16:
	.stabn	68,0,16,$LM16
	sw	$17,8($2)
$L4:
$LM17:
	.stabn	68,0,20,$LM17
	addu	$2,$17,$16
$LM18:
	.stabn	68,0,21,$LM18
$LBE2:
$L12:
	ld	$18,16($sp)
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$31,40($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
	.stabs	"f:F1",36,0,6,f
	.stabs	"n:P1",64,0,5,18
	.stabs	"y:P1",64,0,5,5
	.stabs	"i:r1",64,0,7,16
	.stabs	"s:r1",64,0,7,16
	.stabs	"s:r1;l(#1,#2)",64,0,0,19
	.stabs	"t:r1",64,0,7,17
	.stabs	"p:r24=*1",64,0,8,2
	.stabs	"p:r24;l(#1,#2)",64,0,0,20
	.stabn	192,0,0,$LBB2
	.stabn	224,0,0,$LBE2
$Lscope0:
	.stabs	"",36,0,0,$Lscope0-f
