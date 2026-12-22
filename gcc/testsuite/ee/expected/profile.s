	.file	1 "profile.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	.data
	.align	3
$LP1:
	.dword	0x0
	.text
	move	$16,$4
	la $5,-8($31)
	lui	$4,%hi(f1) # high
	.set	noreorder
	.set	nomacro
	jal	sce_prof_record_calledge
	addiu	$4,$4,%lo(f1) # low
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,8($sp)
	ld	$16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.ent	f2
f2:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	.data
	.align	3
$LP2:
	.dword	0x0
	.text
	move	$16,$4
	la $5,-8($31)
	lui	$4,%hi(f2) # high
	addu	$16,$16,1
	.set	noreorder
	.set	nomacro
	jal	sce_prof_record_calledge
	addiu	$4,$4,%lo(f2) # low
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,8($sp)
	ld	$16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$31,16($sp)
	.data
	.align	3
$LP3:
	.dword	0x0
	.text
	move	$17,$4
	la $5,-8($31)
	lui	$4,%hi(f3) # high
	.set	noreorder
	.set	nomacro
	jal	sce_prof_record_calledge
	addiu	$4,$4,%lo(f3) # low
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	f2
	move	$4,$17
	.set	macro
	.set	reorder

	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	f1
	move	$16,$2
	.set	macro
	.set	reorder

	mult	$16,$16,$2
	ld	$17,8($sp)
	ld	$31,16($sp)
	move	$2,$16
	ld	$16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,64,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-56
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$16,0($sp)
	sd	$31,8($sp)
	.data
	.align	3
$LP4:
	.dword	0x0
	.text
	move	$16,$4
	sd	$6,16($sp)
	sd	$7,24($sp)
	lui	$4,%hi(f4) # high
	sd	$8,32($sp)
	la $5,-8($31)
	sd	$9,40($sp)
	addiu	$4,$4,%lo(f4) # low
	sd	$10,48($sp)
	.set	noreorder
	.set	nomacro
	jal	sce_prof_record_calledge
	sd	$11,56($sp)
	.set	macro
	.set	reorder

	lui	$15,%hi(gs) # high
	move	$14,$16
	addiu	$15,$15,%lo(gs) # low
	addu	$13,$15,32
$L5:
	ldl	$9,7($15)
	ldr	$9,0($15)
	ldl	$10,15($15)
	ldr	$10,8($15)
	sdl	$9,7($14)
	sdr	$9,0($14)
	sdl	$10,15($14)
	sdr	$10,8($14)
	addu	$15,$15,16
	.set	noreorder
	.set	nomacro
	bne	$15,$13,$L5
	addu	$14,$14,16
	.set	macro
	.set	reorder

	lw	$13,0($15)
	move	$2,$16
	ld	$16,0($sp)
	sw	$13,0($14)
	ld	$31,8($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	.data
	.align	3
$LP5:
	.dword	0x0
	.text
	move	$16,$4
	la $5,-8($31)
	lui	$4,%hi(f5) # high
	.set	noreorder
	.set	nomacro
	jal	sce_prof_record_calledge
	addiu	$4,$4,%lo(f5) # low
	.set	macro
	.set	reorder

	addu	$14,$sp,16
	ld	$31,8($sp)
	lw	$15,0($14)
	addu	$16,$16,$15
	move	$2,$16
	ld	$16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	lui	$4,%hi(f6) # high
	sd	$31,0($sp)
	la $5,-8($31)
	.set	noreorder
	.set	nomacro
	jal	sce_prof_record_calledge
	addiu	$4,$4,%lo(f6) # low
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
	.align	2
	.p2align 3,,7
	.ent	nested.0
nested.0:
	.frame	$sp,48,$31		# vars= 16, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,16($sp)
	sd	$17,24($sp)
	sd	$31,32($sp)
	.data
	.align	3
$LP7:
	.dword	0x0
	.text
	dsubu	$sp,$sp,8
	sd	$2,0($sp)
	.set	noreorder
	ld	$2,0($sp)
	daddu	$sp,$sp,8
	.set	reorder
	move	$17,$4
	sw	$2,0($sp)
	lui	$4,%hi(nested.0) # high
	move	$16,$2
	la $5,-8($31)
	.set	noreorder
	.set	nomacro
	jal	sce_prof_record_calledge
	addiu	$4,$4,%lo(nested.0) # low
	.set	macro
	.set	reorder

	lw	$2,0($16)
	ld	$31,32($sp)
	addu	$2,$2,$17
	ld	$16,16($sp)
	ld	$17,24($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	nested.0
	.size	nested.0, .-nested.0
	.rdata
	.align	2
$LTRAMP0:
	.word	0x03e00821		# move   $1,$31
	.word	0x04110001		# bgezal $0,.+8
	.word	0x00000000		# nop
	.word	0x8fe30014		# lw     $3,20($31)
	.word	0x8fe20018		# lw     $2,24($31)
	.word	0x0060c821		# move   $25,$3 (abicalls)
	.word	0x00600008		# jr     $3
	.word	0x0020f821		# move   $31,$1
	.word	0x00000000		# <function address>
	.word	0x00000000		# <static chain value>
	.text
	.align	2
	.p2align 3,,7
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,112,$31		# vars= 64, regs= 3/0, args= 16, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,112
	sd	$16,80($sp)
	sd	$17,88($sp)
	sd	$31,96($sp)
	.data
	.align	3
$LP8:
	.dword	0x0
	.text
	sw	$4,16($sp)
	la $5,-8($31)
	addu	$16,$sp,32
	addu	$17,$sp,16
	lui	$4,%hi(f7) # high
	.set	noreorder
	.set	nomacro
	jal	sce_prof_record_calledge
	addiu	$4,$4,%lo(f7) # low
	.set	macro
	.set	reorder

	lui	$5,%hi($LTRAMP0) # high
	move	$4,$16
	li	$6,40			# 0x28
	.set	noreorder
	.set	nomacro
	jal	memcpy
	addiu	$5,$5,%lo($LTRAMP0) # low
	.set	macro
	.set	reorder

	lui	$15,%hi(nested.0) # high
	sw	$17,36($16)
	addiu	$15,$15,%lo(nested.0) # low
	move	$4,$16
	sw	$15,32($16)
	li	$5,40			# 0x28
	.set	noreorder
	.set	nomacro
	jal	_flush_cache
	li	$6,3			# 0x3
	.set	macro
	.set	reorder

	li	$15,8			# 0x8
	lw	$4,16($sp)
	sw	$15,0($sp)
	li	$5,1			# 0x1
	li	$6,2			# 0x2
	li	$7,3			# 0x3
	li	$8,4			# 0x4
	li	$9,5			# 0x5
	li	$10,6			# 0x6
	.set	noreorder
	.set	nomacro
	jal	f5
	li	$11,7			# 0x7
	.set	macro
	.set	reorder

	lw	$4,16($sp)
	move	$16,$2
	.set	noreorder
	.set	nomacro
	jal	nested.0
	move	$2,$17
	.set	macro
	.set	reorder

	addu	$16,$16,$2
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$4,$sp,32
	.set	macro
	.set	reorder

	addu	$16,$16,$2
	ld	$17,88($sp)
	move	$2,$16
	ld	$31,96($sp)
	ld	$16,80($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
	.align	2
	.p2align 3,,7
	.globl	main
	.ent	main
main:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.data
	.align	3
$LP9:
	.dword	0x0
	.text
	ld	$31,0($sp)
	li	$4,3			# 0x3
	.set	noreorder
	.set	nomacro
	j	f1
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	main
	.size	main, .-main

	.comm	gs,36,8
