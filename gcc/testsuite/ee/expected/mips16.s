	.file	1 "mips16.i"
	.set	mips16
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	d1
	.file	2 "mips16.c"
	.ent	d1
d1:
	.frame	$17,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x00020000,-16
	.fmask	0x00000000,0
	div	$0,$4,$5
	addu	$sp,$sp,-16
	sd	$17,0($sp)
	li	$2,0
	.set	noreorder
	bne	$5,$2,1f
	nop
	break	7
1:
	.set	reorder
	move	$17,$sp
	mflo	$2
	#nop
	#nop
	move	$sp,$17
	ld	$17,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	d1
	.p2align 3
	.globl	d2
	.ent	d2
d2:
	.frame	$17,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x00020000,-16
	.fmask	0x00000000,0
	divu	$0,$4,$5
	addu	$sp,$sp,-16
	sd	$17,0($sp)
	li	$2,0
	.set	noreorder
	bne	$5,$2,1f
	nop
	break	7
1:
	.set	reorder
	move	$17,$sp
	.set	noreorder
	bne	$5,$2,1f
	nop
	break	7
1:
	.set	reorder
	mflo	$3
	#nop
	#nop
	mfhi	$4
	#nop
	#nop
	addu	$2,$3,$4
	move	$sp,$17
	ld	$17,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	d2
	.p2align 3
	.globl	d3
	.ent	d3
d3:
	.frame	$17,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x00020000,-16
	.fmask	0x00000000,0
	li	$2,3
	addu	$sp,$sp,-16
	div	$0,$4,$2
	sd	$17,0($sp)
	li	$5,0
	move	$17,$sp
	.set	noreorder
	bne	$2,$5,1f
	nop
	break	7
1:
	.set	reorder
	li	$2,10
	mflo	$3
	#nop
	#nop
	div	$0,$4,$2
	move	$24,$3
	li	$3,0
	move	$6,$24
	.set	noreorder
	bne	$2,$3,1f
	nop
	break	7
1:
	.set	reorder
	mfhi	$3
	#nop
	#nop
	div	$0,$4,$5
	addu	$2,$6,$3
	li	$6,0
	li	$3,0
	.set	noreorder
	bne	$6,$3,1f
	nop
	break	7
1:
	.set	reorder
	mflo	$3
	#nop
	#nop
	addu	$2,$3
	move	$sp,$17
	ld	$17,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	d3
	.p2align 3
	.globl	d4
	.ent	d4
d4:
	.frame	$17,80,$31		# vars= 32, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	addu	$sp,$sp,-80
	sd	$17,48($sp)
	move	$17,$sp
	sd	$16,32($sp)
	sd	$31,64($sp)
	sd	$4,16($17)
	.set	noreorder
	.set	nomacro
	jal	__divdi3
	sd	$5,0($17)
	.set	macro
	.set	reorder

	ld	$4,16($17)
	move	$16,$2
	.set	noreorder
	.set	nomacro
	jal	__moddi3
	ld	$5,0($17)
	.set	macro
	.set	reorder

	daddu	$16,$2
	move	$2,$16
	move	$sp,$17
	ld	$7,64($sp)
	ld	$17,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$7
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	d4
	.p2align 3
	.globl	d5
	.ent	d5
d5:
	.frame	$17,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80020000,-16
	.fmask	0x00000000,0
	addu	$sp,$sp,-32
	move	$6,$4
	sd	$17,0($sp)
	li	$4,0
	sd	$31,16($sp)
	move	$17,$sp
	li	$3,0
	slt	$4,$5
	bteqz	$L12
	li	$7,0
$L10:
	sll	$2,$3,2
	addu	$2,$6
	addu	$3,1
	lw	$2,0($2)
	.set	noreorder
	bne	$3,$7,1f
	nop
	break	7
1:
	.set	reorder
	slt	$3,$5
	div	$0,$2,$3
	mflo	$2
	#nop
	#nop
	addu	$4,$2
	btnez	$L10
$L12:
	div	$0,$4,$5
	li	$2,0
	.set	noreorder
	bne	$5,$2,1f
	nop
	break	7
1:
	.set	reorder
	mfhi	$5
	#nop
	jal	g
	move	$sp,$17
	ld	$7,16($sp)
	ld	$17,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$7
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	d5
	.p2align 3
	.globl	l1
	.ent	l1
l1:
	.frame	$17,80,$31		# vars= 32, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	addu	$sp,$sp,-80
	li	$3,0
	sd	$17,48($sp)
	sd	$16,32($sp)
	move	$17,$sp
	sd	$31,64($sp)
	li	$16,0
	sw	$4,16($17)
	slt	$3,$4
	bteqz	$L19
$L17:
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	g1
	sq $3,0($17)
	.set	macro
	.set	reorder

	addu	$16,1
	lq $3,0($17)
	addu	$3,$2
	lw	$2,16($17)
	#nop
	slt	$16,$2
	btnez	$L17
$L19:
	move	$2,$3
	move	$sp,$17
	ld	$7,64($sp)
	ld	$17,48($sp)
	ld	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$7
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	l1
	.p2align 3
	.globl	l2
	.ent	l2
l2:
	.frame	$17,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	addu	$sp,$sp,-48
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$sp
	sd	$31,32($sp)
	move	$16,$4
	beqz	$16,$L21
	.set	noreorder
	.set	nomacro
	jal	g1
	li	$4,1
	.set	macro
	.set	reorder

	b	$L23
	.p2align 2
$L21:
	.set	noreorder
	.set	nomacro
	jal	g1
	li	$4,2
	.set	macro
	.set	reorder

	b	$L23
	.p2align 2
$L26:
	addu	$16,1
$L23:
	.set	noreorder
	.set	nomacro
	jal	g1
	move	$4,$16
	.set	macro
	.set	reorder

	beqz	$2,$L24
	.set	noreorder
	.set	nomacro
	jal	g1
	li	$4,3
	.set	macro
	.set	reorder

	beqz	$2,$L26
$L24:
	move	$2,$16
	move	$sp,$17
	ld	$7,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$7
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	l2
	.p2align 3
	.globl	l3
	.ent	l3
l3:
	.frame	$17,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x00020000,-16
	.fmask	0x00000000,0
	addu	$sp,$sp,-16
	sltu	$4,6
	sd	$17,0($sp)
	move	$17,$sp
	bteqz	$L29
	la	$2,$L36
	sll	$3,$4,1
	addu	$3,$2
	lh	$3,0($3)
	#nop
	addu	$3,$2
	j	$3
	.rdata
	.align	4
	.text
$L36:
	.half	$L30-$L36
	.half	$L31-$L36
	.half	$L32-$L36
	.half	$L33-$L36
	.half	$L34-$L36
	.half	$L35-$L36
	.p2align 2
$L29:
	li	$2,0
	move	$sp,$17
	ld	$17,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	l3
