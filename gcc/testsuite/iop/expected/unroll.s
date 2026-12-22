	.file	1 "unroll.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	sum
	.ent	sum
sum:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$10,$5
	move	$9,$0
	.set	noreorder
	.set	nomacro
	blez	$10,$L3
	move	$7,$9
	.set	macro
	.set	reorder

	andi	$3,$10,0x0003
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L30
	slt	$2,$3,2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L31
	slt	$2,$3,3
	.set	macro
	.set	reorder

	bne	$2,$0,$L32
	lw	$7,0($4)
	addu	$4,$4,4
	li	$9,1			# 0x00000001
$L32:
	lw	$2,0($4)
	addu	$4,$4,4
	addu	$9,$9,1
	addu	$7,$7,$2
$L31:
	lw	$2,0($4)
	addu	$4,$4,4
	addu	$9,$9,1
	slt	$8,$9,$10
	.set	noreorder
	.set	nomacro
	beq	$8,$0,$L3
	addu	$7,$7,$2
	.set	macro
	.set	reorder

$L30:
	move	$6,$4
$L5:
	lw	$2,0($6)
	lw	$3,4($6)
	lw	$4,8($6)
	lw	$5,12($6)
	addu	$6,$6,16
	addu	$9,$9,4
	slt	$8,$9,$10
	addu	$7,$7,$2
	addu	$7,$7,$3
	addu	$7,$7,$4
	.set	noreorder
	.set	nomacro
	bne	$8,$0,$L5
	addu	$7,$7,$5
	.set	macro
	.set	reorder

$L3:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$7
	.set	macro
	.set	reorder

	.end	sum
	.align	2
	.globl	fill
	.ent	fill
fill:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L67
	addu	$3,$5,-1
	.set	macro
	.set	reorder

	nor	$2,$0,$3
	andi	$5,$2,0x0003
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L10
	li	$7,-1			# 0xffffffff
	.set	macro
	.set	reorder

	slt	$2,$5,3
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L50
	slt	$2,$5,2
	.set	macro
	.set	reorder

	beq	$2,$0,$L51
	sh	$6,0($4)
	addu	$4,$4,2
	addu	$3,$3,$7
$L51:
	sh	$6,0($4)
	addu	$4,$4,2
	addu	$3,$3,-1
$L50:
	sh	$6,0($4)
	addu	$3,$3,-1
	.set	noreorder
	.set	nomacro
	beq	$3,$7,$L67
	addu	$4,$4,2
	.set	macro
	.set	reorder

$L10:
	sh	$6,0($4)
	sh	$6,2($4)
	sh	$6,4($4)
	sh	$6,6($4)
	addu	$3,$3,-4
	.set	noreorder
	.set	nomacro
	bne	$3,$7,$L10
	addu	$4,$4,8
	.set	macro
	.set	reorder

$L67:
	j	$31
	.end	fill
	.align	2
	.globl	nested
	.ent	nested
nested:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$12,$4
	move	$7,$0
	move	$11,$7
$L16:
	slt	$2,$11,10
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L15
	move	$9,$11
	.set	macro
	.set	reorder

	sll	$10,$11,2
	addu	$2,$10,$11
	sll	$2,$2,3
	addu	$6,$2,$12
	li	$2,10			# 0x0000000a
	subu	$2,$2,$11
	andi	$3,$2,0x0003
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L87
	addu	$2,$10,$6
	.set	macro
	.set	reorder

	slt	$2,$3,2
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L88
	addu	$2,$10,$6
	.set	macro
	.set	reorder

	slt	$2,$3,3
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L89
	addu	$2,$10,$6
	.set	macro
	.set	reorder

	addu	$6,$6,40
	lw	$2,0($2)
	addu	$9,$11,1
	addu	$7,$7,$2
	addu	$2,$10,$6
$L89:
	addu	$6,$6,40
	lw	$2,0($2)
	addu	$9,$9,1
	addu	$7,$7,$2
	addu	$2,$10,$6
$L88:
	addu	$6,$6,40
	addu	$9,$9,1
	lw	$2,0($2)
	slt	$8,$9,10
	.set	noreorder
	.set	nomacro
	beq	$8,$0,$L15
	addu	$7,$7,$2
	.set	macro
	.set	reorder

$L20:
	addu	$2,$10,$6
$L87:
	addu	$3,$6,$10
	move	$4,$3
	move	$5,$3
	addu	$6,$6,160
	addu	$9,$9,4
	slt	$8,$9,10
	lw	$2,0($2)
	lw	$3,40($3)
	addu	$7,$7,$2
	addu	$7,$7,$3
	lw	$2,80($4)
	lw	$3,120($5)
	addu	$7,$7,$2
	.set	noreorder
	.set	nomacro
	bne	$8,$0,$L20
	addu	$7,$7,$3
	.set	macro
	.set	reorder

$L15:
	addu	$11,$11,1
	slt	$2,$11,10
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L16
	move	$2,$7
	.set	macro
	.set	reorder

	j	$31
	.end	nested
	.align	2
	.globl	scan
	.ent	scan
scan:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$0
	li	$5,120			# 0x00000078
$L24:
	lb	$3,0($4)
	#nop
	bne	$3,$5,$L26
	addu	$2,$2,1
$L26:
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L24
	addu	$4,$4,1
	.set	macro
	.set	reorder

	j	$31
	.end	scan
