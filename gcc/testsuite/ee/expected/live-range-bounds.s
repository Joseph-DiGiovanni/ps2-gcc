	.file	1 "live-range-bounds.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "live-range-bounds.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$5,4($4)
	move	$6,$0
	lw	$4,0($4)
	lui	$7,%hi(gi) # high
	sw	$6,%lo(gi)($7)
	.p2align 3
$L18:
	li	$3,5			# 0x5
	.p2align 3
$L14:
	addu	$6,$3,3
	andi	$2,$5,0x10
	move	$3,$5
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$0,$L14
	addu	$6,$6,1
	slt	$2,$6,7
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L18
	sw	$6,%lo(gi)($7)
	.set	macro
	.set	reorder

	lh	$2,8($4)
	xor	$6,$6,$5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$6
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
	sd	$18,32($sp)
	sd	$17,16($sp)
	move	$18,$6
	sd	$19,48($sp)
	move	$17,$5
	sd	$31,64($sp)
	move	$19,$4
	slt	$2,$17,$18
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L21
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$18
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L44
	ld	$31,64($sp)
	.set	macro
	.set	reorder

$L21:
	.set	noreorder
	.set	nomacro
	bne	$18,$0,$L44
	ld	$31,64($sp)
	.set	macro
	.set	reorder

	.p2align 3
$L27:
	.set	noreorder
	.set	nomacro
	bne	$18,$0,$L42
	addu	$16,$18,1
	.set	macro
	.set	reorder

	li	$16,1			# 0x1
	.p2align 3
$L32:
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$18
	.set	macro
	.set	reorder

	bne	$2,$0,$L32
	.set	noreorder
	.set	nomacro
	b	$L43
	move	$18,$16
	.set	macro
	.set	reorder

	.p2align 2
$L42:
	move	$18,$16
$L43:
	slt	$2,$18,6
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L27
	move	$16,$17
	.set	macro
	.set	reorder

	move	$17,$19
	.p2align 3
$L39:
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$16
	.set	macro
	.set	reorder

	lw	$3,4($17)
	#nop
	slt	$3,$16,$3
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L39
	ld	$31,64($sp)
	.set	macro
	.set	reorder

$L44:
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
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,5			# 0x5
	.set	noreorder
	.set	nomacro
	beq	$5,$2,$L53
	lw	$4,0($4)
	.set	macro
	.set	reorder

	li	$2,9			# 0x9
	.set	noreorder
	.set	nomacro
	beql	$5,$2,$L62
	sw	$5,4($4)
	.set	macro
	.set	reorder

	li	$2,11			# 0xb
	bne	$6,$2,$L63
	j	en
	.p2align 3
$L53:
	sw	$5,4($4)
$L62:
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
	b	$L53
	.p2align 2
$L63:
	j	$31
	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,80,$31		# vars= 0, regs= 10/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	lui	$2,%hi(gi) # high
	sd	$19,48($sp)
	sd	$16,0($sp)
	sd	$18,32($sp)
	move	$16,$4
	sd	$17,16($sp)
	move	$18,$5
	sd	$31,64($sp)
	move	$17,$6
	lw	$19,%lo(gi)($2)
	.p2align 3
$L70:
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
	beq	$4,$0,$L70
	.set	noreorder
	.set	nomacro
	jal	en
	move	$16,$4
	.set	macro
	.set	reorder

	move	$2,$19
	move	$6,$17
	move	$5,$18
	move	$4,$16
	lui	$3,%hi(v) # high
	.p2align 3
$L78:
	.set	noreorder
	nop
	.set	reorder
$L81:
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
$L80:
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L81
	nop
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$2,$6,$L78
	#.set	volatile
	sw	$5,%lo(v)($3)
	#.set	novolatile
	.set	macro
	.set	reorder

	b	$L80
	.end	f4
