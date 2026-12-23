	.file	1 "store-empty-block.c"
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
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	ld	$4,gl
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	__floatdisf
	move	$16,$5
	.set	macro
	.set	reorder

	lh	$5,gi
	li	$2,10			# 0xa
	l.s	$f2,gf
	.set	noreorder
	beql	$2,$0,1f
	break	7
1:
	.set	reorder
	div	$0,$5,$2
	mul.s	$f2,$f0,$f2
	mov.s	$f1,$f2
	mflo	$2
	#nop
	#nop
	andi	$2,$2,0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L22
	mov.s	$f0,$f2
	.set	macro
	.set	reorder

	sltu	$2,$5,16
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L4
	s.s	$f2,gf
	.set	macro
	.set	reorder

	sll	$2,$5,2
	lw	$3,$L10($2)
	#nop
	j	$3
	.p2align 3,,7
	.rdata
	.align	4
$L10:
	.word	$L6
	.word	$L27
	.word	$L27
	.word	$L24
	.word	$L27
	.word	$L27
	.word	$L25
	.word	$L27
	.word	$L27
	.word	$L27
	.word	$L27
	.word	$L27
	.word	$L26
	.word	$L27
	.word	$L27
	.word	$L9
	.text
	.p2align 3,,7
$L24:
	s.s	$f0,gf
$L6:
	s.s	$f0,gf
	.set	noreorder
	.set	nomacro
	b	$L8
	li	$5,3			# 0x3
	.set	macro
	.set	reorder

	.p2align 3,,7
$L25:
$L26:
	s.s	$f0,gf
$L8:
	andi	$3,$5,0x7
	lui	$4,%hi(ga) # high
	addiu	$4,$4,%lo(ga) # low
	sll	$3,$3,2
	addu	$3,$3,$4
	andi	$2,$5,0x1f
	lw	$5,0($3)
	sll	$2,$2,2
	addu	$2,$2,$4
	sll	$3,$5,16
	sw	$5,0($2)
	.set	noreorder
	.set	nomacro
	b	$L4
	sra	$5,$3,16
	.set	macro
	.set	reorder

	.p2align 3,,7
$L9:
	mul.s	$f0,$f1,$f1
	lbu	$5,gb
	mul.s	$f2,$f0,$f1
	.set	noreorder
	.set	nomacro
	b	$L4
	s.s	$f2,gf
	.set	macro
	.set	reorder

	.p2align 3,,7
$L27:
	s.s	$f0,gf
$L4:
	addu	$16,$16,-1
	li	$2,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	beq	$16,$2,$L3
	sll	$2,$16,2
	.set	macro
	.set	reorder

	lw	$3,gl
	la $2,ga($2)
	li	$4,-1			# 0xffffffffffffffff
	.p2align 3,,7
$L14:
	addu	$16,$16,-1
	sw	$3,0($2)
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
	bne	$16,$4,$L14
	addu	$2,$2,-4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L29
	andi	$2,$5,0x7
	.set	macro
	.set	reorder

	.p2align 3,,7
$L22:
	s.s	$f2,gf
$L3:
	andi	$2,$5,0x7
$L29:
	lui	$3,%hi(gfa) # high
	addiu	$3,$3,%lo(gfa) # low
	sll	$2,$2,2
	addu	$2,$2,$3
	mov.s	$f1,$f2
	li	$4,2			# 0x2
	.p2align 3,,7
$L19:
	l.s	$f0,0($3)
	addu	$3,$3,4
	addu	$4,$4,-1
	sub.s	$f0,$f0,$f1
	sub.s	$f0,$f1,$f0
	.set	noreorder
	.set	nomacro
	bgez	$4,$L19
	s.s	$f0,0($2)
	.set	macro
	.set	reorder

	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f
	.align	2
	.p2align 3,,7
	.globl	g
	.text
	.ent	g
g:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,8($sp)
	sd	$16,0($sp)
	move	$16,$6
	.p2align 3,,7
$L42:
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
	beq	$16,$0,$L42
	b	$L40
	.p2align 3,,7
$L43:
	sd	$3,gl
	.p2align 3,,7
$L40:
	jal	ed
	move	$4,$2
	lw	$2,gi
	#nop
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L43
	dli	$3,0x5		# 5
	.set	macro
	.set	reorder

	bne	$16,$0,$L40
	b	$L42
	.end	g

	.extern	gb, 1
	.extern	gi, 4
	.extern	gl, 8
	.extern	gf, 4
