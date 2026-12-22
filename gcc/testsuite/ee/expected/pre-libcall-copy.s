	.file	1 "pre-libcall-copy.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "pre-libcall-copy.c"
	.ent	f1
f1:
	.frame	$sp,224,$31		# vars= 80, regs= 18/0, args= 0, extra= 0
	.mask	0x80ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,224
	sd	$21,160($sp)
	move	$4,$sp
	sd	$23,192($sp)
	cvt.w.s $f0,$f12
	mfc1	$21,$f0
	sd	$22,176($sp)
	sd	$20,144($sp)
	sd	$31,208($sp)
	sd	$19,128($sp)
	sd	$18,112($sp)
	sd	$17,96($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	sd	$16,80($sp)
	.set	macro
	.set	reorder

	li	$3,12			# 0xc
	lui	$2,%hi(gs) # high
	mult	$3,$21,$3
	move	$23,$2
	addiu	$2,$2,%lo(gs) # low
	addu	$20,$sp,32
	addu	$22,$3,$2
	.p2align 3
$L3:
	lw	$2,0($22)
$L12:
	move	$17,$21
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	beq	$2,$0,$L3
	addiu	$19,$23,%lo(gs) # low
	li	$18,12			# 0xc
	sll	$2,$17,2
	.p2align 3
$L13:
	move	$4,$20
	addu	$3,$sp,$2
	move	$16,$17
	lw	$2,0($3)
	#nop
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$2,40($sp)
	.set	macro
	.set	reorder

	mult	$2,$16,$18
	addu	$16,$2,$19
	lw	$2,0($16)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L13
	sll	$2,$17,2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L12
	lw	$2,0($22)
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,160,$31		# vars= 16, regs= 18/0, args= 0, extra= 0
	.mask	0x80ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,160
	sd	$21,96($sp)
	sd	$23,128($sp)
	cvt.w.s $f0,$f12
	mfc1	$21,$f0
	sd	$22,112($sp)
	sd	$19,64($sp)
	sd	$31,144($sp)
	sd	$20,80($sp)
	sd	$18,48($sp)
	sd	$17,32($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	sd	$16,16($sp)
	.set	macro
	.set	reorder

	li	$4,12			# 0xc
	lui	$3,%hi(gs+4) # high
	mult	$4,$21,$4
	move	$23,$3
	sll	$2,$2,24
	addiu	$3,$3,%lo(gs+4) # low
	sra	$19,$2,24
	addu	$22,$4,$3
	.p2align 3
$L15:
	lw	$2,0($22)
$L24:
	move	$17,$21
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	beq	$2,$0,$L15
	li	$20,12			# 0xc
	addiu	$18,$23,%lo(gs+4) # low
	sll	$2,$17,2
	.p2align 3
$L25:
	move	$4,$sp
	addu	$3,$sp,$2
	move	$16,$17
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$19,0($3)
	.set	macro
	.set	reorder

	mult	$2,$16,$20
	addu	$16,$2,$18
	lw	$2,0($16)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L25
	sll	$2,$17,2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L24
	lw	$2,0($22)
	.set	macro
	.set	reorder

	.end	f2
