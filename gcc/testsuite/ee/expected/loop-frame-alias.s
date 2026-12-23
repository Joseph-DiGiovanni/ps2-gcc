	.file	1 "loop-frame-alias.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.text
	.ent	f1
f1:
	.frame	$sp,96,$31		# vars= 64, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$18,80($sp)
	move	$18,$4
	sd	$16,64($sp)
	sd	$17,72($sp)
	sd	$31,88($sp)
	lw	$9,4($18)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$9,$0,$L19
	move	$8,$0
	.set	macro
	.set	reorder

	lw	$6,0($9)
	.p2align 3,,7
$L33:
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L27
	sll	$2,$8,2
	.set	macro
	.set	reorder

	li	$10,1			# 0x1
	addu	$7,$2,$sp
	lw	$2,4($6)
	.p2align 3,,7
$L32:
	move	$16,$0
	slt	$3,$16,$8
	xor	$2,$2,$18
	sltu	$2,$0,$2
	subu	$2,$10,$2
	sll	$2,$2,2
	addu	$2,$6,$2
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L29
	lw	$5,4($2)
	.set	macro
	.set	reorder

	lw	$2,0($sp)
	#nop
	beq	$5,$2,$L12
	move	$4,$sp
	addu	$16,$16,1
	.p2align 3,,7
$L30:
	slt	$3,$16,$8
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L29
	addu	$4,$4,4
	.set	macro
	.set	reorder

	lw	$2,0($4)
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
	.set	nomacro
	bnel	$5,$2,$L30
	addu	$16,$16,1
	.set	macro
	.set	reorder

$L12:
	.set	noreorder
	.set	nomacro
	bnel	$3,$0,$L31
	lw	$6,12($6)
	.set	macro
	.set	reorder

$L29:
	addu	$8,$8,1
	sw	$5,0($7)
	sltu	$2,$8,16
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L19
	addu	$7,$7,4
	.set	macro
	.set	reorder

	lw	$6,12($6)
$L31:
	.set	noreorder
	.set	nomacro
	bnel	$6,$0,$L32
	lw	$2,4($6)
	.set	macro
	.set	reorder

$L27:
	lw	$9,4($9)
	#nop
	.set	noreorder
	.set	nomacro
	bnel	$9,$0,$L33
	lw	$6,0($9)
	.set	macro
	.set	reorder

$L19:
	.set	noreorder
	.set	nomacro
	blez	$8,$L34
	ld	$16,64($sp)
	.set	macro
	.set	reorder

	#nop
	move	$16,$8
	move	$17,$sp
	lw	$2,0($17)
	.p2align 3,,7
$L35:
	addu	$17,$17,4
	addu	$16,$16,-1
	move	$4,$18
	sw	$2,8($18)
	.set	noreorder
	.set	nomacro
	jal	g
	li	$5,5			# 0x5
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$16,$0,$L35
	lw	$2,0($17)
	.set	macro
	.set	reorder

	ld	$16,64($sp)
$L34:
	ld	$17,72($sp)
	ld	$18,80($sp)
	ld	$31,88($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f1
