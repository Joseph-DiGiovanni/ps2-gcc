	.file	1 "new-array-cleanup-size.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	f1__FPv
$LFB1:
	.file	2 "new-array-cleanup-size.cc"
	.ent	f1__FPv
f1__FPv:
	.frame	$sp,112,$31		# vars= 0, regs= 14/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,112
$LCFI0:
	sd	$19,48($sp)
$LCFI1:
	move	$19,$4
	sd	$21,80($sp)
$LCFI2:
	sll	$4,$19,2
	sd	$20,64($sp)
$LCFI3:
	sd	$18,32($sp)
$LCFI4:
	sd	$17,16($sp)
$LCFI5:
	sd	$16,0($sp)
$LCFI6:
	sd	$31,96($sp)
$LCFI7:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$4,16
	.set	macro
	.set	reorder

	move	$20,$2
$LEHB3:
	addu	$18,$20,16
	sw	$19,0($20)
	move	$17,$18
$LEHB5:
	.set	noreorder
	.set	nomacro
	beq	$19,$0,$L18
	addu	$16,$19,-1
	.set	macro
	.set	reorder

	li	$21,-1			# 0xffffffffffffffff
	.p2align 3
$L11:
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$21,$L11
	addu	$17,$17,4
	.set	macro
	.set	reorder

$LEHE5:
	.set	noreorder
	.set	nomacro
	b	$L31
	move	$2,$18
	.set	macro
	.set	reorder

	.p2align 2
$L6:
	jal	__throw
	.p2align 2
$L18:
	.set	noreorder
	.set	nomacro
	b	$L31
	move	$2,$18
	.set	macro
	.set	reorder

$LEHE3:
	.p2align 2
$L4:
	jal	__throw
$LEHB27:
	.p2align 2
$L5:
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L6
	addu	$2,$16,1
	.set	macro
	.set	reorder

	subu	$2,$19,$2
	sll	$2,$2,2
	addu	$16,$18,$2
	.set	noreorder
	.set	nomacro
	beq	$18,$16,$L6
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	.p2align 3
$L33:
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	_$_1C
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$18,$16,$L33
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	b	$L6
	.p2align 2
$L3:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_delete
	move	$4,$20
	.set	macro
	.set	reorder

$L20:
	b	$L4
$LEHE27:
	.p2align 2
$L27:
	jal	terminate__Fv
	.p2align 2
$L31:
	ld	$31,96($sp)
	ld	$21,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f1__FPv
$LFE1:
	.p2align 3
	.globl	f2__FP1T
$LFB2:
	.ent	f2__FP1T
f2__FP1T:
	.frame	$sp,112,$31		# vars= 0, regs= 14/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,112
$LCFI8:
	sd	$21,80($sp)
$LCFI9:
	sd	$20,64($sp)
$LCFI10:
	sd	$19,48($sp)
$LCFI11:
	sd	$18,32($sp)
$LCFI12:
	sd	$17,16($sp)
$LCFI13:
	sd	$16,0($sp)
$LCFI14:
	sd	$31,96($sp)
$LCFI15:
	jal	count__1T
	move	$19,$2
	sll	$4,$19,2
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$4,16
	.set	macro
	.set	reorder

	move	$20,$2
$LEHB35:
	addu	$18,$20,16
	sw	$19,0($20)
	move	$17,$18
$LEHB37:
	.set	noreorder
	.set	nomacro
	beq	$19,$0,$L50
	addu	$16,$19,-1
	.set	macro
	.set	reorder

	li	$21,-1			# 0xffffffffffffffff
	.p2align 3
$L43:
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$21,$L43
	addu	$17,$17,4
	.set	macro
	.set	reorder

$LEHE37:
	.set	noreorder
	.set	nomacro
	b	$L63
	move	$2,$18
	.set	macro
	.set	reorder

	.p2align 2
$L38:
	jal	__throw
	.p2align 2
$L50:
	.set	noreorder
	.set	nomacro
	b	$L63
	move	$2,$18
	.set	macro
	.set	reorder

$LEHE35:
	.p2align 2
$L36:
	jal	__throw
$LEHB59:
	.p2align 2
$L37:
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L38
	addu	$2,$16,1
	.set	macro
	.set	reorder

	subu	$2,$19,$2
	sll	$2,$2,2
	addu	$16,$18,$2
	.set	noreorder
	.set	nomacro
	beq	$18,$16,$L38
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	.p2align 3
$L65:
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	_$_1C
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$18,$16,$L65
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	b	$L38
	.p2align 2
