	.file	1 "range-stack.i"
	#@stabs
gcc2_compiled.:
__gnu_compiled_c:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "range-stack.i",100,0,0,$Ltext0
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
.stabs "point:T20=s12x:12,0,32;y:12,32,32;z:12,64,32;;",128,0,0,0
.stabs "shade:T21=s6pad:22=ar1;0;3;2,0,32;kind:11,32,8;flag:11,40,8;;",128,0,0,0
.stabs "part:T23=s16n:1,0,32;shade:24=*21,32,32;pos:25=*26=ar1;0;3;12,64,32;normal:27=*9,96,32;;",128,0,0,0
.stabs "weight:T28=s6a:9,0,16;b:9,16,16;c:11,32,8;;",128,0,0,0
.stabs "wset:T29=s8n:1,0,32;w:30=*28,32,32;;",128,0,0,0
.stabs "skin:T31=s12n:1,0,32;set:32=*29,32,32;map:33=*1,64,32;;",128,0,0,0
.stabs "list:T34=s8kind:1,0,8;count:1,8,8;flags:1,16,8;max:12,32,32;;",128,0,0,0
	.p2align 3
	.globl	load
.stabs "range-stack.c",132,0,0,$Ltext1
$Ltext1:
$LM1:
	.stabn 68,0,16,$LM1
.stabs "range-stack.c",132,0,0,$Ltext0
	.ent	load
load:
	.frame	$sp,224,$31		# vars= 64, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
$LBB2:
	subu	$sp,$sp,224
	sd	$19,112($sp)
	sd	$17,80($sp)
	move	$19,$7
	sd	$16,64($sp)
	move	$17,$8
	sd	$31,208($sp)
	move	$16,$5
	sd	$fp,192($sp)
	sd	$23,176($sp)
	sd	$22,160($sp)
	sd	$21,144($sp)
	sd	$20,128($sp)
	sd	$18,96($sp)
$LM2:
	.stabn 68,0,19,$LM2
	lb	$2,2($16)
$LM3:
	.stabn 68,0,19,$LM3
	#nop
	andi	$2,$2,0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L3
	sw	$6,0($sp)
	.set	macro
	.set	reorder

$LM4:
	.stabn 68,0,20,$LM4
	lw	$4,0($4)
	li	$5,49			# 0x31
	sq $11,16($sp)
	.set	noreorder
	.set	nomacro
	jal	known
	sq $12,32($sp)
	.set	macro
	.set	reorder

	lq $11,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L3
	lq $12,32($sp)
	.set	macro
	.set	reorder

	lb	$2,2($16)
	#nop
	andi	$2,$2,0x4
	bne	$2,$0,$L3
	lbu	$2,0($16)
	#nop
	addu	$2,$2,-7
	sltu	$2,$2,2
	bne	$2,$0,$L3
	l.s	$f1,4($16)
	li.s	$f0,2.50000000000000000000e0
	#nop
	c.eq.s	$f1,$f0
	#nop
	.set	noreorder
	.set	nomacro
	bc1f	$L3
	lui	$3,%hi(last) # high
	.set	macro
	.set	reorder

	lw	$2,%lo(last)($3)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L3
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

$LM5:
	.stabn 68,0,22,$LM5
	sw	$2,%lo(last)($3)
$L3:
$LM6:
	.stabn 68,0,24,$LM6
	.set	noreorder
	.set	nomacro
	blez	$19,$L54
	move	$13,$0
	.set	macro
	.set	reorder

$LM7:
	.stabn 68,0,26,$LM7
$LBB3:
$LM8:
	.stabn 68,0,32,$LM8
	lb	$2,1($16)
	.p2align 3
$L76:
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L71
	addu	$15,$13,1
	.set	macro
	.set	reorder

	lb	$2,2($16)
	#nop
	andi	$2,$2,0x1
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L69
	move	$4,$0
	.set	macro
	.set	reorder

	lw	$2,0($sp)
	li	$3,-1			# 0xffffffffffffffff
	bne	$2,$3,$L69
$LM9:
	.stabn 68,0,33,$LM9
	addu	$4,$20,-1
	.set	noreorder
	.set	nomacro
	bltzl	$4,$L69
	move	$4,$0
	.set	macro
	.set	reorder

$LM10:
	.stabn 68,0,35,$LM10
$LBB4:
	sll	$2,$4,4
	.p2align 3
$L72:
	addu	$2,$23,$2
$LM11:
	.stabn 68,0,37,$LM11
	lw	$3,0($2)
	#nop
	addu	$9,$3,-1
	.set	noreorder
	.set	nomacro
	bltz	$9,$L64
	addu	$2,$4,-1
	.set	macro
	.set	reorder

	.p2align 3
$L16:
	addu	$9,$9,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bgez	$9,$L16
	.set	noreorder
	.set	nomacro
	b	$L68
	move	$4,$2
	.set	macro
	.set	reorder

	.p2align 2
$L64:
$LM12:
	.stabn 68,0,39,$LM12
