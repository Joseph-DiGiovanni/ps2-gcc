	.file	1 "madd-subreg.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	a1
	.text
	.ent	a1
a1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$7,0($7)
	lhu	$8,0($6)
$L6:
	mult	$3,$4,$5
	andi	$2,$8,0xffff
	addu	$2,$2,$3
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$7,$0,$L6
	move	$8,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,0($6)
	.set	macro
	.set	reorder

	.end	a1
	.align	2
	.globl	a2
	.text
	.ent	a2
a2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$7,0($7)
	lhu	$3,0($6)
$L11:
	mult	$8,$4,$5
	addu	$2,$8,$3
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
	bne	$7,$0,$L11
	andi	$3,$2,0xffff
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,0($6)
	.set	macro
	.set	reorder

	.end	a2
	.align	2
	.globl	a3
	.text
	.ent	a3
a3:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x801f0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$19,24($sp)
	move	$19,$6
	sd	$17,8($sp)
	sd	$16,0($sp)
	sd	$31,40($sp)
	lhu	$17,0($19)
	sd	$18,16($sp)
	move	$18,$5
	sd	$20,32($sp)
	move	$20,$4
	mult	$2,$20,$18
$L17:
	addu	$16,$2,$17
	.set	noreorder
	.set	nomacro
	jal	k
	andi	$17,$16,0xffff
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L17
	mult	$2,$20,$18
	.set	macro
	.set	reorder

	sh	$16,0($19)
	ld	$17,8($sp)
	ld	$16,0($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$31,40($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	a3
	.align	2
	.globl	a4
	.text
	.ent	a4
a4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$7,0($7)
	lw	$3,0($6)
$L22:
	mult	$8,$4,$5
	addu	$2,$8,$3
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
	bne	$7,$0,$L22
	move	$3,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,0($6)
	.set	macro
	.set	reorder

	.end	a4
	.align	2
	.globl	a5
	.text
	.ent	a5
a5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$7,0($7)
	lw	$3,0($6)
$L27:
	mult	$8,$4,$5
	addu	$2,$8,$3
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
	bne	$7,$0,$L27
	addu	$3,$2,1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,0($6)
	.set	macro
	.set	reorder

	.end	a5
	.align	2
	.globl	a6
	.text
	.ent	a6
a6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$7,0($7)
	lw	$2,0($6)
$L32:
	mult	$3,$4,$5
	addu	$2,$3,$2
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
	bne	$7,$0,$L32
	addu	$2,$2,1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,0($6)
	.set	macro
	.set	reorder

	.end	a6
	.align	2
	.globl	a7
	.text
	.ent	a7
a7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$7,0($7)
	lhu	$2,0($6)
$L37:
	mult	$3,$4,$5
	addu	$2,$3,$2
	addu	$2,$2,1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$7,$0,$L37
	andi	$2,$2,0xffff
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,0($6)
	.set	macro
	.set	reorder

	.end	a7
	.align	2
	.globl	a8
	.text
	.ent	a8
a8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$7,0($7)
	lhu	$2,0($6)
$L42:
	mult	$8,$4,$5
	addu	$3,$8,$2
	addu	$2,$3,1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$7,$0,$L42
	andi	$2,$2,0xffff
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sh	$3,0($6)
	.set	macro
	.set	reorder

	.end	a8
	.align	2
	.globl	a9
	.text
	.ent	a9
a9:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x801f0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,0($sp)
	move	$16,$8
	sd	$17,8($sp)
	move	$17,$5
	sd	$18,16($sp)
	move	$18,$4
	sd	$19,24($sp)
	andi	$19,$6,0xffff
	sd	$20,32($sp)
	sd	$31,40($sp)
	.set	noreorder
	.set	nomacro
	jal	k
	move	$20,$7
	.set	macro
	.set	reorder

	lhu	$3,g
	xori	$2,$2,0x0
	lw	$4,0($16)
	movn	$19,$3,$2
	mult	$2,$18,$17
	addu	$16,$2,$19
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L45
	andi	$19,$16,0xffff
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	k
	move	$4,$19
	.set	macro
	.set	reorder

$L45:
	sw	$16,0($20)
	ld	$17,8($sp)
	ld	$16,0($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$31,40($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	a9
	.align	2
	.globl	b1
	.text
	.ent	b1
b1:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x801f0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,0($sp)
	move	$16,$8
	sd	$17,8($sp)
	move	$17,$5
	sd	$18,16($sp)
	move	$18,$4
	sd	$19,24($sp)
	andi	$19,$6,0x00ff
	sd	$20,32($sp)
	sd	$31,40($sp)
	.set	noreorder
	.set	nomacro
	jal	k
	move	$20,$7
	.set	macro
	.set	reorder

	lbu	$3,g
	xori	$2,$2,0x0
	lw	$4,0($16)
	movn	$19,$3,$2
	mult	$2,$18,$17
	addu	$16,$2,$19
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L48
	andi	$19,$16,0x00ff
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	k
	move	$4,$19
	.set	macro
	.set	reorder

$L48:
	sw	$16,0($20)
	ld	$17,8($sp)
	ld	$16,0($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$31,40($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	b1
	.align	2
	.globl	b2
	.text
	.ent	b2
b2:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x801f0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,8($sp)
	move	$17,$4
	sd	$19,24($sp)
	move	$19,$5
	mult	$17,$17,$19
	sd	$16,0($sp)
	sd	$18,16($sp)
	move	$18,$8
	sd	$20,32($sp)
	move	$20,$7
	sd	$31,40($sp)
	.set	noreorder
	.set	nomacro
	jal	k
	move	$16,$6
	.set	macro
	.set	reorder

	lw	$3,g
	lw	$5,0($18)
	movn	$16,$3,$2
	move	$4,$16
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L51
	addu	$16,$16,$17
	.set	macro
	.set	reorder

	jal	k
$L51:
	sw	$16,0($20)
	ld	$17,8($sp)
	ld	$16,0($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$31,40($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	b2
	.align	2
	.globl	b3
	.text
	.ent	b3
b3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$8,4($5)
	lhu	$7,0($6)
$L56:
	mult	$2,$4,$8
	lw	$3,0($5)
	addu	$2,$7,$2
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L56
	move	$7,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,0($6)
	.set	macro
	.set	reorder

	.end	b3
	.align	2
	.globl	b4
	.text
	.ent	b4
b4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$3,$4,$7
$L63:
	lbu	$2,0($6)
	#nop
	addu	$2,$2,$3
	sb	$2,0($6)
	lw	$2,0($5)
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L63
	mult	$3,$4,$7
	.set	macro
	.set	reorder

	j	$31
	.end	b4
	.align	2
	.globl	b5
	.text
	.ent	b5
b5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$5,0($5)
	lhu	$3,0($6)
$L68:
	mult	$2,$4,$7
	addu	$2,$3,$2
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
	bne	$5,$0,$L68
	move	$3,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,0($6)
	.set	macro
	.set	reorder

	.end	b5

	.extern	g, 4