$L35:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_delete
	move	$4,$20
	.set	macro
	.set	reorder

$L52:
	b	$L36
$LEHE59:
	.p2align 2
$L59:
	jal	terminate__Fv
	.p2align 2
$L63:
	ld	$31,96($sp)
	ld	$21,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f2__FP1T
$LFE2:
	.p2align 3
	.globl	f3__Ff
$LFB3:
	.ent	f3__Ff
f3__Ff:
	.frame	$sp,112,$31		# vars= 0, regs= 14/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,112
$LCFI16:
	sd	$19,48($sp)
$LCFI17:
	cvt.w.s $f0,$f12
	mfc1	$19,$f0
	sd	$21,80($sp)
$LCFI18:
	sd	$20,64($sp)
$LCFI19:
	sd	$18,32($sp)
$LCFI20:
	sll	$4,$19,2
	sd	$17,16($sp)
$LCFI21:
	sd	$16,0($sp)
$LCFI22:
	sd	$31,96($sp)
$LCFI23:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$4,16
	.set	macro
	.set	reorder

	move	$20,$2
$LEHB67:
	addu	$18,$20,16
	sw	$19,0($20)
	move	$17,$18
$LEHB69:
	.set	noreorder
	.set	nomacro
	beq	$19,$0,$L82
	addu	$16,$19,-1
	.set	macro
	.set	reorder

	li	$21,-1			# 0xffffffffffffffff
	.p2align 3
$L75:
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$21,$L75
	addu	$17,$17,4
	.set	macro
	.set	reorder

$LEHE69:
	.set	noreorder
	.set	nomacro
	b	$L95
	move	$2,$18
	.set	macro
	.set	reorder

	.p2align 2
$L70:
	jal	__throw
	.p2align 2
$L82:
	.set	noreorder
	.set	nomacro
	b	$L95
	move	$2,$18
	.set	macro
	.set	reorder

$LEHE67:
	.p2align 2
$L68:
	jal	__throw
$LEHB91:
	.p2align 2
$L69:
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L70
	addu	$2,$16,1
	.set	macro
	.set	reorder

	subu	$2,$19,$2
	sll	$2,$2,2
	addu	$16,$18,$2
	.set	noreorder
	.set	nomacro
	beq	$18,$16,$L70
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	.p2align 3
$L97:
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	_$_1C
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$18,$16,$L97
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	b	$L70
	.p2align 2
$L67:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_delete
	move	$4,$20
	.set	macro
	.set	reorder

$L84:
	b	$L68
$LEHE91:
	.p2align 2
$L91:
	jal	terminate__Fv
	.p2align 2
$L95:
	ld	$31,96($sp)
	ld	$21,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f3__Ff
$LFE3:
	.p2align 3
	.globl	f4__FRi
$LFB4:
	.ent	f4__FRi
f4__FRi:
	.frame	$sp,112,$31		# vars= 0, regs= 14/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,112
$LCFI24:
	sd	$21,80($sp)
$LCFI25:
	sd	$20,64($sp)
$LCFI26:
	sd	$18,32($sp)
$LCFI27:
	sd	$17,16($sp)
$LCFI28:
	sd	$16,0($sp)
$LCFI29:
	sd	$31,96($sp)
$LCFI30:
	sd	$19,48($sp)
$LCFI31:
	lw	$19,0($4)
	#nop
	addu	$2,$19,1
	sll	$3,$19,2
	sw	$2,0($4)
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$3,16
	.set	macro
	.set	reorder

	move	$20,$2
$LEHB99:
	addu	$18,$20,16
	sw	$19,0($20)
	move	$17,$18
$LEHB101:
	.set	noreorder
	.set	nomacro
	beq	$19,$0,$L114
	addu	$16,$19,-1
	.set	macro
	.set	reorder

	li	$21,-1			# 0xffffffffffffffff
	.p2align 3
$L107:
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$21,$L107
	addu	$17,$17,4
	.set	macro
	.set	reorder

$LEHE101:
	.set	noreorder
	.set	nomacro
	b	$L127
	move	$2,$18
	.set	macro
	.set	reorder

	.p2align 2
$L102:
	jal	__throw
	.p2align 2
$L114:
	.set	noreorder
	.set	nomacro
	b	$L127
	move	$2,$18
	.set	macro
	.set	reorder

