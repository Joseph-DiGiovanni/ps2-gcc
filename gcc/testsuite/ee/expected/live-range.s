	.file	1 "live-range.c"
	.section .mdebug.eabi64
	.previous
	.stabs	"DIR/",100,0,0,$Ltext0
	.stabs	"live-range.c",100,0,0,$Ltext0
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
	.section	.sbss
z.0:
	.align	2
	.space	4
	.previous
	.align	2
	.p2align 3,,7
	.globl	f
$LM1:
	.stabn	68,0,7,$LM1
	.stabs	"live-range.c",132,0,0,$Ltext0
	.ent	f
f:
	.frame	$sp,80,$31		# vars= 0, regs= 9/0, args= 0, extra= 0
	.mask	0x80ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$22,48($sp)
	sd	$19,24($sp)
	sd	$20,32($sp)
	move	$22,$4
	sd	$21,40($sp)
	move	$19,$7
	sd	$23,56($sp)
	move	$20,$5
	sd	$16,0($sp)
	move	$21,$6
	sd	$17,8($sp)
	move	$23,$8
	sd	$18,16($sp)
$LM2:
	.stabn	68,0,10,$LM2
$LBB2:
	li	$4,1			# 0x1
$LM3:
	.stabn	68,0,7,$LM3
	sd	$31,64($sp)
$LM4:
	.stabn	68,0,8,$LM4
	move	$17,$20
	move	$16,$21
$LM5:
	.stabn	68,0,10,$LM5
	.set	noreorder
	.set	nomacro
	jal	g
	move	$18,$0
	.set	macro
	.set	reorder

$LM6:
	.stabn	68,0,11,$LM6
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$20
	.set	macro
	.set	reorder

$LM7:
	.stabn	68,0,13,$LM7
	.set	noreorder
	.set	nomacro
	blez	$22,$L8
	sw	$19,z.0
	.set	macro
	.set	reorder

$LR0:
	.stabs	 "#1=",68,0,0,$LR0
	lui	$15,%hi(h) # high
	move	$12,$22
	addiu	$11,$15,%lo(h) # low
$L6:
$LM8:
	.stabn	68,0,15,$LM8
	lw	$15,0($11)
$LM9:
	.stabn	68,0,13,$LM9
	addu	$12,$12,-1
$LM10:
	.stabn	68,0,15,$LM10
	mult	$15,$17
$LM11:
	.stabn	68,0,13,$LM11
	addu	$11,$11,4
$LM12:
	.stabn	68,0,15,$LM12
	madd	$15,$16,$18
	addu	$18,$18,$15
$LM13:
	.stabn	68,0,16,$LM13
	mult	$14,$18,$19
	xor	$16,$16,$14
$LM14:
	.stabn	68,0,13,$LM14
	.set	noreorder
	.set	nomacro
	bne	$12,$0,$L6
	addu	$17,$17,$16
	.set	macro
	.set	reorder

$LR1:
	.stabs	 "#2=",68,0,0,$LR1
$L8:
$LM15:
	.stabn	68,0,19,$LM15
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$18
	.set	macro
	.set	reorder

$LM16:
	.stabn	68,0,20,$LM16
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$17
	.set	macro
	.set	reorder

$LM17:
	.stabn	68,0,21,$LM17
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

$LM18:
	.stabn	68,0,22,$LM18
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$19
	.set	macro
	.set	reorder

$LM19:
	.stabn	68,0,23,$LM19
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$20
	.set	macro
	.set	reorder

$LM20:
	.stabn	68,0,24,$LM20
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$21
	.set	macro
	.set	reorder

$LM21:
	.stabn	68,0,25,$LM21
	lw	$15,z.0
	addu	$13,$19,$20
	addu	$2,$18,$21
$LM22:
	.stabn	68,0,26,$LM22
$LBE2:
	ld	$19,24($sp)
$LM23:
	.stabn	68,0,25,$LM23
$LBB3:
	addu	$14,$17,$16
$LM24:
	.stabn	68,0,26,$LM24
$LBE3:
	ld	$18,16($sp)
$LM25:
	.stabn	68,0,25,$LM25
