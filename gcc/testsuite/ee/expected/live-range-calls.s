	.file	1 "live-range-calls.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "live-range-calls.c"
	.ent	f1
f1:
	.frame	$sp,144,$31		# vars= 0, regs= 18/0, args= 0, extra= 0
	.mask	0x80ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	sd	$23,112($sp)
	sd	$22,96($sp)
	li	$23,-1			# 0xffffffffffffffff
	sd	$21,80($sp)
	sd	$20,64($sp)
	sd	$19,48($sp)
	move	$20,$6
	sd	$17,16($sp)
	move	$19,$7
	sd	$16,0($sp)
	move	$17,$5
	sd	$31,128($sp)
	move	$16,$4
	sd	$18,32($sp)
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	h
	lw	$18,0($16)
	.set	macro
	.set	reorder

	sll	$3,$17,2
	lui	$2,%hi(b) # high
	addiu	$2,$2,%lo(b) # low
	addu	$22,$3,$16
	addu	$21,$3,$2
	move	$16,$0
	.p2align 3
$L6:
	lw	$2,0($21)
	addu	$17,$17,-1
	addu	$21,$21,-4
	mult	$3,$2,$20
	addu	$2,$3,$19
	addu	$16,$16,$2
	.set	noreorder
	.set	nomacro
	jal	$31,$18
	move	$4,$16
	.set	macro
	.set	reorder

	lw	$18,0($22)
	.set	noreorder
	.set	nomacro
	bne	$17,$23,$L6
	addu	$22,$22,-4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	h
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$3,$16,$19
	addu	$2,$20,$17
	ld	$31,128($sp)
	addu	$2,$3,$2
	ld	$23,112($sp)
	ld	$22,96($sp)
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
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,80,$31		# vars= 0, regs= 10/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$4
	move	$16,$5
	sd	$19,48($sp)
	sd	$18,32($sp)
	move	$4,$16
	sd	$31,64($sp)
	.set	noreorder
	.set	nomacro
	jal	h
	move	$18,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(b) # high
	sll	$16,$16,2
	lui	$3,%hi(a) # high
	addiu	$2,$2,%lo(b) # low
	addiu	$3,$3,%lo(a) # low
	addu	$19,$16,$2
	addu	$16,$16,$3
	.p2align 3
$L11:
	lw	$2,0($19)
	addu	$16,$16,-4
	addu	$19,$19,-4
	addu	$18,$18,$2
	.set	noreorder
	.set	nomacro
	jal	$31,$17
	move	$4,$18
	.set	macro
	.set	reorder

	lw	$3,0($16)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L11
	move	$17,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	h
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	addu	$2,$18,$17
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

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	move	$7,$4
	sd	$18,32($sp)
	sd	$16,0($sp)
	move	$18,$5
	sd	$31,48($sp)
	addu	$16,$6,-1
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L18
	sd	$17,16($sp)
	.set	macro
	.set	reorder

	lui	$17,%hi(a) # high
	addiu	$2,$17,%lo(a) # low
	.p2align 3
$L20:
	sll	$3,$16,2
	addu	$3,$3,$2
	lw	$4,0($3)
	#nop
	.set	noreorder
	.set	nomacro
	beql	$4,$0,$L19
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	$31,$7
	move	$4,$16
	.set	macro
	.set	reorder

	move	$7,$18
	addu	$16,$16,-1
$L19:
	li	$2,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	bnel	$16,$2,$L20
	addiu	$2,$17,%lo(a) # low
	.set	macro
	.set	reorder

$L18:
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

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,112,$31		# vars= 0, regs= 14/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,112
	sd	$20,64($sp)
	sd	$19,48($sp)
	move	$20,$4
	sd	$18,32($sp)
	move	$19,$5
	sd	$17,16($sp)
	move	$18,$0
	sd	$31,96($sp)
	move	$17,$0
	sd	$21,80($sp)
	sd	$16,0($sp)
	.set	noreorder
	.set	nomacro
	blez	$19,$L27
	lw	$5,0($20)
	.set	macro
	.set	reorder

	lui	$21,%hi(b) # high
	.p2align 3
$L25:
	sll	$16,$18,2
	addiu	$2,$21,%lo(b) # low
	addu	$2,$16,$2
	addu	$18,$18,1
	lw	$3,0($2)
	#nop
	addu	$17,$17,$3
	.set	noreorder
	.set	nomacro
	jal	$31,$5
	move	$4,$17
	.set	macro
	.set	reorder

	addu	$16,$16,$20
	slt	$2,$18,$19
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L25
	lw	$5,0($16)
	.set	macro
	.set	reorder

$L27:
	addu	$2,$17,$19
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

	.end	f4
