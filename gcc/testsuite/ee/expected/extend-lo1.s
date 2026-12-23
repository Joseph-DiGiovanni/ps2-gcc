	.file	1 "extend-lo1.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.text
	.ent	f
f:
	.frame	$sp,48,$31		# vars= 16, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	sll	$3,$7,2
	sll	$5,$5,16
	lw	$2,gua($3)
	sra	$5,$5,16
	subu	$sp,$sp,48
	slt	$2,$2,$5
	sd	$16,16($sp)
	sd	$17,24($sp)
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L9
	sd	$31,32($sp)
	.set	macro
	.set	reorder

	lw	$5,gp
	#nop
	lw	$2,8($5)
	move	$16,$5
	slt	$2,$9,$2
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L32
	move	$3,$5
	.set	macro
	.set	reorder

	sll	$2,$4,3
	li	$9,2			# 0x2
	addu	$2,$2,$4
	sll	$2,$2,3
	la $4,gna($2)
	.p2align 3,,7
$L13:
	lw	$2,8($3)
	lh	$8,12($3)
	slt	$2,$9,$2
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L13
	sh	$7,12($4)
	.set	macro
	.set	reorder

	sw	$8,gu
$L32:
	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	beq	$6,$2,$L18
	ld	$4,gl
	.set	macro
	.set	reorder

	slt	$2,$6,2
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L37
	slt	$6,$17,10
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L37
	slt	$6,$17,10
	.set	macro
	.set	reorder

$L18:
	.set	noreorder
	.set	nomacro
	jal	__floatdisf
	addu	$16,$16,24
	.set	macro
	.set	reorder

	move	$5,$16
	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	ev
	mov.s	$f12,$f0
	.set	macro
	.set	reorder

	lw	$2,gp
	#nop
	ldl	$3,7($sp)
	ldr	$3,0($sp)
	lw	$4,8($sp)
	sdl	$3,31($2)
	sdr	$3,24($2)
	sw	$4,32($2)
	.set	noreorder
	.set	nomacro
	b	$L23
	lw	$5,gp
	.set	macro
	.set	reorder

	.p2align 3,,7
$L9:
	lui	$2,%hi(gn+28) # high
	mtc1	$0,$f1
	l.s	$f0,%lo(gn+28)($2)
	lui	$3,%hi(gfa+28) # high
	mul.s	$f0,$f0,$f1
	s.s	$f0,%lo(gfa+28)($3)
	.p2align 3,,7
$L26:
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
	b	$L26
	.p2align 3,,7
$L23:
	slt	$6,$17,10
$L37:
	.set	noreorder
	.set	nomacro
	beql	$6,$0,$L38
	lw	$2,0($5)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L36
	li	$3,3			# 0x3
	.set	macro
	.set	reorder

	.p2align 3,,7
$L34:
	lw	$5,gp
	li	$3,3			# 0x3
	.p2align 3,,7
$L36:
	mult	$4,$17,$17
	div	$0,$17,$3
	.set	noreorder
	beql	$3,$0,1f
	break	7
1:
	.set	reorder
	nor	$3,$0,$4
	mflo	$2
	#nop
	#nop
	mtlo1	$2
	#nop
	ld	$2,gl
	mflo1	$4
	#nop
	#nop
	or	$2,$4,$2
	and	$2,$2,$3
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L34
	sd	$2,16($5)
	.set	macro
	.set	reorder

	lw	$5,gp
	#nop
	lw	$2,0($5)
$L38:
	ld	$16,16($sp)
	ld	$17,24($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f

	.extern	gn, 72
	.extern	gl, 8
	.extern	gu, 4
	.extern	sn, 72
	.extern	gp, 4
