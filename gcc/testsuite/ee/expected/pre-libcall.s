	.file	1 "pre-libcall.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "pre-libcall.c"
	.ent	f1
f1:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$18,32($sp)
	sd	$17,16($sp)
	move	$18,$5
	sd	$16,0($sp)
	move	$17,$6
	sd	$31,48($sp)
	.set	noreorder
	.set	nomacro
	beq	$17,$0,$L3
	move	$16,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

$L3:
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$5,$18
	.set	macro
	.set	reorder

	move	$16,$2
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L5
	move	$2,$16
	.set	macro
	.set	reorder

	li.d	$5,1.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$4,$16
	.set	macro
	.set	reorder

$L5:
	ld	$31,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$20,64($sp)
	sd	$19,48($sp)
	move	$20,$0
	sd	$18,32($sp)
	move	$19,$5
	sd	$31,80($sp)
	move	$18,$4
	sd	$17,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L7
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

$L7:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	move	$16,$2
	move	$4,$18
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$5,$19
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L8
	move	$17,$2
	.set	macro
	.set	reorder

	move	$4,$18
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$5,$19
	.set	macro
	.set	reorder

	move	$20,$17
	move	$4,$18
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$5,$19
	.set	macro
	.set	reorder

$L8:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	move	$4,$20
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$5,$17
	.set	macro
	.set	reorder

	ld	$31,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,80,$31		# vars= 0, regs= 10/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$18,32($sp)
	sd	$16,0($sp)
	move	$18,$5
	sd	$31,64($sp)
	move	$16,$4
	sd	$19,48($sp)
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L10
	sd	$17,16($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

$L10:
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__umoddi3
	move	$5,$18
	.set	macro
	.set	reorder

	lui	$3,%hi(y) # high
	move	$19,$2
	addiu	$17,$3,%lo(y) # low
	sd	$19,%lo(y)($3)
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L13
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	move	$4,$16
$L13:
	.set	noreorder
	.set	nomacro
	jal	__udivdi3
	move	$5,$18
	.set	macro
	.set	reorder

	move	$16,$2
	li	$4,3			# 0x3
	.set	noreorder
	.set	nomacro
	jal	g
	sd	$16,16($17)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L14
	sd	$19,8($17)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	sd	$19,8($17)
$L14:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	sd	$16,32($17)
	ld	$31,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$18,32($sp)
	sd	$17,16($sp)
	move	$18,$5
	sd	$16,0($sp)
	move	$17,$4
	move	$16,$6
	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L16
	sd	$31,48($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

$L16:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,5			# 0x5
	.set	macro
	.set	reorder

	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$5,$18
	.set	macro
	.set	reorder

	move	$17,$2
	lui	$2,%hi(x) # high
	addiu	$18,$2,%lo(x) # low
	.p2align 3
$L20:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	sll	$2,$2,3
	move	$4,$16
	addu	$2,$2,$18
	.set	noreorder
	.set	nomacro
	jal	g
	sd	$17,0($2)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L20
	ld	$31,48($sp)
	.set	macro
	.set	reorder

	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$19,48($sp)
	sd	$18,32($sp)
	move	$19,$5
	sd	$31,80($sp)
	move	$18,$4
	sd	$20,64($sp)
	sd	$17,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L22
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

$L22:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L23
	lui	$17,%hi(x) # high
	.set	macro
	.set	reorder

	move	$4,$18
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$5,$19
	.set	macro
	.set	reorder

	lui	$16,%hi(x) # high
	move	$17,$2
	move	$4,$18
	sd	$17,%lo(x)($16)
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$5,$19
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L24
	move	$20,$16
	.set	macro
	.set	reorder

	.p2align 2
$L23:
	move	$4,$18
	move	$5,$19
	.set	noreorder
	.set	nomacro
	jal	dpsub
	addiu	$16,$17,%lo(x) # low
	.set	macro
	.set	reorder

	move	$20,$17
	sd	$2,8($16)
	move	$4,$18
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$5,$19
	.set	macro
	.set	reorder

	move	$17,$2
$L24:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L25
	addiu	$2,$20,%lo(x) # low
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L27
	sd	$17,16($2)
	.set	macro
	.set	reorder

	.p2align 2
$L25:
	sd	$19,16($2)
	addiu	$2,$20,%lo(x) # low
$L27:
	ld	$31,80($sp)
	sd	$17,24($2)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f5
	.p2align 3
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$17,16($sp)
	sd	$31,80($sp)
	move	$17,$5
	sd	$20,64($sp)
	sd	$19,48($sp)
	sd	$18,32($sp)
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L29
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

$L29:
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	litodp
	lui	$19,%hi(x) # high
	.set	macro
	.set	reorder

	addiu	$20,$19,%lo(x) # low
	move	$16,$2
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	litodp
	move	$18,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgezl	$17,$L33
	sd	$16,%lo(x)($19)
	.set	macro
	.set	reorder

	li.d	$5,4.29496729600000000000e9
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$4,$18
	.set	macro
	.set	reorder

	move	$16,$2
	sd	$16,%lo(x)($19)
$L33:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	beq	$2,$0,$L31
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,5			# 0x5
	.set	macro
	.set	reorder

$L31:
	.set	noreorder
	.set	nomacro
	bgez	$17,$L32
	move	$2,$18
	.set	macro
	.set	reorder

	li.d	$5,4.29496729600000000000e9
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$4,$2
	.set	macro
	.set	reorder

$L32:
	sd	$2,24($20)
	ld	$31,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f6
	.p2align 3
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,0($sp)
	sd	$31,32($sp)
	move	$16,$4
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L35
	sd	$17,16($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

$L35:
	dli	$5,0x11170		# 70000
	.set	noreorder
	.set	nomacro
	jal	__divdi3
	move	$4,$16
	.set	macro
	.set	reorder

	lui	$3,%hi(y) # high
	move	$16,$2
	addiu	$17,$3,%lo(y) # low
	sd	$16,%lo(y)($3)
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L37
	sd	$16,16($17)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	sd	$16,16($17)
$L37:
	ld	$31,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f7
	.p2align 3
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,0($sp)
	sd	$31,32($sp)
	move	$16,$4
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L39
	sd	$17,16($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

$L39:
	li.d	$5,3.00000000000000000000e0
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpdiv
	lui	$17,%hi(x) # high
	.set	macro
	.set	reorder

	move	$16,$2
	.p2align 3
$L43:
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	sd	$16,%lo(x)($17)
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,9			# 0x9
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L43
	ld	$31,32($sp)
	.set	macro
	.set	reorder

	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f8
	.p2align 3
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$18,32($sp)
	sd	$16,0($sp)
	move	$18,$5
	sd	$31,48($sp)
	move	$16,$4
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L45
	sd	$17,16($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

$L45:
	move	$17,$0
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$5,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	blez	$2,$L46
	move	$5,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$4,$16
	.set	macro
	.set	reorder

	lui	$3,%hi(gd) # high
	sd	$2,%lo(gd)($3)
$L46:
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L48
	move	$2,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	move	$2,$16
$L48:
	ld	$31,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f9
	.p2align 3
	.globl	g1
	.ent	g1
g1:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$5
	sd	$31,48($sp)
	move	$16,$4
	.set	noreorder
	.set	nomacro
	beq	$17,$0,$L50
	sd	$18,32($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

$L50:
	li.d	$18,2.50000000000000000000e0
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$5,$18
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$17,$0,$L51
	move	$16,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

$L51:
	move	$4,$18
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$5,$16
	.set	macro
	.set	reorder

	ld	$31,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	g1