$LEHE99:
	.p2align 2
$L100:
	jal	__throw
$LEHB123:
	.p2align 2
$L101:
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L102
	addu	$2,$16,1
	.set	macro
	.set	reorder

	subu	$2,$19,$2
	sll	$2,$2,2
	addu	$16,$18,$2
	.set	noreorder
	.set	nomacro
	beq	$18,$16,$L102
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	.p2align 3
$L129:
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	_$_1C
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$18,$16,$L129
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	b	$L102
	.p2align 2
$L99:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_delete
	move	$4,$20
	.set	macro
	.set	reorder

$L116:
	b	$L100
$LEHE123:
	.p2align 2
$L123:
	jal	terminate__Fv
	.p2align 2
$L127:
	ld	$31,96($sp)
	ld	$21,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f4__FRi
$LFE4:
	.p2align 3
	.globl	f5__Fi
$LFB5:
	.ent	f5__Fi
f5__Fi:
	.frame	$sp,112,$31		# vars= 0, regs= 14/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,112
$LCFI32:
	li	$2,2			# 0x2
	sd	$18,32($sp)
$LCFI33:
	li	$3,3			# 0x3
	move	$18,$4
	sd	$21,80($sp)
$LCFI34:
	slt	$2,$2,$18
	sd	$20,64($sp)
$LCFI35:
	movz	$18,$3,$2
	sd	$19,48($sp)
$LCFI36:
	sll	$4,$18,2
	sd	$17,16($sp)
$LCFI37:
	sd	$16,0($sp)
$LCFI38:
	sd	$31,96($sp)
$LCFI39:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$4,16
	.set	macro
	.set	reorder

	move	$20,$2
$LEHB132:
	addu	$19,$20,16
	sw	$18,0($20)
	move	$17,$19
$LEHB134:
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L147
	addu	$16,$18,-1
	.set	macro
	.set	reorder

	li	$21,-1			# 0xffffffffffffffff
	.p2align 3
$L140:
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$21,$L140
	addu	$17,$17,4
	.set	macro
	.set	reorder

$LEHE134:
	.set	noreorder
	.set	nomacro
	b	$L160
	move	$2,$19
	.set	macro
	.set	reorder

	.p2align 2
$L135:
	jal	__throw
	.p2align 2
$L147:
	.set	noreorder
	.set	nomacro
	b	$L160
	move	$2,$19
	.set	macro
	.set	reorder

$LEHE132:
	.p2align 2
$L133:
	jal	__throw
$LEHB156:
	.p2align 2
$L134:
	.set	noreorder
	.set	nomacro
	beq	$19,$0,$L135
	addu	$2,$16,1
	.set	macro
	.set	reorder

	subu	$2,$18,$2
	sll	$2,$2,2
	addu	$16,$19,$2
	.set	noreorder
	.set	nomacro
	beq	$19,$16,$L135
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	.p2align 3
$L162:
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	_$_1C
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$19,$16,$L162
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	b	$L135
	.p2align 2
$L132:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_delete
	move	$4,$20
	.set	macro
	.set	reorder

$L149:
	b	$L133
$LEHE156:
	.p2align 2
$L156:
	jal	terminate__Fv
	.p2align 2
$L160:
	ld	$31,96($sp)
	ld	$21,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f5__Fi
$LFE5:
	.p2align 3
	.globl	f6__Fi
$LFB6:
	.ent	f6__Fi
f6__Fi:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
$LCFI40:
	sd	$16,0($sp)
$LCFI41:
	sd	$20,64($sp)
$LCFI42:
	sd	$19,48($sp)
$LCFI43:
	sd	$18,32($sp)
$LCFI44:
	sd	$17,16($sp)
$LCFI45:
	sd	$31,80($sp)
$LCFI46:
	.set	noreorder
	.set	nomacro
	jal	get__1T
	move	$16,$4
	.set	macro
	.set	reorder

	lw	$3,0($2)
	move	$5,$16
	addu	$19,$3,1
	move	$16,$3
	sll	$4,$19,2
	.set	noreorder
	.set	nomacro
	jal	__vn__FUii
	addu	$4,$4,16
	.set	macro
	.set	reorder

	addu	$18,$2,16
	sw	$19,0($2)
$LEHB164:
	li	$2,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	beq	$16,$2,$L177
	move	$17,$18
	.set	macro
	.set	reorder

	li	$20,-1			# 0xffffffffffffffff
	.p2align 3
