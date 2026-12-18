	.file	1 "madd-frame-address.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "madd-frame-address.c"
	.ent	f1
f1:
	.frame	$sp,640,$31		# vars= 512, regs= 16/0, args= 0, extra= 0
	.mask	0x807f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,640
	sd	$20,576($sp)
	move	$20,$4
	sd	$22,608($sp)
	sd	$19,560($sp)
	addu	$4,$sp,432
	sd	$16,512($sp)
	move	$19,$4
	sd	$21,592($sp)
	move	$16,$5
	sd	$18,544($sp)
	move	$22,$6
	sd	$31,624($sp)
	lui	$21,%hi(gt) # high
	.set	noreorder
	.set	nomacro
	jal	g
	sd	$17,528($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L11
	addu	$18,$sp,192
	.set	macro
	.set	reorder

	.p2align 3
$L13:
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
	.set	noreorder
	nop
	.set	reorder
	bne	$16,$0,$L13
	.p2align 3
$L11:
	addu	$5,$16,4
$L15:
	li	$17,20			# 0x14
	mult	$3,$5,$17
	addiu	$4,$21,%lo(gt) # low
	sll	$2,$16,2
	addu	$2,$2,$4
	move	$4,$18
	addu	$5,$3,$19
	lw	$3,0($2)
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$3,4($5)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$20,$0,$L15
	addu	$5,$16,4
	.set	macro
	.set	reorder

	mult	$3,$16,$17
	addu	$2,$3,$19
	lw	$3,0($2)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L12
	move	$4,$18
	.set	macro
	.set	reorder

	move	$5,$19
	.set	noreorder
	.set	nomacro
	jal	g
	move	$6,$4
	.set	macro
	.set	reorder

$L12:
	move	$3,$0
	ld	$31,624($sp)
	sll	$3,$3,2
	ld	$21,592($sp)
	addu	$3,$22,$3
	ld	$20,576($sp)
	lw	$2,40($3)
	ld	$22,608($sp)
	ld	$19,560($sp)
	ld	$18,544($sp)
	ld	$17,528($sp)
	ld	$16,512($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,640
	.set	macro
	.set	reorder

	.end	f1
