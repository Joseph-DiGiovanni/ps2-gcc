	.file	1 "live-range-scope-2.c"
	.section .mdebug.eabi64
	.previous
	.sdata
	.align	3
$LC0:
	.dword	0x123456789
	.text
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$sp,64,$31		# vars= 0, regs= 7/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$18,16($sp)
	move	$16,$4
	sd	$19,24($sp)
	move	$17,$6
	sd	$20,32($sp)
	sd	$21,40($sp)
	sd	$31,48($sp)
$L2:
	lui	$15,%hi(u2) # high
	andi	$18,$17,0x2
	ld	$5,%lo(u2)($15)
	lui	$15,%hi($LC0) # high
	.set	noreorder
	.set	nomacro
	jal	__umoddi3
	ld	$4,%lo($LC0)($15)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	el
	move	$4,$2
	.set	macro
	.set	reorder

	dli	$5,0x7ff		# 2047
	move	$4,$16
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L5
	dsll	$5,$5,51
	.set	macro
	.set	reorder

	jal	dpmul
	.set	noreorder
	.set	nomacro
	jal	ed
	move	$4,$2
	.set	macro
	.set	reorder

	lui	$15,%hi(gi) # high
$L28:
	move	$16,$2
	lw	$14,%lo(gi)($15)
	move	$13,$14
	addu	$14,$14,1
	slt	$13,$13,9
	.set	noreorder
	.set	nomacro
	bne	$13,$0,$L2
	sw	$14,%lo(gi)($15)
	.set	macro
	.set	reorder

	move	$21,$18
$L8:
	lui	$15,%hi(u1) # high
	lui	$20,%hi(x1) # high
	ld	$4,%lo(u1)($15)
	lui	$15,%hi($LC0) # high
	.set	noreorder
	.set	nomacro
	jal	__muldi3
	ld	$5,%lo($LC0)($15)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	el
	move	$4,$2
	.set	macro
	.set	reorder

	lui	$15,%hi(ya) # high
	ld	$4,%lo(x1)($20)
	addiu	$19,$15,%lo(ya) # low
	move	$18,$2
	.set	noreorder
	.set	nomacro
	jal	dpdiv
	ld	$5,8($19)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ed
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$21,$0,$L29
	lui	$15,%hi(gi) # high
	.set	macro
	.set	reorder

	ld	$4,8($19)
	.set	noreorder
	.set	nomacro
	jal	dpdiv
	move	$5,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ed
	move	$4,$2
	.set	macro
	.set	reorder

	ld	$5,8($19)
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ed
	move	$4,$2
	.set	macro
	.set	reorder

	lui	$15,%hi(x2) # high
	ld	$5,8($19)
	.set	noreorder
	.set	nomacro
	jal	dpadd
	ld	$4,%lo(x2)($15)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ed
	move	$4,$2
	.set	macro
	.set	reorder

	lui	$15,%hi(gi) # high
$L29:
	lw	$14,%lo(gi)($15)
	move	$13,$14
	addu	$14,$14,1
	slt	$13,$13,9
	.set	noreorder
	.set	nomacro
	bne	$13,$0,$L8
	sw	$14,%lo(gi)($15)
	.set	macro
	.set	reorder

	ld	$4,%lo(x1)($20)
	.set	noreorder
	.set	nomacro
	jal	dpdiv
	move	$5,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ed
	move	$4,$2
	.set	macro
	.set	reorder

	andi	$15,$17,0x1
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L14
	move	$16,$2
	.set	macro
	.set	reorder

	lui	$15,%hi(x0) # high
	addu	$17,$17,-1
	ld	$4,%lo(x0)($15)
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$5,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ed
	move	$4,$2
	.set	macro
	.set	reorder

	ld	$4,8($19)
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$5,$4
	.set	macro
	.set	reorder

$L27:
	.set	noreorder
	.set	nomacro
	jal	ed
	move	$4,$2
	.set	macro
	.set	reorder

	slt	$15,$17,2
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L21
	move	$16,$2
	.set	macro
	.set	reorder

	andi	$15,$17,0x4
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L18
	lui	$14,%hi(gi) # high
	.set	macro
	.set	reorder

	lw	$15,%lo(gi)($14)
	addu	$15,$15,2
	sw	$15,%lo(gi)($14)
$L19:
	lui	$15,%hi(x2) # high
	dli	$5,0x1001		# 4097
	ld	$4,%lo(x2)($15)
	dsll	$5,$5,50
	.set	noreorder
	.set	nomacro
	jal	dpdiv
	addu	$17,$17,-1
	.set	macro
	.set	reorder

	b	$L27
$L18:
	lui	$15,%hi(u1) # high
	ld	$4,%lo(u1)($15)
	.set	noreorder
	.set	nomacro
	jal	__umoddi3
	move	$5,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	el
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L19
	move	$18,$2
	.set	macro
	.set	reorder

$L21:
	dli	$5,0x1001		# 4097
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpadd
	dsll	$5,$5,50
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ed
	move	$4,$2
	.set	macro
	.set	reorder

	lui	$13,%hi(gi) # high
	move	$16,$2
	lw	$15,%lo(gi)($13)
	move	$14,$15
	addu	$15,$15,1
	slt	$14,$14,9
	.set	noreorder
	.set	nomacro
	bne	$14,$0,$L21
	sw	$15,%lo(gi)($13)
	.set	macro
	.set	reorder

$L14:
	.set	noreorder
	.set	nomacro
	jal	__floatdidf
	move	$4,$18
	.set	macro
	.set	reorder

	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$5,$2
	.set	macro
	.set	reorder

	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$21,40($sp)
	ld	$31,48($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

$L5:
	lui	$15,%hi(ya+8) # high
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpmul
	ld	$5,%lo(ya+8)($15)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L28
	lui	$15,%hi(gi) # high
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