$L170:
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$20,$L170
	addu	$17,$17,4
	.set	macro
	.set	reorder

$LEHE164:
	.set	noreorder
	.set	nomacro
	b	$L183
	move	$2,$18
	.set	macro
	.set	reorder

	.p2align 2
$L165:
	jal	__throw
	.p2align 2
$L177:
	.set	noreorder
	.set	nomacro
	b	$L183
	move	$2,$18
	.set	macro
	.set	reorder

$LEHB179:
	.p2align 2
$L164:
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L165
	addu	$2,$16,1
	.set	macro
	.set	reorder

	subu	$2,$19,$2
	sll	$2,$2,2
	addu	$16,$18,$2
	.set	noreorder
	.set	nomacro
	beq	$18,$16,$L165
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	.p2align 3
$L185:
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	_$_1C
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$18,$16,$L185
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	b	$L165
$LEHE179:
	.p2align 2
$L179:
	jal	terminate__Fv
	.p2align 2
$L183:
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

	.end	f6__Fi
$LFE6:
	.p2align 3
	.globl	f7__Fcs
$LFB7:
	.ent	f7__Fcs
f7__Fcs:
	.frame	$sp,112,$31		# vars= 0, regs= 14/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,112
$LCFI47:
	sll	$4,$4,24
	sll	$5,$5,16
	sra	$4,$4,24
	sra	$5,$5,16
	sd	$19,48($sp)
$LCFI48:
	mult	$19,$4,$5
	sd	$21,80($sp)
$LCFI49:
	sd	$20,64($sp)
$LCFI50:
	sd	$18,32($sp)
$LCFI51:
	sd	$17,16($sp)
$LCFI52:
	sll	$4,$19,2
	sd	$16,0($sp)
$LCFI53:
	sd	$31,96($sp)
$LCFI54:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$4,16
	.set	macro
	.set	reorder

	move	$20,$2
$LEHB187:
	addu	$18,$20,16
	sw	$19,0($20)
	move	$17,$18
$LEHB189:
	.set	noreorder
	.set	nomacro
	beq	$19,$0,$L202
	addu	$16,$19,-1
	.set	macro
	.set	reorder

	li	$21,-1			# 0xffffffffffffffff
	.p2align 3
$L195:
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$21,$L195
	addu	$17,$17,4
	.set	macro
	.set	reorder

$LEHE189:
	.set	noreorder
	.set	nomacro
	b	$L215
	move	$2,$18
	.set	macro
	.set	reorder

	.p2align 2
$L190:
	jal	__throw
	.p2align 2
$L202:
	.set	noreorder
	.set	nomacro
	b	$L215
	move	$2,$18
	.set	macro
	.set	reorder

$LEHE187:
	.p2align 2
$L188:
	jal	__throw
$LEHB211:
	.p2align 2
$L189:
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L190
	addu	$2,$16,1
	.set	macro
	.set	reorder

	subu	$2,$19,$2
	sll	$2,$2,2
	addu	$16,$18,$2
	.set	noreorder
	.set	nomacro
	beq	$18,$16,$L190
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	.p2align 3
$L217:
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	_$_1C
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$18,$16,$L217
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	b	$L190
	.p2align 2
$L187:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_delete
	move	$4,$20
	.set	macro
	.set	reorder

$L204:
	b	$L188
$LEHE211:
	.p2align 2
$L211:
	jal	terminate__Fv
	.p2align 2
$L215:
	ld	$31,96($sp)
	ld	$21,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f7__Fcs
$LFE7:
	.p2align 3
	.globl	f8__Fi
$LFB8:
	.ent	f8__Fi
f8__Fi:
	.frame	$sp,112,$31		# vars= 0, regs= 14/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,112
$LCFI55:
	sd	$19,48($sp)
$LCFI56:
	move	$19,$4
	sd	$21,80($sp)
$LCFI57:
	sll	$4,$19,2
	sd	$20,64($sp)
$LCFI58:
	sd	$18,32($sp)
$LCFI59:
	sd	$17,16($sp)
$LCFI60:
	sd	$16,0($sp)
$LCFI61:
	sd	$31,96($sp)
$LCFI62:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$4,16
	.set	macro
	.set	reorder

	move	$20,$2
$LEHB219:
	addu	$18,$20,16
	sw	$19,0($20)
	move	$17,$18
