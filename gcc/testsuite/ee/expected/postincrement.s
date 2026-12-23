	.file	1 "postincrement.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	a1
	.text
	.ent	a1
a1:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$2,$4
	sd	$31,8($sp)
	sd	$16,0($sp)
	lw	$4,4($2)
	.set	noreorder
	.set	nomacro
	jal	g
	lw	$16,0($2)
	.set	macro
	.set	reorder

	#nop
	addu	$2,$16,$2
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a1
	.align	2
	.p2align 3,,7
	.globl	a2
	.text
	.ent	a2
a2:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	move	$16,$4
	sd	$31,8($sp)
	move	$2,$16
	addu	$16,$16,4
	.set	noreorder
	.set	nomacro
	jal	g
	lw	$4,0($2)
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,8($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a2
	.align	2
	.p2align 3,,7
	.globl	a3
	.text
	.ent	a3
a3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	addu	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	mult	$2,$2,$4
	.set	macro
	.set	reorder

	.end	a3
	.align	2
	.p2align 3,,7
	.globl	a4
	.text
	.ent	a4
a4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$6,$0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L10
	addu	$3,$5,-1
	.set	macro
	.set	reorder

	li	$5,-1			# 0xffffffffffffffff
	.p2align 3,,7
$L8:
	lw	$2,0($4)
	addu	$4,$4,4
	addu	$3,$3,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$3,$5,$L8
	addu	$6,$6,$2
	.set	macro
	.set	reorder

$L10:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	a4
	.align	2
	.p2align 3,,7
	.globl	a5
	.text
	.ent	a5
a5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3,,7
$L14:
	lbu	$2,0($5)
	addu	$5,$5,1
	sll	$3,$2,24
	sb	$2,0($4)
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L14
	addu	$4,$4,1
	.set	macro
	.set	reorder

	j	$31
	.end	a5
	.align	2
	.p2align 3,,7
	.globl	a6
	.text
	.ent	a6
a6:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	move	$16,$4
	sd	$31,8($sp)
	lw	$4,0($16)
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$16,$16,4
	.set	macro
	.set	reorder

	lw	$3,0($16)
	ld	$31,8($sp)
	ld	$16,0($sp)
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a6
	.align	2
	.p2align 3,,7
	.globl	a7
	.text
	.ent	a7
a7:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$16,$4,1
	.set	macro
	.set	reorder

	addu	$2,$2,$16
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	a7
	.align	2
	.p2align 3,,7
	.globl	a8
	.text
	.ent	a8
a8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$5,$4
	li	$4,3			# 0x3
	lw	$3,0($5)
	addu	$5,$5,4
	.set	noreorder
	.set	nomacro
	bne	$3,$4,$L19
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$2,0($5)
$L19:
	j	$31
	.end	a8
	.align	2
	.p2align 3,,7
	.globl	a9
	.text
	.ent	a9
a9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$3,0($4)
	#nop
	lw	$2,0($3)
	addu	$3,$3,4
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$3,0($4)
	.set	macro
	.set	reorder

	.end	a9
	.align	2
	.p2align 3,,7
	.globl	b1
	.text
	.ent	b1
b1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$6,$4,4
	lw	$5,0($4)
	lw	$3,0($6)
	#nop
	lw	$2,0($3)
	addu	$3,$3,4
	sw	$3,0($6)
	addu	$2,$2,$5
	addu	$5,$5,1
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$5,0($4)
	.set	macro
	.set	reorder

	.end	b1
	.align	2
	.p2align 3,,7
	.globl	b2
	.text
	.ent	b2
b2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$3,$4,2
	addu	$2,$4,1
	addu	$3,$3,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$4,0($3)
	.set	macro
	.set	reorder

	.end	b2
	.align	2
	.p2align 3,,7
	.globl	b3
	.text
	.ent	b3
b3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	li	$4,5			# 0x5
	sll	$3,$2,2
	addu	$2,$2,-1
	addu	$3,$3,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$4,0($3)
	.set	macro
	.set	reorder

	.end	b3
	.align	2
	.p2align 3,,7
	.globl	b4
	.text
	.ent	b4
b4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$2,$4,16
	sra	$3,$2,14
	la $2,65536($2)
	sra	$2,$2,16
	addu	$3,$3,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,0($3)
	.set	macro
	.set	reorder

	.end	b4
	.align	2
	.p2align 3,,7
	.globl	b5
	.text
	.ent	b5
b5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L32
	addu	$2,$5,-1
	.set	macro
	.set	reorder

	li	$3,-1			# 0xffffffffffffffff
	.p2align 3,,7
$L29:
	addu	$2,$2,-1
	sw	$0,0($4)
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
	bne	$2,$3,$L29
	addu	$4,$4,4
	.set	macro
	.set	reorder

$L32:
	j	$31
	.end	b5
	.align	2
	.p2align 3,,7
	.globl	b6
	.text
	.ent	b6
b6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,4($4)
	.set	macro
	.set	reorder

	.end	b6
