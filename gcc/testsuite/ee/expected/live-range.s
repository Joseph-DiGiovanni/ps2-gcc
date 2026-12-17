	.file	1 "live-range.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	sum
	.file	2 "live-range.c"
	.ent	sum
sum:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$19,48($sp)
	sd	$18,32($sp)
	move	$19,$5
	sd	$17,16($sp)
	move	$18,$6
	sd	$16,0($sp)
	move	$17,$0
	sd	$31,80($sp)
	move	$16,$0
	.set	noreorder
	.set	nomacro
	blez	$19,$L8
	sd	$20,64($sp)
	.set	macro
	.set	reorder

	move	$20,$4
	.p2align 3
$L9:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,1
	lw	$3,0($20)
	slt	$4,$16,$19
	addu	$20,$20,4
	mult	$3,$3,$18
	addu	$3,$3,$2
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L9
	addu	$17,$17,$3
	.set	macro
	.set	reorder

$L8:
	addu	$2,$17,$18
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

	.end	sum
	.p2align 3
	.globl	fill
	.ent	fill
fill:
	.frame	$sp,128,$31		# vars= 0, regs= 16/0, args= 0, extra= 0
	.mask	0x807f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,128
	sd	$20,64($sp)
	sd	$17,16($sp)
	move	$20,$4
	sd	$16,0($sp)
	move	$17,$0
	sd	$31,112($sp)
	move	$16,$5
	sd	$22,96($sp)
	sd	$21,80($sp)
	sd	$19,48($sp)
	.set	noreorder
	.set	nomacro
	blez	$20,$L16
	sd	$18,32($sp)
	.set	macro
	.set	reorder

	lui	$2,%hi(z) # high
	move	$4,$16
	addiu	$19,$2,%lo(z) # low
	.set	noreorder
	.set	nomacro
	jal	litodp
	sll	$18,$16,1
	.set	macro
	.set	reorder

	move	$21,$0
	move	$22,$2
	andi	$16,$17,0x3
	.p2align 3
$L18:
	move	$4,$21
	sll	$16,$16,3
	addu	$17,$17,1
	addu	$16,$16,$19
	.set	noreorder
	.set	nomacro
	jal	litodp
	addu	$21,$21,$18
	.set	macro
	.set	reorder

	li.d	$5,3.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	jal	dpdiv
	move	$4,$2
	.set	macro
	.set	reorder

	move	$4,$2
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$5,$22
	.set	macro
	.set	reorder

	sd	$2,0($16)
	slt	$2,$17,$20
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L18
	andi	$16,$17,0x3
	.set	macro
	.set	reorder

$L16:
	ld	$31,112($sp)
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
	addu	$sp,$sp,128
	.set	macro
	.set	reorder

	.end	fill
	.p2align 3
	.globl	nest
	.ent	nest
nest:
	.frame	$sp,144,$31		# vars= 0, regs= 18/0, args= 0, extra= 0
	.mask	0x80ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	sd	$22,96($sp)
	sd	$19,48($sp)
	move	$22,$5
	sd	$18,32($sp)
	move	$19,$0
	sd	$17,16($sp)
	move	$18,$4
	sd	$31,128($sp)
	move	$17,$0
	sd	$23,112($sp)
	sd	$21,80($sp)
	sd	$20,64($sp)
	.set	noreorder
	.set	nomacro
	blez	$18,$L31
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	lui	$23,%hi(a) # high
	.p2align 3
$L34:
	.set	noreorder
	.set	nomacro
	beq	$22,$0,$L35
	move	$16,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$19
	.set	macro
	.set	reorder

	move	$16,$0
$L35:
	.set	noreorder
	.set	nomacro
	blez	$18,$L32
	addu	$21,$19,1
	.set	macro
	.set	reorder

	addiu	$20,$23,%lo(a) # low
	.p2align 3
$L33:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,1
	lw	$3,0($20)
	slt	$4,$16,$18
	addu	$20,$20,4
	mult	$3,$3,$19
	addu	$3,$3,$2
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L33
	addu	$17,$17,$3
	.set	macro
	.set	reorder

$L32:
	move	$19,$21
	slt	$2,$19,$18
	bne	$2,$0,$L34
$L31:
	move	$2,$17
	ld	$31,128($sp)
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

	.end	nest
	.p2align 3
	.globl	pressure
	.ent	pressure
pressure:
	.frame	$sp,192,$31		# vars= 32, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,192
	move	$6,$5
	sd	$31,176($sp)
	sd	$fp,160($sp)
	sd	$23,144($sp)
	sd	$22,128($sp)
	sd	$21,112($sp)
	sd	$20,96($sp)
	sd	$19,80($sp)
	sd	$18,64($sp)
	sd	$17,48($sp)
	sd	$16,32($sp)
	lw	$16,44($4)
	lw	$2,0($4)
	#nop
	sw	$2,0($sp)
	lw	$3,8($4)
	lw	$17,4($4)
	sw	$3,4($sp)
	lw	$7,12($4)
	#nop
	sw	$7,8($sp)
	lw	$2,16($4)
	#nop
	sw	$2,12($sp)
	lw	$3,24($4)
	lw	$fp,20($4)
	sw	$3,16($sp)
	lw	$7,32($4)
	lw	$23,28($4)
	sw	$7,20($sp)
	lw	$2,36($4)
	#nop
	sw	$2,24($sp)
	lw	$4,40($4)
	.set	noreorder
	.set	nomacro
	blez	$6,$L42
	sw	$4,28($sp)
	.set	macro
	.set	reorder

	move	$19,$6
	mult	$2,$3,$23
	lw	$6,4($sp)
	lw	$3,24($sp)
	mtlo	$6
	#nop
	lw	$7,12($sp)
	lw	$6,8($sp)
	mult1	$5,$3,$4
	lui	$3,%hi(a) # high
	lw	$18,0($sp)
	madd	$4,$6,$7
	addiu	$20,$3,%lo(a) # low
	lw	$7,20($sp)
	addu	$2,$2,$5
	addu	$22,$fp,$7
	addu	$21,$4,$2
	.p2align 3
$L43:
	move	$4,$18
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$19,$19,-1
	.set	macro
	.set	reorder

	addu	$18,$18,$17
	addu	$2,$2,$16
	addu	$2,$2,$22
	addu	$2,$2,$21
	sw	$2,0($20)
	.set	noreorder
	.set	nomacro
	bne	$19,$0,$L43
	addu	$20,$20,4
	.set	macro
	.set	reorder

$L42:
	lw	$3,0($sp)
	lw	$6,4($sp)
	addu	$2,$3,$23
	lw	$4,8($sp)
	addu	$3,$17,$6
	lw	$7,12($sp)
	lw	$6,16($sp)
	addu	$5,$4,$fp
	addu	$2,$2,$5
	ld	$31,176($sp)
	addu	$4,$7,$6
	ld	$fp,160($sp)
	addu	$3,$3,$4
	lw	$7,20($sp)
	addu	$2,$2,$3
	lw	$4,28($sp)
	lw	$3,24($sp)
	addu	$2,$2,$7
	ld	$23,144($sp)
	addu	$2,$2,$3
	ld	$22,128($sp)
	addu	$2,$2,$4
	ld	$21,112($sp)
	addu	$2,$2,$16
	ld	$20,96($sp)
	ld	$19,80($sp)
	ld	$18,64($sp)
	ld	$17,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,192
	.set	macro
	.set	reorder

	.end	pressure

	.comm	a,256,8

	.comm	z,32,8