$LEHB221:
	.set	noreorder
	.set	nomacro
	beq	$19,$0,$L234
	addu	$16,$19,-1
	.set	macro
	.set	reorder

	li	$21,-1			# 0xffffffffffffffff
	.p2align 3
$L227:
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	.set	noreorder
	.set	nomacro
	bne	$16,$21,$L227
	addu	$17,$17,4
	.set	macro
	.set	reorder

$LEHE221:
	.set	noreorder
	.set	nomacro
	b	$L247
	move	$2,$18
	.set	macro
	.set	reorder

	.p2align 2
$L222:
	jal	__throw
	.p2align 2
$L234:
	.set	noreorder
	.set	nomacro
	b	$L247
	move	$2,$18
	.set	macro
	.set	reorder

$LEHE219:
	.p2align 2
$L220:
	jal	__throw
$LEHB243:
	.p2align 2
$L221:
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L222
	addu	$2,$16,1
	.set	macro
	.set	reorder

	subu	$2,$19,$2
	sll	$2,$2,2
	addu	$16,$18,$2
	.set	noreorder
	.set	nomacro
	beq	$18,$16,$L222
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	.p2align 3
$L249:
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	_$_1C
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$18,$16,$L249
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	b	$L222
	.p2align 2
$L219:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_delete
	move	$4,$20
	.set	macro
	.set	reorder

$L236:
	b	$L220
$LEHE243:
	.p2align 2
$L243:
	jal	terminate__Fv
	.p2align 2
$L247:
	ld	$31,96($sp)
	ld	$21,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f8__Fi
$LFE8:
	.p2align 3
	.globl	f9__Fv
$LFB9:
	.ent	f9__Fv
f9__Fv:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
$LCFI63:
	sd	$20,64($sp)
$LCFI64:
	sd	$19,48($sp)
$LCFI65:
	sd	$18,32($sp)
$LCFI66:
	sd	$17,16($sp)
$LCFI67:
	sd	$16,0($sp)
$LCFI68:
	sd	$31,80($sp)
$LCFI69:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	li	$4,36			# 0x24
	.set	macro
	.set	reorder

	move	$19,$2
$LEHB251:
	addu	$18,$19,16
	li	$2,5			# 0x5
	move	$16,$18
	sw	$2,0($19)
	li	$17,4			# 0x4
$LEHB253:
	li	$20,-1			# 0xffffffffffffffff
	.p2align 3
$L259:
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__1Ci
	li	$5,1			# 0x1
	.set	macro
	.set	reorder

	addu	$17,$17,-1
	.set	noreorder
	.set	nomacro
	bne	$17,$20,$L259
	addu	$16,$16,4
	.set	macro
	.set	reorder

$LEHE253:
	.set	noreorder
	.set	nomacro
	b	$L266
	move	$2,$18
	.set	macro
	.set	reorder

	.p2align 2
$L254:
	jal	__throw
	.p2align 2
$L266:
	.set	noreorder
	.set	nomacro
	b	$L279
	ld	$31,80($sp)
	.set	macro
	.set	reorder

$LEHE251:
	.p2align 2
$L252:
	#nop
	jal	__throw
$LEHB275:
	.p2align 2
$L253:
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L254
	li	$2,4			# 0x4
	.set	macro
	.set	reorder

	subu	$2,$2,$17
	sll	$2,$2,2
	addu	$16,$18,$2
	.set	noreorder
	.set	nomacro
	beq	$18,$16,$L254
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	.p2align 3
$L281:
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	_$_1C
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$18,$16,$L281
	addu	$16,$16,-4
	.set	macro
	.set	reorder

	b	$L254
	.p2align 2
$L251:
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_delete
	move	$4,$19
	.set	macro
	.set	reorder

$L268:
	b	$L252
$LEHE275:
	.p2align 2
$L275:
	jal	terminate__Fv
	.p2align 2
$L279:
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

	.end	f9__Fv
$LFE9:
	.section .gcc_except_table,"aw",@progbits
	.align	2
