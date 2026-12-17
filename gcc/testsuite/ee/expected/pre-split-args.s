	.file	1 "pre-split-args.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "pre-split-args.c"
	.ent	f1
f1:
	.frame	$sp,112,$31		# vars= 0, regs= 14/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,112
	lui	$2,%hi(gp) # high
	lw	$3,%lo(gp)($2)
	sd	$21,80($sp)
	lui	$2,%hi(ga) # high
	sd	$20,64($sp)
	addiu	$2,$2,%lo(ga) # low
	sd	$19,48($sp)
	lui	$20,%hi(gi) # high
	sd	$18,32($sp)
	move	$19,$5
	sd	$17,16($sp)
	move	$18,$4
	sd	$16,0($sp)
	lui	$17,%hi(gf) # high
	sd	$31,96($sp)
	sll	$16,$18,2
	l.s	$f0,%lo(gf)($17)
	addu	$16,$16,$2
	l.s	$f12,4($3)
	ori	$21,$19,0x1
	.set	noreorder
	.set	nomacro
	jal	fptosi
	mul.s	$f12,$f12,$f0
	.set	macro
	.set	reorder

	lw	$3,%lo(gi)($20)
	sw	$2,0($16)
	slt	$18,$18,$3
	.p2align 3
$L6:
	bne	$18,$0,$L6
	.set	noreorder
	.set	nomacro
	jal	fptosi
	l.s	$f12,%lo(gf)($17)
	.set	macro
	.set	reorder

	move	$4,$2
	lw	$2,%lo(gi)($20)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L8
	lui	$3,%hi(gs+8) # high
	.set	macro
	.set	reorder

	lw	$2,%lo(gs+8)($3)
	#nop
	mult	$2,$4,$2
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L9
	move	$2,$21
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L15
	ld	$31,96($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L8:
	mult	$2,$19,$4
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L14
	move	$2,$21
	.set	macro
	.set	reorder

$L9:
	.set	noreorder
	.set	nomacro
	bne	$19,$0,$L14
	move	$2,$21
	.set	macro
	.set	reorder

	li.d	$3,2.50000000000000000000e-1
	lui	$2,%hi(gd) # high
	sd	$3,%lo(gd)($2)
	move	$2,$21
$L14:
	ld	$31,96($sp)
$L15:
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

	.end	f1
