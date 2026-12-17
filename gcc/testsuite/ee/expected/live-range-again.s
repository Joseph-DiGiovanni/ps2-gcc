	.file	1 "live-range-again.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "live-range-again.c"
	.ent	f1
f1:
	.frame	$sp,96,$31		# vars= 16, regs= 10/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	sll	$4,$4,24
	subu	$sp,$sp,96
	sra	$4,$4,24
	sd	$18,48($sp)
	or	$5,$5,$4
	move	$6,$4
	sll	$5,$5,16
	sd	$31,80($sp)
	sd	$19,64($sp)
	slt	$2,$2,3
	sd	$17,32($sp)
	move	$18,$6
	sd	$16,16($sp)
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L22
	sra	$5,$5,16
	.set	macro
	.set	reorder

	lui	$2,%hi(gp) # high
	li	$19,-4			# 0xfffffffffffffffc
	lw	$16,%lo(gp)($2)
	.p2align 3
$L6:
	l.s	$f12,0($16)
	mtc1	$18,$f0
	cvt.s.w	$f0,$f0
	add.s	$f12,$f12,$f12
	.set	noreorder
	.set	nomacro
	jal	fptosi
	mul.s	$f12,$f12,$f0
	.set	macro
	.set	reorder

	lw	$3,4($16)
	andi	$2,$2,0x3
	and	$3,$3,$19
	or	$3,$3,$2
	.set	noreorder
	.set	nomacro
	b	$L6
	sw	$3,4($16)
	.set	macro
	.set	reorder

	.p2align 3
$L22:
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L26
	ld	$31,80($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L26
	move	$5,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(gi) # high
	lui	$3,%hi(ga) # high
	lw	$4,%lo(gi)($2)
	addiu	$7,$3,%lo(ga) # low
	.p2align 3
$L25:
	sll	$2,$5,2
	addu	$2,$2,$7
	li	$5,2			# 0x2
	sltu	$3,$5,$6
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L25
	sw	$4,0($2)
	.set	macro
	.set	reorder

	ld	$31,80($sp)
$L26:
	ld	$19,64($sp)
	ld	$18,48($sp)
	ld	$17,32($sp)
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f1
