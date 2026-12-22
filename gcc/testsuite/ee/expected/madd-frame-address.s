	.file	1 "madd-frame-address.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "madd-frame-address.c"
	.ent	f1
f1:
	.frame	$sp,688,$31		# vars= 528, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,688
	sd	$22,624($sp)
	sd	$17,544($sp)
	addu	$22,$sp,432
	sd	$16,528($sp)
	move	$17,$5
	sw	$4,512($sp)
	move	$16,$6
	sd	$31,672($sp)
	move	$4,$22
	sd	$fp,656($sp)
	sd	$23,640($sp)
	sd	$21,608($sp)
	sd	$20,592($sp)
	sd	$19,576($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	sd	$18,560($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$17,$0,$L13
	addu	$21,$16,40
	.set	macro
	.set	reorder

	addu	$19,$17,4
	lui	$fp,%hi(gt) # high
	sll	$16,$17,2
	addu	$18,$sp,192
	move	$23,$0
	.p2align 3
$L6:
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
	bne	$17,$0,$L6
	.set	noreorder
	.set	nomacro
	b	$L14
	li	$20,20			# 0x14
	.set	macro
	.set	reorder

	.p2align 3
$L13:
	li	$19,4			# 0x4
	lui	$fp,%hi(gt) # high
	move	$16,$0
	addu	$18,$sp,192
	move	$23,$0
	li	$20,20			# 0x14
$L14:
	addiu	$2,$fp,%lo(gt) # low
	mult	$3,$19,$20
	addu	$2,$16,$2
	move	$4,$18
	addu	$3,$3,$sp
	addu	$3,$3,432
	move	$5,$3
	lw	$3,0($2)
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$3,4($5)
	.set	macro
	.set	reorder

	lw	$2,512($sp)
	#nop
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L14
	li	$20,20			# 0x14
	.set	macro
	.set	reorder

	mult	$3,$17,$20
	sll	$2,$23,2
	addu	$2,$2,$3
	addu	$2,$2,$sp
	addu	$2,$2,432
	lw	$3,0($2)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L12
	move	$4,$18
	.set	macro
	.set	reorder

	move	$5,$22
	.set	noreorder
	.set	nomacro
	jal	g
	move	$6,$4
	.set	macro
	.set	reorder

$L12:
	addu	$3,$21,0
	ld	$31,672($sp)
	lw	$2,0($3)
	ld	$fp,656($sp)
	ld	$23,640($sp)
	ld	$22,624($sp)
	ld	$21,608($sp)
	ld	$20,592($sp)
	ld	$19,576($sp)
	ld	$18,560($sp)
	ld	$17,544($sp)
	ld	$16,528($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,688
	.set	macro
	.set	reorder

	.end	f1