__EXCEPTION_TABLE__:
	.word	$LEHB3
	.word	$LEHE3
	.word	$L3

	.word	$LEHB5
	.word	$LEHE5
	.word	$L5

	.word	$LEHB27
	.word	$LEHE27
	.word	$L27

	.word	$LEHB35
	.word	$LEHE35
	.word	$L35

	.word	$LEHB37
	.word	$LEHE37
	.word	$L37

	.word	$LEHB59
	.word	$LEHE59
	.word	$L59

	.word	$LEHB67
	.word	$LEHE67
	.word	$L67

	.word	$LEHB69
	.word	$LEHE69
	.word	$L69

	.word	$LEHB91
	.word	$LEHE91
	.word	$L91

	.word	$LEHB99
	.word	$LEHE99
	.word	$L99

	.word	$LEHB101
	.word	$LEHE101
	.word	$L101

	.word	$LEHB123
	.word	$LEHE123
	.word	$L123

	.word	$LEHB132
	.word	$LEHE132
	.word	$L132

	.word	$LEHB134
	.word	$LEHE134
	.word	$L134

	.word	$LEHB156
	.word	$LEHE156
	.word	$L156

	.word	$LEHB164
	.word	$LEHE164
	.word	$L164

	.word	$LEHB179
	.word	$LEHE179
	.word	$L179

	.word	$LEHB187
	.word	$LEHE187
	.word	$L187

	.word	$LEHB189
	.word	$LEHE189
	.word	$L189

	.word	$LEHB211
	.word	$LEHE211
	.word	$L211

	.word	$LEHB219
	.word	$LEHE219
	.word	$L219

	.word	$LEHB221
	.word	$LEHE221
	.word	$L221

	.word	$LEHB243
	.word	$LEHE243
	.word	$L243

	.word	$LEHB251
	.word	$LEHE251
	.word	$L251

	.word	$LEHB253
	.word	$LEHE253
	.word	$L253

	.word	$LEHB275
	.word	$LEHE275
	.word	$L275

$LRTH1:
	.word	-1
	.word	-1


	.data
	.align	2
	.globl	_GLOBAL_$F$f1__FPv
_GLOBAL_$F$f1__FPv:
__FRAME_BEGIN__:
	.4byte	$LECIE1-$LSCIE1
$LSCIE1:
	.4byte	0x0
	.byte	0x1
	.ascii	"eh\000"

	.4byte	__EXCEPTION_TABLE__
	.byte	0x1
	.byte	0x78
	.byte	0x40
	.byte	0xc
	.byte	0x1d
	.byte	0x0
	.byte	0x9
	.byte	0x40
	.byte	0x1f
	.align	2
$LECIE1:
	.4byte	$LEFDE1-$LSFDE1
$LSFDE1:
	.4byte	$LSFDE1-__FRAME_BEGIN__
	.4byte	$LFB1
	.4byte	$LFE1-$LFB1
	.byte	0x4
	.4byte	$LCFI0-$LFB1
	.byte	0xe
	.byte	0x70
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x93
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x95
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0x94
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI4-$LCFI3
	.byte	0x92
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI5-$LCFI4
	.byte	0x91
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI6-$LCFI5
	.byte	0x90
	.byte	0xe
	.byte	0x4
	.4byte	$LCFI7-$LCFI6
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.byte	0x4
	.4byte	$LCFI8-$LFB2
	.byte	0xe
	.byte	0x70
	.byte	0x4
	.4byte	$LCFI9-$LCFI8
	.byte	0x95
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI10-$LCFI9
	.byte	0x94
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI11-$LCFI10
	.byte	0x93
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI12-$LCFI11
	.byte	0x92
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI13-$LCFI12
	.byte	0x91
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI14-$LCFI13
	.byte	0x90
	.byte	0xe
	.byte	0x4
	.4byte	$LCFI15-$LCFI14
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE3:
	.4byte	$LEFDE5-$LSFDE5
$LSFDE5:
	.4byte	$LSFDE5-__FRAME_BEGIN__
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.byte	0x4
	.4byte	$LCFI16-$LFB3
	.byte	0xe
	.byte	0x70
	.byte	0x4
	.4byte	$LCFI17-$LCFI16
	.byte	0x93
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI18-$LCFI17
	.byte	0x95
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI19-$LCFI18
	.byte	0x94
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI20-$LCFI19
	.byte	0x92
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI21-$LCFI20
	.byte	0x91
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI22-$LCFI21
	.byte	0x90
	.byte	0xe
	.byte	0x4
	.4byte	$LCFI23-$LCFI22
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE5:
	.4byte	$LEFDE7-$LSFDE7
