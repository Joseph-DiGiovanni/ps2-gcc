	.file	1 "long-calls-compare.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "long-calls-compare.c"
	.ent	f1
f1:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	lui	$2,%hi(dpcmp) # high
	sd	$18,32($sp)
	addiu	$2,$2,%lo(dpcmp) # low
	sd	$17,16($sp)
	move	$18,$5
	sd	$16,0($sp)
	sd	$31,48($sp)
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$17,$4
	.set	macro
	.set	reorder

	dli	$16,0xffffffffffffffff		# -1
	lui	$3,%hi(dpcmp) # high
	slt	$16,$16,$2
	move	$4,$17
	xori	$16,$16,0x1
	addiu	$3,$3,%lo(dpcmp) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$3
	move	$5,$18
	.set	macro
	.set	reorder

	slt	$4,$2,1
	ld	$31,48($sp)
	addu	$2,$16,2
	ld	$18,32($sp)
	movn	$2,$16,$4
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
	sd	$19,48($sp)
	sd	$18,32($sp)
	move	$19,$5
	sd	$20,64($sp)
	lui	$18,%hi(dpcmp) # high
	move	$20,$6
	addiu	$18,$18,%lo(dpcmp) # low
	sd	$17,16($sp)
	sd	$16,0($sp)
	sd	$31,80($sp)
	.set	noreorder
	.set	nomacro
	jal	$31,$18
	dli	$17,0xffffffffffffffff		# -1
	.set	macro
	.set	reorder

	slt	$16,$17,$2
	move	$4,$19
	xori	$16,$16,0x1
	.set	noreorder
	.set	nomacro
	jal	$31,$18
	move	$5,$20
	.set	macro
	.set	reorder

	slt	$17,$17,$2
	ld	$31,80($sp)
	addu	$2,$16,1
	ld	$20,64($sp)
	movn	$2,$16,$17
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
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	lui	$2,%hi(dpcmp) # high
	sd	$18,32($sp)
	addiu	$2,$2,%lo(dpcmp) # low
	sd	$17,16($sp)
	move	$18,$5
	sd	$16,0($sp)
	sd	$31,48($sp)
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$17,$4
	.set	macro
	.set	reorder

	li	$16,1			# 0x1
	lui	$6,%hi(dpcmp) # high
	movn	$16,$0,$2
	move	$4,$17
	addiu	$6,$6,%lo(dpcmp) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$6
	move	$5,$18
	.set	macro
	.set	reorder

	addu	$3,$16,1
	ld	$31,48($sp)
	movz	$3,$16,$2
	ld	$18,32($sp)
	ld	$17,16($sp)
	move	$2,$3
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,0($sp)
	sd	$17,16($sp)
	lui	$16,%hi(dpmul) # high
	addiu	$16,$16,%lo(dpmul) # low
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	$31,$16
	move	$17,$6
	.set	macro
	.set	reorder

	move	$5,$17
	.set	noreorder
	.set	nomacro
	jal	$31,$16
	move	$4,$2
	.set	macro
	.set	reorder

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

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	lui	$2,%hi(dpcmp) # high
	sd	$17,16($sp)
	addiu	$2,$2,%lo(dpcmp) # low
	sd	$16,0($sp)
	move	$17,$5
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$16,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L15
	lui	$2,%hi(dpcmp) # high
	.set	macro
	.set	reorder

	lui	$2,%hi(h) # high
	addiu	$2,$2,%lo(h) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	lui	$2,%hi(dpcmp) # high
$L15:
	move	$4,$16
	addiu	$2,$2,%lo(dpcmp) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$5,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L14
	lui	$2,%hi(h) # high
	.set	macro
	.set	reorder

	addiu	$2,$2,%lo(h) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	li	$4,6			# 0x6
	.set	macro
	.set	reorder

$L14:
	ld	$31,32($sp)
	move	$2,$0
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f5
