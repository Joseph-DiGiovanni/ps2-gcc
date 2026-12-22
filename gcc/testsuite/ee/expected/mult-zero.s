	.file	1 "mult-zero.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L8
	move	$2,$4
	.set	macro
	.set	reorder

	mult	$0,$5
	.set	noat
	pmfhl.lw	$at
	move	$13,$at
	.set	at
	sd	$13,0($sp)
	andi	$15,$2,0x4
$L9:
	lui	$13,%hi(gl) # high
	ld	$14,%lo(gl)($13)
	xori	$15,$15,0x0
	ld	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gl) # high
	sd	$14,%lo(gl)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L9
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L8:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L17
	move	$2,$4
	.set	macro
	.set	reorder

	mult	$5,$0
	.set	noat
	pmfhl.lw	$at
	move	$13,$at
	.set	at
	sd	$13,0($sp)
	andi	$15,$2,0x4
$L18:
	lui	$13,%hi(gl) # high
	ld	$14,%lo(gl)($13)
	xori	$15,$15,0x0
	ld	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gl) # high
	sd	$14,%lo(gl)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L18
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L17:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L26
	move	$2,$4
	.set	macro
	.set	reorder

	mult	$13,$0,$5
	sw	$13,0($sp)
	andi	$15,$2,0x4
$L27:
	lui	$13,%hi(gj) # high
	lw	$14,%lo(gj)($13)
	xori	$15,$15,0x0
	lw	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gj) # high
	sw	$14,%lo(gj)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L27
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L26:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L35
	move	$2,$4
	.set	macro
	.set	reorder

	mult	$13,$5,$0
	sw	$13,0($sp)
	andi	$15,$2,0x4
$L36:
	lui	$13,%hi(gj) # high
	lw	$14,%lo(gj)($13)
	xori	$15,$15,0x0
	lw	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gj) # high
	sw	$14,%lo(gj)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L36
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L35:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.align	2
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	move	$2,$4
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L44
	sw	$5,0($sp)
	.set	macro
	.set	reorder

	andi	$15,$2,0x4
$L45:
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L41
	move	$12,$0
	.set	macro
	.set	reorder

	lw	$13,0($sp)
	div	$0,$12,$13
	mflo	$15
	.set	noreorder
	beql	$13,$0,1f
	break	7
1:
	.set	reorder
	lui	$14,%hi(gj) # high
	sw	$15,%lo(gj)($14)
$L41:
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L45
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L44:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
	.align	2
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	move	$2,$4
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L53
	sw	$5,0($sp)
	.set	macro
	.set	reorder

	andi	$15,$2,0x4
$L54:
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L50
	lw	$12,0($sp)
	.set	macro
	.set	reorder

	move	$13,$0
	div	$0,$12,$13
	mflo	$15
	.set	noreorder
	beql	$13,$0,1f
	break	7
1:
	.set	reorder
	lui	$14,%hi(gj) # high
	sw	$15,%lo(gj)($14)
$L50:
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L54
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L53:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
	.align	2
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L62
	move	$2,$4
	.set	macro
	.set	reorder

	multu	$0,$5
	.set	noat
	pmfhl.lw	$at
	move	$13,$at
	.set	at
	sd	$13,0($sp)
	andi	$15,$2,0x4
$L63:
	lui	$13,%hi(gl) # high
	ld	$14,%lo(gl)($13)
	xori	$15,$15,0x0
	ld	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gl) # high
	sd	$14,%lo(gl)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L63
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L62:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
	.align	2
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L71
	move	$2,$4
	.set	macro
	.set	reorder

	mult	$14,$5,$0
	sw	$14,0($sp)
	andi	$15,$2,0x4
$L72:
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L68
	lui	$14,%hi(gi) # high
	.set	macro
	.set	reorder

	lw	$15,%lo(gi)($14)
	lw	$14,0($sp)
	addu	$15,$14,$15
	lui	$14,%hi(gj) # high
	sw	$15,%lo(gj)($14)
$L68:
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L72
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L71:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f8
	.size	f8, .-f8
	.align	2
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L80
	move	$2,$4
	.set	macro
	.set	reorder

	mult	$5,$0
	.set	noat
	pmfhl.lw	$at
	move	$14,$at
	.set	at
	sd	$14,0($sp)
	andi	$15,$2,0x4
$L81:
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L77
	lui	$14,%hi(gl) # high
	.set	macro
	.set	reorder

	ld	$15,%lo(gl)($14)
	ld	$14,0($sp)
	daddu	$15,$14,$15
	lui	$14,%hi(gl) # high
	sd	$15,%lo(gl)($14)
$L77:
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L81
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L80:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f9
	.size	f9, .-f9
	.align	2
	.globl	g1
	.ent	g1
g1:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	move	$2,$4
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L89
	sw	$5,0($sp)
	.set	macro
	.set	reorder

	andi	$15,$2,0x4
$L90:
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L86
	lw	$15,0($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	beql	$15,$0,1f
	break	7
1:
	.set	reorder
	lui	$15,%hi(gu) # high
	sw	$0,%lo(gu)($15)
$L86:
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L90
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L89:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	g1
	.size	g1, .-g1
	.align	2
	.globl	g2
	.ent	g2
g2:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L98
	move	$2,$4
	.set	macro
	.set	reorder

	li	$15,-3			# 0xfffffffffffffffd
	mult	$0,$15
	.set	noat
	pmfhl.lw	$at
	move	$13,$at
	.set	at
	sd	$13,0($sp)
	andi	$15,$2,0x4
$L99:
	lui	$13,%hi(gl) # high
	ld	$14,%lo(gl)($13)
	xori	$15,$15,0x0
	ld	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gl) # high
	sd	$14,%lo(gl)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L99
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L98:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	g2
	.size	g2, .-g2
	.align	2
	.globl	g3
	.ent	g3