$LBE4:
$LM13:
	.stabn 68,0,33,$LM13
	move	$4,$2
$L68:
	.set	noreorder
	.set	nomacro
	bgez	$4,$L72
	sll	$2,$4,4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L69
	move	$4,$0
	.set	macro
	.set	reorder

$LM14:
	.stabn 68,0,40,$LM14
	.p2align 2
$L71:
	move	$4,$0
$L69:
	.set	noreorder
	.set	nomacro
	blez	$20,$L56
	sll	$2,$4,4
	.set	macro
	.set	reorder

	li	$22,1			# 0x1
	li	$21,7			# 0x7
$LM15:
	.stabn 68,0,42,$LM15
$LBB5:
$LM16:
	.stabn 68,0,44,$LM16
	.p2align 3
$L75:
	addu	$18,$4,1
$LM17:
	.stabn 68,0,42,$LM17
	addu	$10,$23,$2
$LM18:
	.stabn 68,0,44,$LM18
	move	$3,$0
	lw	$2,4($10)
	lw	$5,0($10)
	lbu	$6,4($2)
	move	$4,$5
	.p2align 3
$L27:
$LM19:
	.stabn 68,0,46,$LM19
$LBB6:
$LM20:
	.stabn 68,0,48,$LM20
	.set	noreorder
	.set	nomacro
	beql	$6,$22,$L73
	addu	$3,$3,1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$6,$21,$L73
	addu	$3,$3,1
	.set	macro
	.set	reorder

$LM21:
	.stabn 68,0,49,$LM21
	.set	noreorder
	.set	nomacro
	blez	$4,$L67
	move	$9,$0
	.set	macro
	.set	reorder

	addu	$3,$3,1
	.p2align 3
$L31:
	addu	$9,$9,1
	slt	$2,$9,$4
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$0,$L31
$LM22:
	.stabn 68,0,51,$LM22
$LBE6:
$LM23:
	.stabn 68,0,44,$LM23
	.set	noreorder
	.set	nomacro
	b	$L70
	slt	$2,$3,3
	.set	macro
	.set	reorder

	.p2align 2
$L67:
	addu	$3,$3,1
$L73:
	slt	$2,$3,3
$L70:
	bne	$2,$0,$L27
$LM24:
	.stabn 68,0,52,$LM24
	.set	noreorder
	.set	nomacro
	blez	$5,$L58
	move	$9,$0
	.set	macro
	.set	reorder

$LR0:
.stabs "#1=",68,0,0,$LR0
	sw	$12,48($sp)
	move	$4,$5
	move	$8,$17
	move	$12,$16
	li	$25,12			# 0xc
	sll	$14,$13,2
	li	$24,6			# 0x6
$LM25:
	.stabn 68,0,54,$LM25
$LBB7:
	addu	$2,$11,$9
$LM26:
	.stabn 68,0,56,$LM26
	.p2align 3
$L74:
	lb	$3,1($12)
$LM27:
	.stabn 68,0,56,$LM27
	#nop
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L37
	lbu	$7,0($2)
	.set	macro
	.set	reorder

$LM28:
	.stabn 68,0,58,$LM28
$LBB8:
$LM29:
	.stabn 68,0,60,$LM29
	lw	$2,48($sp)
$LM30:
	.stabn 68,0,62,$LM30
	sll	$5,$9,1
$LM31:
	.stabn 68,0,60,$LM31
	lw	$3,8($10)
	mtlo	$2
	#nop
	#nop
	madd	$6,$7,$25
	sll	$2,$9,4
	addu	$2,$2,$3
$LM32:
	.stabn 68,0,61,$LM32
	mult	$7,$7,$24
$LM33:
	.stabn 68,0,60,$LM33
	ldl	$3,7($6)
	ldr	$3,0($6)
	lw	$4,8($6)
	sdl	$3,7($2)
	sdr	$3,0($2)
	sw	$4,8($2)
$LM34:
	.stabn 68,0,61,$LM34
	lw	$4,8($8)
$LM35:
	.stabn 68,0,62,$LM35
	lw	$2,12($10)
$LM36:
	.stabn 68,0,61,$LM36
	addu	$4,$14,$4
	lw	$6,4($8)
	lw	$3,0($4)
$LM37:
	.stabn 68,0,62,$LM37
	addu	$5,$5,$2
	lw	$4,0($10)
$LM38:
	.stabn 68,0,61,$LM38
	sll	$3,$3,3
	addu	$3,$3,$6
	lw	$2,4($3)
	#nop
	addu	$2,$2,$7
$LM39:
	.stabn 68,0,62,$LM39
	lhu	$3,0($2)
	#nop
	sh	$3,0($5)
$LM40:
	.stabn 68,0,63,$LM40
$LBE8:
$LM41:
	.stabn 68,0,64,$LM41
$LBE7:
$LM42:
	.stabn 68,0,52,$LM42