$LSFDE7:
	.4byte	$LSFDE7-__FRAME_BEGIN__
	.4byte	$LFB4
	.4byte	$LFE4-$LFB4
	.byte	0x4
	.4byte	$LCFI24-$LFB4
	.byte	0xe
	.byte	0x70
	.byte	0x4
	.4byte	$LCFI25-$LCFI24
	.byte	0x95
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI26-$LCFI25
	.byte	0x94
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI27-$LCFI26
	.byte	0x92
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI28-$LCFI27
	.byte	0x91
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI29-$LCFI28
	.byte	0x90
	.byte	0xe
	.byte	0x4
	.4byte	$LCFI30-$LCFI29
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI31-$LCFI30
	.byte	0x93
	.byte	0x8
	.align	2
$LEFDE7:
	.4byte	$LEFDE9-$LSFDE9
$LSFDE9:
	.4byte	$LSFDE9-__FRAME_BEGIN__
	.4byte	$LFB5
	.4byte	$LFE5-$LFB5
	.byte	0x4
	.4byte	$LCFI32-$LFB5
	.byte	0xe
	.byte	0x70
	.byte	0x4
	.4byte	$LCFI33-$LCFI32
	.byte	0x92
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI34-$LCFI33
	.byte	0x95
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI35-$LCFI34
	.byte	0x94
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI36-$LCFI35
	.byte	0x93
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI37-$LCFI36
	.byte	0x91
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI38-$LCFI37
	.byte	0x90
	.byte	0xe
	.byte	0x4
	.4byte	$LCFI39-$LCFI38
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE9:
	.4byte	$LEFDE11-$LSFDE11
$LSFDE11:
	.4byte	$LSFDE11-__FRAME_BEGIN__
	.4byte	$LFB6
	.4byte	$LFE6-$LFB6
	.byte	0x4
	.4byte	$LCFI40-$LFB6
	.byte	0xe
	.byte	0x60
	.byte	0x4
	.4byte	$LCFI41-$LCFI40
	.byte	0x90
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI42-$LCFI41
	.byte	0x94
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI43-$LCFI42
	.byte	0x93
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI44-$LCFI43
	.byte	0x92
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI45-$LCFI44
	.byte	0x91
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI46-$LCFI45
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE11:
	.4byte	$LEFDE13-$LSFDE13
$LSFDE13:
	.4byte	$LSFDE13-__FRAME_BEGIN__
	.4byte	$LFB7
	.4byte	$LFE7-$LFB7
	.byte	0x4
	.4byte	$LCFI47-$LFB7
	.byte	0xe
	.byte	0x70
	.byte	0x4
	.4byte	$LCFI48-$LCFI47
	.byte	0x93
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI49-$LCFI48
	.byte	0x95
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI50-$LCFI49
	.byte	0x94
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI51-$LCFI50
	.byte	0x92
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI52-$LCFI51
	.byte	0x91
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI53-$LCFI52
	.byte	0x90
	.byte	0xe
	.byte	0x4
	.4byte	$LCFI54-$LCFI53
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE13:
	.4byte	$LEFDE15-$LSFDE15
$LSFDE15:
	.4byte	$LSFDE15-__FRAME_BEGIN__
	.4byte	$LFB8
	.4byte	$LFE8-$LFB8
	.byte	0x4
	.4byte	$LCFI55-$LFB8
	.byte	0xe
	.byte	0x70
	.byte	0x4
	.4byte	$LCFI56-$LCFI55
	.byte	0x93
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI57-$LCFI56
	.byte	0x95
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI58-$LCFI57
	.byte	0x94
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI59-$LCFI58
	.byte	0x92
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI60-$LCFI59
	.byte	0x91
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI61-$LCFI60
	.byte	0x90
	.byte	0xe
	.byte	0x4
	.4byte	$LCFI62-$LCFI61
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE15:
	.4byte	$LEFDE17-$LSFDE17
$LSFDE17:
	.4byte	$LSFDE17-__FRAME_BEGIN__
	.4byte	$LFB9
	.4byte	$LFE9-$LFB9
	.byte	0x4
	.4byte	$LCFI63-$LFB9
	.byte	0xe
	.byte	0x60
	.byte	0x4
	.4byte	$LCFI64-$LCFI63
	.byte	0x94
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI65-$LCFI64
	.byte	0x93
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI66-$LCFI65
	.byte	0x92
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI67-$LCFI66
	.byte	0x91
	.byte	0xa
	.byte	0x4
	.4byte	$LCFI68-$LCFI67
	.byte	0x90
	.byte	0xc
	.byte	0x4
	.4byte	$LCFI69-$LCFI68
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE17:
	.4byte	0x0
	.align	0
