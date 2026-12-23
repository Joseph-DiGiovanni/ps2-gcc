	.file	1 "switch-table.c"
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
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sltu	$2,$4,6
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L3
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	sll	$3,$4,2
	lw	$2,$L10($3)
	#nop
	j	$2
	.p2align 3,,7
	.rdata
	.align	4
$L10:
	.word	$L4
	.word	$L5
	.word	$L6
	.word	$L7
	.word	$L8
	.word	$L9
	.text
	.p2align 3,,7
$L4:
	.set	noreorder
	.set	nomacro
	b	$L2
	li	$2,3			# 0x3
	.set	macro
	.set	reorder

	.p2align 3,,7
$L5:
	lui	$3,%hi(ga+8) # high
	.set	noreorder
	.set	nomacro
	b	$L2
	lw	$2,%lo(ga+8)($3)
	.set	macro
	.set	reorder

	.p2align 3,,7
$L6:
	#nop
	jal	e
	.set	noreorder
	.set	nomacro
	b	$L3
	move	$4,$2
	.set	macro
	.set	reorder

	.p2align 3,,7
$L7:
	.set	noreorder
	.set	nomacro
	b	$L2
	li	$2,8			# 0x8
	.set	macro
	.set	reorder

	.p2align 3,,7
$L8:
	.set	noreorder
	.set	nomacro
	b	$L3
	addu	$4,$4,1
	.set	macro
	.set	reorder

	.p2align 3,,7
$L9:
	lw	$2,ga($3)
	.set	noreorder
	.set	nomacro
	b	$L12
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	.p2align 3,,7
$L3:
	move	$2,$4
$L2:
	ld	$31,0($sp)
$L12:
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	sd	$16,0($sp)
	move	$16,$4
	sd	$17,8($sp)
	move	$17,$5
	addu	$3,$17,-2
	.p2align 3,,7
$L27:
	sltu	$2,$3,7
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L16
	sll	$2,$3,2
	.set	macro
	.set	reorder

	lw	$3,$L24($2)
	#nop
	j	$3
	.p2align 3,,7
	.rdata
	.align	4
$L24:
	.word	$L18
	.word	$L19
	.word	$L20
	.word	$L21
	.word	$L16
	.word	$L22
	.word	$L23
	.text
	.p2align 3,,7
$L18:
	.set	noreorder
	.set	nomacro
	b	$L16
	addu	$16,$16,1
	.set	macro
	.set	reorder

	.p2align 3,,7
$L19:
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L16
	move	$16,$2
	.set	macro
	.set	reorder

	.p2align 3,,7
$L20:
	.set	noreorder
	.set	nomacro
	b	$L16
	sw	$16,gi
	.set	macro
	.set	reorder

	.p2align 3,,7
$L21:
	.set	noreorder
	.set	nomacro
	b	$L16
	addu	$16,$16,-3
	.set	macro
	.set	reorder

	.p2align 3,,7
$L22:
	.set	noreorder
	.set	nomacro
	b	$L16
	li	$17,2			# 0x2
	.set	macro
	.set	reorder

	.p2align 3,,7
$L23:
	.set	noreorder
	.set	nomacro
	b	$L13
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	.p2align 3,,7
$L16:
	.set	noreorder
	.set	nomacro
	jal	e
	move	$4,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L27
	addu	$3,$17,-2
	.set	macro
	.set	reorder

	move	$2,$16
$L13:
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	andi	$4,$4,0x00ff
	subu	$sp,$sp,16
	addu	$3,$4,-97
	sltu	$2,$3,8
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L29
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	sll	$2,$3,2
	lw	$3,$L37($2)
	#nop
	j	$3
	.p2align 3,,7
	.rdata
	.align	4
$L37:
	.word	$L30
	.word	$L31
	.word	$L32
	.word	$L33
	.word	$L34
	.word	$L35
	.word	$L29
	.word	$L36
	.text
	.p2align 3,,7
$L30:
	.set	noreorder
	.set	nomacro
	b	$L28
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	.p2align 3,,7
$L31:
	.set	noreorder
	.set	nomacro
	b	$L28
	li	$2,20			# 0x14
	.set	macro
	.set	reorder

	.p2align 3,,7
$L32:
	ld	$31,0($sp)
	li	$4,3			# 0x3
	.set	noreorder
	.set	nomacro
	j	e
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.p2align 3,,7
$L33:
	.set	noreorder
	.set	nomacro
	b	$L28
	lw	$2,gi
	.set	macro
	.set	reorder

	.p2align 3,,7
$L34:
	.set	noreorder
	.set	nomacro
	b	$L28
	li	$2,7			# 0x7
	.set	macro
	.set	reorder

	.p2align 3,,7
$L35:
	.set	noreorder
	.set	nomacro
	b	$L28
	move	$2,$4
	.set	macro
	.set	reorder

	.p2align 3,,7
$L36:
	.set	noreorder
	.set	nomacro
	b	$L28
	li	$2,30			# 0x1e
	.set	macro
	.set	reorder

	.p2align 3,,7
$L29:
	move	$2,$0
$L28:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f3

	.extern	gi, 4
