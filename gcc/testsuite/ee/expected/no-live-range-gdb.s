	.file	1 "no-live-range-gdb.c"
	.section .mdebug.eabi64
	.previous
	.stabs	"DIR/",100,0,0,$Ltext0
	.stabs	"no-live-range-gdb.c",100,0,0,$Ltext0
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
	.globl	v1
$LM1:
	.stabn	68,0,5,$LM1
	.stabs	"no-live-range-gdb.c",132,0,0,$Ltext0
	.ent	v1
v1:
	.frame	$sp,96,$31		# vars= 16, regs= 10/0, args= 0, extra= 0
	.mask	0xc0ff0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$20,48($sp)
	sd	$31,88($sp)
	sw	$5,0($sp)
	move	$20,$4
	sd	$16,16($sp)
$LM2:
	.stabn	68,0,6,$LM2
$LBB2:
$LM3:
	.stabn	68,0,5,$LM3
	sd	$17,24($sp)
	sd	$18,32($sp)
	sd	$19,40($sp)
	sd	$21,56($sp)
	sd	$22,64($sp)
	sd	$23,72($sp)
	sd	$fp,80($sp)
$LM4:
	.stabn	68,0,6,$LM4
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	li	$4,2			# 0x2
	.set	noreorder
	.set	nomacro
	jal	g
	move	$18,$2
	.set	macro
	.set	reorder

	li	$4,3			# 0x3
	.set	noreorder
	.set	nomacro
	jal	g
	move	$17,$2
	.set	macro
	.set	reorder

	li	$4,4			# 0x4
	.set	noreorder
	.set	nomacro
	jal	g
	move	$16,$2
	.set	macro
	.set	reorder

	li	$4,5			# 0x5
	.set	noreorder
	.set	nomacro
	jal	g
	move	$19,$2
	.set	macro
	.set	reorder

	sw	$2,4($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,6			# 0x6
	.set	macro
	.set	reorder

	sw	$2,8($sp)
$LM5:
	.stabn	68,0,7,$LM5
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,7			# 0x7
	.set	macro
	.set	reorder

	sw	$2,12($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,8			# 0x8
	.set	macro
	.set	reorder

	li	$4,9			# 0x9
	.set	noreorder
	.set	nomacro
	jal	g
	move	$21,$2
	.set	macro
	.set	reorder

	li	$4,10			# 0xa
	.set	noreorder
	.set	nomacro
	jal	g
	move	$fp,$2
	.set	macro
	.set	reorder

	move	$23,$2
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,11			# 0xb
	.set	macro
	.set	reorder

$LM6:
	.stabn	68,0,8,$LM6
	.set	noreorder
	.set	nomacro
	blez	$20,$L8
	move	$22,$2
	.set	macro
	.set	reorder

	lw	$5,0($sp)
	move	$4,$20
$L6:
$LM7:
	.stabn	68,0,10,$LM7
	lw	$15,0($5)
$LM8:
	.stabn	68,0,8,$LM8
	addu	$4,$4,-1
$LM9:
	.stabn	68,0,10,$LM9
	mult	$15,$17
$LM10:
	.stabn	68,0,8,$LM10
	addu	$5,$5,4
$LM11:
	.stabn	68,0,10,$LM11
	madd	$15,$16,$18
$LM12:
	.stabn	68,0,11,$LM12
	addu	$17,$17,$16
$LM13:
	.stabn	68,0,10,$LM13
	addu	$18,$18,$15
$LM14:
	.stabn	68,0,8,$LM14
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L6
	addu	$16,$16,$19
	.set	macro
	.set	reorder

$L8:
$LM15:
	.stabn	68,0,14,$LM15
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$18
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$19
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	lw	$4,4($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	lw	$4,8($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	lw	$4,12($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$21
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$fp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$23
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$22
	.set	macro
	.set	reorder

$LM16:
	.stabn	68,0,15,$LM16
	lw	$11,8($sp)
	addu	$2,$18,$21
	lw	$12,4($sp)
	addu	$15,$17,$16
	addu	$13,$19,$11
$LM17:
	.stabn	68,0,16,$LM17
$LBE2:
	ld	$16,16($sp)
$LM18:
	.stabn	68,0,15,$LM18
$LBB3:
	lw	$11,12($sp)
	addu	$2,$2,$13
$LM19:
	.stabn	68,0,16,$LM19
$LBE3:
	ld	$17,24($sp)
$LM20:
	.stabn	68,0,15,$LM20
$LBB4:
	addu	$14,$12,$11
$LM21:
	.stabn	68,0,16,$LM21
$LBE4:
	ld	$18,32($sp)
$LM22:
	.stabn	68,0,15,$LM22
$LBB5:
	addu	$15,$15,$14
$LM23:
	.stabn	68,0,16,$LM23
$LBE5:
	ld	$19,40($sp)
$LM24:
	.stabn	68,0,15,$LM24
$LBB6:
	addu	$2,$2,$15
$LM25:
	.stabn	68,0,16,$LM25
$LBE6:
	ld	$20,48($sp)
$LM26:
	.stabn	68,0,15,$LM26
$LBB7:
	addu	$2,$2,$fp
$LM27:
	.stabn	68,0,16,$LM27
$LBE7:
	ld	$21,56($sp)
$LM28:
	.stabn	68,0,15,$LM28
$LBB8:
	addu	$2,$2,$23
$LM29:
	.stabn	68,0,16,$LM29
$LBE8:
	ld	$fp,80($sp)
$LM30:
	.stabn	68,0,15,$LM30
$LBB9:
	addu	$2,$2,$22
$LM31:
	.stabn	68,0,16,$LM31
$LBE9:
	ld	$23,72($sp)
	ld	$22,64($sp)
	ld	$31,88($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v1
	.size	v1, .-v1
	.stabs	"v1:F1",36,0,5,v1
	.stabs	"a:P1",64,0,4,20
	.stabs	"h:p24=*1",160,0,4,-96
	.stabs	"i:r1",64,0,6,4
	.stabs	"s:r1",64,0,6,18
	.stabs	"t:r1",64,0,6,17
	.stabs	"u:r1",64,0,6,16
	.stabs	"w:r1",64,0,6,19
	.stabs	"x:1",128,0,6,-92
	.stabs	"y:1",128,0,6,-88
	.stabs	"z:1",128,0,7,-84
	.stabs	"k:r1",64,0,7,21
	.stabs	"l:r1",64,0,7,30
	.stabs	"m:r1",64,0,7,23
	.stabs	"n:r1",64,0,7,22
	.stabn	192,0,0,$LBB2
	.stabn	224,0,0,$LBE2
	.stabs	"i:r1",64,0,6,4
	.stabs	"s:r1",64,0,6,18
	.stabs	"t:r1",64,0,6,17
	.stabs	"u:r1",64,0,6,16
	.stabs	"w:r1",64,0,6,19
	.stabs	"x:1",128,0,6,-92
	.stabs	"y:1",128,0,6,-88
	.stabs	"z:1",128,0,7,-84
	.stabs	"k:r1",64,0,7,21
	.stabs	"l:r1",64,0,7,30
	.stabs	"m:r1",64,0,7,23
	.stabs	"n:r1",64,0,7,22
	.stabn	192,0,0,$LBB3
	.stabn	224,0,0,$LBE3
	.stabs	"i:r1",64,0,6,4
	.stabs	"s:r1",64,0,6,18
	.stabs	"t:r1",64,0,6,17
	.stabs	"u:r1",64,0,6,16
	.stabs	"w:r1",64,0,6,19
	.stabs	"x:1",128,0,6,-92
	.stabs	"y:1",128,0,6,-88
	.stabs	"z:1",128,0,7,-84
	.stabs	"k:r1",64,0,7,21
	.stabs	"l:r1",64,0,7,30
	.stabs	"m:r1",64,0,7,23
	.stabs	"n:r1",64,0,7,22
	.stabn	192,0,0,$LBB4
	.stabn	224,0,0,$LBE4
	.stabs	"i:r1",64,0,6,4
	.stabs	"s:r1",64,0,6,18
	.stabs	"t:r1",64,0,6,17
	.stabs	"u:r1",64,0,6,16
	.stabs	"w:r1",64,0,6,19
	.stabs	"x:1",128,0,6,-92
	.stabs	"y:1",128,0,6,-88
	.stabs	"z:1",128,0,7,-84
	.stabs	"k:r1",64,0,7,21
	.stabs	"l:r1",64,0,7,30
	.stabs	"m:r1",64,0,7,23
	.stabs	"n:r1",64,0,7,22
	.stabn	192,0,0,$LBB5
	.stabn	224,0,0,$LBE5
	.stabs	"i:r1",64,0,6,4
	.stabs	"s:r1",64,0,6,18
	.stabs	"t:r1",64,0,6,17
	.stabs	"u:r1",64,0,6,16
	.stabs	"w:r1",64,0,6,19
	.stabs	"x:1",128,0,6,-92
	.stabs	"y:1",128,0,6,-88
	.stabs	"z:1",128,0,7,-84
	.stabs	"k:r1",64,0,7,21
	.stabs	"l:r1",64,0,7,30
	.stabs	"m:r1",64,0,7,23
	.stabs	"n:r1",64,0,7,22
	.stabn	192,0,0,$LBB6
	.stabn	224,0,0,$LBE6
	.stabs	"i:r1",64,0,6,4
	.stabs	"s:r1",64,0,6,18
	.stabs	"t:r1",64,0,6,17
	.stabs	"u:r1",64,0,6,16
	.stabs	"w:r1",64,0,6,19
	.stabs	"x:1",128,0,6,-92
	.stabs	"y:1",128,0,6,-88
	.stabs	"z:1",128,0,7,-84
	.stabs	"k:r1",64,0,7,21
	.stabs	"l:r1",64,0,7,30
	.stabs	"m:r1",64,0,7,23
	.stabs	"n:r1",64,0,7,22
	.stabn	192,0,0,$LBB7
	.stabn	224,0,0,$LBE7
	.stabs	"i:r1",64,0,6,4
	.stabs	"s:r1",64,0,6,18
	.stabs	"t:r1",64,0,6,17
	.stabs	"u:r1",64,0,6,16
	.stabs	"w:r1",64,0,6,19
	.stabs	"x:1",128,0,6,-92
	.stabs	"y:1",128,0,6,-88
	.stabs	"z:1",128,0,7,-84
	.stabs	"k:r1",64,0,7,21
	.stabs	"l:r1",64,0,7,30
	.stabs	"m:r1",64,0,7,23
	.stabs	"n:r1",64,0,7,22
	.stabn	192,0,0,$LBB8
	.stabn	224,0,0,$LBE8
	.stabs	"i:r1",64,0,6,4
	.stabs	"s:r1",64,0,6,18
	.stabs	"t:r1",64,0,6,17
	.stabs	"u:r1",64,0,6,16
	.stabs	"w:r1",64,0,6,19
	.stabs	"x:1",128,0,6,-92
	.stabs	"y:1",128,0,6,-88
	.stabs	"z:1",128,0,7,-84
	.stabs	"k:r1",64,0,7,21
	.stabs	"l:r1",64,0,7,30
	.stabs	"m:r1",64,0,7,23
	.stabs	"n:r1",64,0,7,22
	.stabn	192,0,0,$LBB9
	.stabn	224,0,0,$LBE9
$Lscope0:
	.stabs	"",36,0,0,$Lscope0-v1