$LBB4:
	addu	$15,$22,$15
$LM26:
	.stabn	68,0,26,$LM26
$LBE4:
	ld	$16,0($sp)
$LM27:
	.stabn	68,0,25,$LM27
$LBB5:
	addu	$14,$14,$13
$LM28:
	.stabn	68,0,26,$LM28
$LBE5:
	ld	$17,8($sp)
$LM29:
	.stabn	68,0,25,$LM29
$LBB6:
	addu	$2,$2,$15
$LM30:
	.stabn	68,0,26,$LM30
$LBE6:
	ld	$20,32($sp)
$LM31:
	.stabn	68,0,25,$LM31
$LBB7:
	addu	$2,$2,$14
$LM32:
	.stabn	68,0,26,$LM32
$LBE7:
	ld	$21,40($sp)
$LM33:
	.stabn	68,0,25,$LM33
$LBB8:
	addu	$2,$2,$23
$LM34:
	.stabn	68,0,26,$LM34
$LBE8:
	ld	$22,48($sp)
	ld	$23,56($sp)
	ld	$31,64($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
	.stabs	"f:F1",36,0,7,f
	.stabs	"a:P1",64,0,6,22
	.stabs	"b:P1",64,0,6,20
	.stabs	"c:P1",64,0,6,21
	.stabs	"d:P1",64,0,6,19
	.stabs	"e:P1",64,0,6,23
	.stabs	"i:r1",64,0,8,12
	.stabs	"s:r1",64,0,8,18
	.stabs	"t:r1",64,0,8,17
	.stabs	"u:r1",64,0,8,16
	.stabs	"z:V1",40,0,9,z.0
	.stabn	192,0,0,$LBB2
	.stabn	224,0,0,$LBE2
	.stabs	"i:r1",64,0,8,12
	.stabs	"s:r1",64,0,8,18
	.stabs	"t:r1",64,0,8,17
	.stabs	"u:r1",64,0,8,16
	.stabs	"z:V1",40,0,9,z.0
	.stabn	192,0,0,$LBB3
	.stabn	224,0,0,$LBE3
	.stabs	"i:r1",64,0,8,12
	.stabs	"s:r1",64,0,8,18
	.stabs	"t:r1",64,0,8,17
	.stabs	"u:r1",64,0,8,16
	.stabs	"z:V1",40,0,9,z.0
	.stabn	192,0,0,$LBB4
	.stabn	224,0,0,$LBE4
	.stabs	"i:r1",64,0,8,12
	.stabs	"s:r1",64,0,8,18
	.stabs	"t:r1",64,0,8,17
	.stabs	"u:r1",64,0,8,16
	.stabs	"z:V1",40,0,9,z.0
	.stabn	192,0,0,$LBB5
	.stabn	224,0,0,$LBE5
	.stabs	"i:r1",64,0,8,12
	.stabs	"s:r1",64,0,8,18
	.stabs	"t:r1",64,0,8,17
	.stabs	"u:r1",64,0,8,16
	.stabs	"z:V1",40,0,9,z.0
	.stabn	192,0,0,$LBB6
	.stabn	224,0,0,$LBE6
	.stabs	"i:r1",64,0,8,12
	.stabs	"s:r1",64,0,8,18
	.stabs	"t:r1",64,0,8,17
	.stabs	"u:r1",64,0,8,16
	.stabs	"z:V1",40,0,9,z.0
	.stabn	192,0,0,$LBB7
	.stabn	224,0,0,$LBE7
	.stabs	"i:r1",64,0,8,12
	.stabs	"s:r1",64,0,8,18
	.stabs	"t:r1",64,0,8,17
	.stabs	"u:r1",64,0,8,16
	.stabs	"z:V1",40,0,9,z.0
	.stabn	192,0,0,$LBB8
	.stabn	224,0,0,$LBE8
$Lscope0:
	.stabs	"",36,0,0,$Lscope0-f

	.comm	h,40,8
	.stabs	"h:G24=ar25=r25;000000000000000000000000;000000000000037777777777;;0;9;1",32,0,5,0
