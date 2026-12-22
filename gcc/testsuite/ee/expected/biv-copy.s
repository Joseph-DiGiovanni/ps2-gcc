	.file	1 "biv-copy.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "biv-copy.c"
	.ent	f1
f1:
	.frame	$sp,208,$31		# vars= 128, regs= 10/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,208
	sd	$19,176($sp)
	sd	$17,144($sp)
	move	$19,$4
	sd	$16,128($sp)
	addu	$17,$sp,80
	move	$16,$5
	sd	$18,160($sp)
	move	$5,$17
	sd	$31,192($sp)
	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	init
	move	$18,$0
	.set	macro
	.set	reorder

	sll	$16,$16,2
	addu	$3,$sp,64
	addu	$17,$17,$16
	.p2align 3
$L6:
	lw	$2,0($3)
	addu	$3,$3,8
	addu	$2,$2,$18
	sw	$2,0($17)
	addu	$18,$18,2
	.set	noreorder
	.set	nomacro
	bne	$19,$0,$L6
	nop
	.set	macro
	.set	reorder

	lw	$2,84($sp)
	ld	$31,192($sp)
	ld	$19,176($sp)
	ld	$18,160($sp)
	ld	$17,144($sp)
	ld	$16,128($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,208
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$6,$6,2
	addu	$5,$5,8
	addu	$6,$6,$4
	move	$4,$0
	.p2align 3
$L11:
	lw	$3,0($5)
	addu	$4,$4,2
	addu	$5,$5,8
	slt	$2,$4,$7
	sw	$3,0($6)
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L11
	nop
	.set	macro
	.set	reorder

	j	$31
	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,368,$31		# vars= 320, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,368
	sd	$17,336($sp)
	sd	$16,320($sp)
	move	$17,$4
	addu	$16,$sp,216
	sd	$31,352($sp)
	move	$5,$16
	.set	noreorder
	.set	nomacro
	jal	init
	move	$4,$sp
	.set	macro
	.set	reorder

	sll	$3,$17,2
	addu	$6,$sp,56
	addu	$5,$16,$3
	addu	$4,$sp,48
	move	$16,$0
	.p2align 3
$L16:
	lw	$2,0($4)
	addu	$16,$16,2
	addu	$4,$4,8
	sw	$2,0($5)
	.set	noreorder
	nop
	.set	reorder
	bne	$16,$0,$L16
	addu	$3,$6,$3
	lw	$4,280($sp)
	lw	$2,0($3)
	ld	$31,352($sp)
	ld	$17,336($sp)
	addu	$2,$2,$4
	ld	$16,320($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,368
	.set	macro
	.set	reorder

	.end	f3