g3:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L107
	move	$2,$4
	.set	macro
	.set	reorder

	mult	$0,$0
	.set	noat
	pmfhl.lw	$at
	move	$13,$at
	.set	at
	sd	$13,0($sp)
	andi	$15,$2,0x4
$L108:
	lui	$13,%hi(gl) # high
	ld	$14,%lo(gl)($13)
	xori	$15,$15,0x0
	ld	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gl) # high
	sd	$14,%lo(gl)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L108
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L107:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	g3
	.size	g3, .-g3
	.align	2
	.globl	g4
	.ent	g4
g4:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L116
	move	$2,$4
	.set	macro
	.set	reorder

	li	$15,-3			# 0xfffffffffffffffd
	mult	$14,$0,$15
	sw	$14,0($sp)
	andi	$15,$2,0x4
$L117:
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L113
	lui	$14,%hi(gi) # high
	.set	macro
	.set	reorder

	lw	$15,%lo(gi)($14)
	lw	$14,0($sp)
	addu	$15,$14,$15
	lui	$14,%hi(gj) # high
	sw	$15,%lo(gj)($14)
$L113:
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L117
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L116:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	g4
	.size	g4, .-g4
	.align	2
	.globl	g5
	.ent	g5
g5:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L125
	move	$2,$4
	.set	macro
	.set	reorder

	andi	$15,$2,0x4
$L126:
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L122
	lui	$14,%hi(gi) # high
	.set	macro
	.set	reorder

	lw	$15,%lo(gi)($14)
	addu	$15,$0,$15
	lui	$14,%hi(gj) # high
	sw	$15,%lo(gj)($14)
$L122:
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L126
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L125:
	move	$2,$0
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	g5
	.size	g5, .-g5
	.align	2
	.globl	g6
	.ent	g6
g6:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L134
	move	$2,$4
	.set	macro
	.set	reorder

	subu	$5,$5,0
	sw	$5,0($sp)
	andi	$15,$2,0x4
$L135:
	lui	$13,%hi(gj) # high
	lw	$14,%lo(gj)($13)
	xori	$15,$15,0x0
	lw	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gj) # high
	sw	$14,%lo(gj)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L135
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L134:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	g6
	.size	g6, .-g6
	.align	2
	.globl	g7
	.ent	g7
g7:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L143
	move	$2,$4
	.set	macro
	.set	reorder

	xori	$5,$5,0x0
	sw	$5,0($sp)
	andi	$15,$2,0x4
$L144:
	lui	$13,%hi(gj) # high
	lw	$14,%lo(gj)($13)
	xori	$15,$15,0x0
	lw	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gj) # high
	sw	$14,%lo(gj)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L144
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L143:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	g7
	.size	g7, .-g7
	.align	2
	.globl	g8
	.ent	g8
g8:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L152
	move	$2,$4
	.set	macro
	.set	reorder

	move	$13,$0
	sll	$5,$13,$5
	sw	$5,0($sp)
	andi	$15,$2,0x4
$L153:
	lui	$13,%hi(gj) # high
	lw	$14,%lo(gj)($13)
	xori	$15,$15,0x0
	lw	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gj) # high
	sw	$14,%lo(gj)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L153
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L152:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	g8
	.size	g8, .-g8
	.align	2
	.globl	g9
	.ent	g9
g9:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L161
	move	$2,$4
	.set	macro
	.set	reorder

	move	$13,$0
	slt	$5,$13,$5
	sw	$5,0($sp)
	andi	$15,$2,0x4
$L162:
	lui	$13,%hi(gj) # high
	lw	$14,%lo(gj)($13)
	xori	$15,$15,0x0
	lw	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gj) # high
	sw	$14,%lo(gj)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L162
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L161:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	g9
	.size	g9, .-g9
	.align	2
	.globl	h1
	.ent	h1
h1:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L170
	move	$2,$4
	.set	macro
	.set	reorder

	slt	$5,$5,0
	sw	$5,0($sp)
	andi	$15,$2,0x4
$L171:
	lui	$13,%hi(gj) # high
	lw	$14,%lo(gj)($13)
	xori	$15,$15,0x0
	lw	$13,0($sp)
	movn	$14,$13,$15
	lui	$15,%hi(gj) # high
	sw	$14,%lo(gj)($15)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L171
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L170:
	move	$2,$0
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	h1
	.size	h1, .-h1
	.align	2
	.globl	h2
	.ent	h2
h2:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L179
	move	$2,$4
	.set	macro
	.set	reorder

	andi	$15,$2,0x4
$L180:
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L176
	lui	$14,%hi(gl) # high
	.set	macro
	.set	reorder

	ld	$15,%lo(gl)($14)
	dsubu	$15,$0,$15
	sd	$15,%lo(gl)($14)
$L176:
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L180
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L179:
	move	$15,$0
	dsll	$2,$15,32
	dsra	$2,$2,32
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	h2
	.size	h2, .-h2
	.align	2
	.globl	h3
	.ent	h3
h3:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L188
	move	$2,$4
	.set	macro
	.set	reorder

	andi	$15,$2,0x4
$L189:
	lui	$13,%hi(gl) # high
	ld	$14,%lo(gl)($13)
	xori	$15,$15,0x0
	movn	$14,$0,$15
	sd	$14,%lo(gl)($13)
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L189
	andi	$15,$2,0x4
	.set	macro
	.set	reorder

$L188:
	move	$2,$0
	dsll	$2,$2,32
	dsra	$2,$2,32
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	h3
	.size	h3, .-h3
