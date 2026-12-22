	.file	1 "frame-invariant-move.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "frame-invariant-move.c"
	.ent	f
f:
	.frame	$fp,224,$31		# vars= 64, regs= 20/0, args= 0, extra= 0
	.mask	0xc0ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,224
	sd	$fp,192($sp)
	move	$fp,$sp
	sd	$23,176($sp)
	sd	$22,160($sp)
	move	$5,$fp
	sd	$21,144($sp)
	move	$23,$0
	sd	$20,128($sp)
	li	$21,1			# 0x1
	sd	$19,112($sp)
	li	$20,2			# 0x2
	sd	$18,96($sp)
	li	$22,3			# 0x3
	sd	$17,80($sp)
	move	$18,$0
	sd	$16,64($sp)
	addu	$17,$fp,16
	sd	$31,208($sp)
	li	$19,4			# 0x4
	sw	$4,48($fp)
	sw	$0,52($fp)
	.set	noreorder
	.set	nomacro
	jal	end
	move	$4,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L3
	addu	$16,$fp,32
	.set	macro
	.set	reorder

	.p2align 3
$L5:
	.set	noreorder
	.set	nomacro
	jal	end
	move	$5,$fp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	k
	move	$4,$21
	.set	macro
	.set	reorder

	addu	$18,$18,$2
	.set	noreorder
	.set	nomacro
	jal	k
	move	$4,$20
	.set	macro
	.set	reorder

	addu	$23,$23,$2
	.set	noreorder
	.set	nomacro
	jal	k
	move	$4,$22
	.set	macro
	.set	reorder

	move	$4,$19
	.set	noreorder
	.set	nomacro
	jal	k
	xor	$21,$21,$2
	.set	macro
	.set	reorder

	move	$4,$18
	.set	noreorder
	.set	nomacro
	jal	k
	addu	$20,$20,$2
	.set	macro
	.set	reorder

	lw	$3,48($fp)
	subu	$22,$22,$2
	move	$4,$23
	.set	noreorder
	.set	nomacro
	jal	k
	xor	$18,$18,$3
	.set	macro
	.set	reorder

	lw	$3,52($fp)
	move	$4,$16
	move	$5,$17
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	jal	end
	addu	$19,$19,$2
	.set	macro
	.set	reorder

	lw	$2,52($fp)
	move	$4,$fp
	move	$5,$16
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	jal	ne
	sw	$2,52($fp)
	.set	macro
	.set	reorder

	move	$4,$fp
	.set	noreorder
	.set	nomacro
	jal	end
	move	$5,$17
	.set	macro
	.set	reorder

	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	ne
	move	$5,$fp
	.set	macro
	.set	reorder

$L3:
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	ne
	move	$5,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L5
	addu	$4,$fp,16
	.set	macro
	.set	reorder

	addu	$2,$18,$19
	addu	$3,$20,$21
	addu	$2,$2,$3
	addu	$4,$23,$22
	addu	$2,$2,$4
	move	$sp,$fp
	ld	$31,208($sp)
	ld	$fp,192($sp)
	ld	$23,176($sp)
	ld	$22,160($sp)
	ld	$21,144($sp)
	ld	$20,128($sp)
	ld	$19,112($sp)
	ld	$18,96($sp)
	ld	$17,80($sp)
	ld	$16,64($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,224
	.set	macro
	.set	reorder

	.end	f
