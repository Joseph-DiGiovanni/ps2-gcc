	.file	1 "rcsp.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	choose
	.ent	choose
choose:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$2,$4
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L4
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	lw	$4,0($2)
$L4:
	move	$5,$8
	ld	$31,0($sp)
	movz	$5,$7,$6
	.set	noreorder
	.set	nomacro
	j	put
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	choose
	.align	2
	.p2align 3,,7
	.globl	search
	.ent	search
search:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,32($4)
	andi	$5,$5,0x00ff
	addu	$7,$2,-1
	.set	noreorder
	.set	nomacro
	bltz	$7,$L19
	move	$8,$0
	.set	macro
	.set	reorder

	lw	$9,36($4)
	addu	$2,$7,$8
	.p2align 3,,7
$L20:
	srl	$3,$2,31
	addu	$2,$2,$3
	sra	$6,$2,1
	sll	$3,$6,2
	addu	$3,$3,$9
	lw	$4,0($3)
	#nop
	subu	$3,$5,$4
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L21
	addu	$2,$6,1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	blezl	$3,$L16
	addu	$7,$6,-1
	.set	macro
	.set	reorder

	move	$8,$2
$L16:
	slt	$2,$7,$8
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L20
	addu	$2,$7,$8
	.set	macro
	.set	reorder

$L19:
	move	$2,$0
$L21:
	j	$31
	.end	search
	.align	2
	.p2align 3,,7
	.globl	change
	.ent	change
change:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L23
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	move	$5,$6
	jal	dpadd
	.set	noreorder
	.set	nomacro
	b	$L25
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	.p2align 3,,7
$L23:
	move	$5,$6
	jal	dpsub
	ld	$31,0($sp)
$L25:
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	change
