	.file	1 "split-edge-jump.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "split-edge-jump.c"
	.ent	f1
f1:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L4
	sd	$31,16($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L9
	ld	$31,16($sp)
	.set	macro
	.set	reorder

$L4:
	.set	noreorder
	.set	nomacro
	jal	init
	move	$4,$sp
	.set	macro
	.set	reorder

	lw	$2,0($sp)
	lw	$4,4($sp)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$2,$4,$L8
	subu	$4,$4,$2
	.set	macro
	.set	reorder

	move	$4,$0
$L8:
	jal	use
	ld	$31,16($sp)
$L9:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,48,$31		# vars= 16, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$31,32($sp)
	sd	$16,16($sp)
	move	$16,$4
	.set	noreorder
	.set	nomacro
	jal	init
	move	$4,$sp
	.set	macro
	.set	reorder

	lw	$2,0($sp)
	lw	$4,4($sp)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$2,$4,$L14
	subu	$4,$4,$2
	.set	macro
	.set	reorder

	move	$4,$0
$L14:
	jal	use
	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L20
	ld	$31,32($sp)
	.set	macro
	.set	reorder

	.p2align 3
$L17:
	.set	noreorder
	.set	nomacro
	jal	use
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$16,$0,$L17
	ld	$31,32($sp)
	.set	macro
	.set	reorder

$L20:
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L22
	sd	$31,16($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L27
	ld	$31,16($sp)
	.set	macro
	.set	reorder

	#nop
	.set	noreorder
	.set	nomacro
	jal	init
	move	$4,$sp
	.set	macro
	.set	reorder

	lw	$2,0($sp)
	lw	$4,4($sp)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$2,$4,$L26
	subu	$4,$4,$2
	.set	macro
	.set	reorder

	move	$4,$0
$L26:
	jal	use
$L22:
	ld	$31,16($sp)
$L27:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f3