$L37:
	addu	$9,$9,1
	slt	$2,$9,$4
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L74
	addu	$2,$11,$9
	.set	macro
	.set	reorder

	move	$16,$12
	move	$17,$8
	lw	$12,48($sp)
$LR1:
.stabs "#2=",68,0,0,$LR1
$L58:
$LM43:
	.stabn 68,0,65,$LM43
$LBE5:
$LM44:
	.stabn 68,0,40,$LM44
	move	$4,$18
	slt	$2,$4,$20
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L75
	sll	$2,$4,4
	.set	macro
	.set	reorder

$L56:
$LM45:
	.stabn 68,0,66,$LM45
	.set	noreorder
	.set	nomacro
	beq	$fp,$0,$L42
	lw	$2,4($sp)
	.set	macro
	.set	reorder

$LM46:
	.stabn 68,0,69,$LM46
	move	$3,$fp
$LM47:
	.stabn 68,0,68,$LM47
	addu	$4,$fp,$2
$LM48:
	.stabn 68,0,69,$LM48
	sltu	$2,$3,$4
	beq	$2,$0,$L42
$LR2:
.stabs "#3=",68,0,0,$LR2
	.p2align 3
$L45:
	addu	$3,$3,1
	sltu	$2,$3,$4
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$0,$L45
$LR3:
.stabs "#4=",68,0,0,$LR3
$L42:
$LM49:
	.stabn 68,0,72,$LM49
	.set	noreorder
	.set	nomacro
	blez	$19,$L59
	move	$2,$19
	.set	macro
	.set	reorder

$LR4:
.stabs "#5=",68,0,0,$LR4
	.p2align 3
$L50:
	addu	$2,$2,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$0,$L50
$LR5:
.stabs "#6=",68,0,0,$LR5
$L59:
$LM50:
	.stabn 68,0,74,$LM50
$LBE3:
$LM51:
	.stabn 68,0,24,$LM51
	move	$13,$15
	slt	$2,$13,$19
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L76
	lb	$2,1($16)
	.set	macro
	.set	reorder

$L54:
	ld	$31,208($sp)
	ld	$fp,192($sp)
	ld	$23,176($sp)
	ld	$22,160($sp)
	ld	$21,144($sp)
	ld	$20,128($sp)
	ld	$19,112($sp)
	ld	$18,96($sp)
	ld	$17,80($sp)
	ld	$16,64($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,224
	.set	macro
	.set	reorder

$LM52:
	.stabn 68,0,75,$LM52
$LBE2:
	.end	load
.stabs "load:F19",36,0,16,load
.stabs "owner:P35=*36=*19",64,0,15,4
.stabs "#7=l:P37=*34",64,0,15,16
.stabs "fog:p1",160,0,15,-224
.stabs "m:P1",64,0,15,19
.stabs "#8=skin:P38=*31",64,0,15,17
.stabs "k:r1",64,0,17,13
.stabn 192,0,0,$LBB2
.stabs "n:r1",64,0,26,20
.stabs "#9=i:r1",64,0,26,4
.stabs "#9:r1;l(#5,#6)",64,0,0,2
.stabs "#10=j:r1",64,0,26,9
.stabs "#10:r1;l(#1,#2)",64,0,0,9
.stabs "t:r1",64,0,26,3
.stabs "nv:1",128,0,26,-220
.stabs "parts:r39=*23",64,0,27,23
.stabs "#11=points:r40=*20",64,0,28,12
.stabs "#11:40;l(#1,#2)",128,0,0,-176
.stabs "pairs:r41=*2",64,0,29,30
.stabs "#12=p:r41",64,0,29,3
.stabs "#12:r41;l(#3,#4)",64,0,0,3
.stabs "#13=end:r41",64,0,29,4
.stabs "#13:r41;l(#3,#4)",64,0,0,4
.stabs "#14=index:r42=*11",64,0,30,11
.stabs "#14:r42;l(#1,#2)",64,0,0,11
.stabn 192,0,0,$LBB3
.stabs "q:r39",64,0,35,2
.stabn 192,0,0,$LBB4
.stabn 224,0,0,$LBE4
.stabs "#15=q:r39",64,0,42,10
.stabs "#15:r39;l(#1,#2)",64,0,0,10
.stabn 192,0,0,$LBB5
.stabs "kind:r1",64,0,46,6
.stabn 192,0,0,$LBB6
.stabn 224,0,0,$LBE6
.stabs "at:r1",64,0,54,7
.stabn 192,0,0,$LBB7
.stabs "w:r30",64,0,58,2
.stabn 192,0,0,$LBB8
.stabn 224,0,0,$LBE8
.stabn 224,0,0,$LBE7
.stabn 224,0,0,$LBE5
.stabn 224,0,0,$LBE3
.stabn 224,0,0,$LBE2
.stabs "#7:r37;l(#1,#2)",64,0,0,12
.stabs "#8:r38;l(#1,#2)",64,0,0,8
$Lscope0:
.stabs "",36,0,0,$Lscope0-load
