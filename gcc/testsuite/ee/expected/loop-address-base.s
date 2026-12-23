	.file	1 "loop-address-base.c"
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
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$8,$4
	move	$4,$5
	.set	noreorder
	.set	nomacro
	blez	$8,$L16
	move	$7,$0
	.set	macro
	.set	reorder

	sll	$2,$8,3
	lui	$3,%hi(gc+5) # high
	addu	$2,$2,$8
	lbu	$5,%lo(gc+5)($3)
	sll	$2,$2,2
	sll	$3,$4,1
	subu	$2,$2,$8
	lui	$4,%hi(gs) # high
	la $3,gu($3)
	sll	$5,$5,24
	addiu	$4,$4,%lo(gs) # low
	sll	$9,$2,2
	sra	$2,$5,24
	.p2align 3,,7
$L15:
	.set	noreorder
	.set	nomacro
	beq	$7,$0,$L14
	sh	$2,0($3)
	.set	macro
	.set	reorder

	mtc1	$7,$f0
	cvt.s.w	$f0,$f0
	move	$6,$7
	addu	$2,$9,$4
	.p2align 3,,7
$L10:
	s.s	$f0,0($2)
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
	.set	nomacro
	bne	$6,$0,$L10
	addu	$2,$2,4
	.set	macro
	.set	reorder

$L14:
	addu	$7,$7,1
	slt	$2,$7,$8
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L15
	sra	$2,$5,24
	.set	macro
	.set	reorder

$L16:
	j	$31
	.end	f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,128,$31		# vars= 112, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,128
	sd	$16,112($sp)
	sd	$31,120($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$16,$4
	.set	macro
	.set	reorder

	lw	$4,gp
	#nop
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L28
	move	$3,$2
	.set	macro
	.set	reorder

	move	$5,$4
	addu	$7,$16,2
	slt	$2,$3,$5
	.p2align 3,,7
$L30:
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L29
	sll	$2,$3,1
	.set	macro
	.set	reorder

	li	$6,-1			# 0xffffffffffffffff
	addu	$2,$2,$3
	sll	$2,$2,3
	addu	$2,$2,$3
	subu	$3,$4,$3
	addu	$2,$2,$7
	addu	$2,$2,$sp
	addu	$2,$2,200
	.p2align 3,,7
$L25:
	addu	$3,$3,-1
	sb	$6,0($2)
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
	bne	$3,$0,$L25
	addu	$2,$2,25
	.set	macro
	.set	reorder

	move	$3,$4
$L29:
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L30
	slt	$2,$3,$5
	.set	macro
	.set	reorder

$L28:
	sll	$2,$16,1
	ld	$31,120($sp)
	addu	$2,$2,$16
	sll	$2,$2,3
	addu	$2,$2,$16
	addu	$2,$16,$2
	ld	$16,112($sp)
	addu	$3,$sp,$2
	lb	$2,0($3)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,128
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,128,$31		# vars= 48, regs= 10/0, args= 0, extra= 0
	.mask	0xc0ff0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,128
	sd	$21,88($sp)
	move	$21,$4
	sd	$22,96($sp)
	move	$22,$5
	sd	$16,48($sp)
	move	$16,$22
	sd	$17,56($sp)
	sd	$18,64($sp)
	sd	$19,72($sp)
	sd	$20,80($sp)
	sd	$23,104($sp)
	sd	$fp,112($sp)
	sd	$31,120($sp)
	.set	noreorder
	.set	nomacro
	beq	$21,$0,$L44
	sw	$21,32($sp)
	.set	macro
	.set	reorder

	sll	$20,$21,3
	sll	$2,$21,2
	addu	$fp,$2,64
	addu	$23,$sp,$20
	lw	$2,0($23)
	.p2align 3,,7
$L48:
	sltu	$2,$16,$2
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L46
	lw	$4,32($sp)
	.set	macro
	.set	reorder

	addu	$18,$sp,$fp
	li	$19,1			# 0x1
	addu	$17,$sp,$20
	addu	$4,$sp,32
	.p2align 3,,7
$L47:
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$19,0($18)
	.set	macro
	.set	reorder

	lw	$3,0($17)
	addu	$16,$16,1
	sltu	$3,$16,$3
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L47
	addu	$4,$sp,32
	.set	macro
	.set	reorder

	lw	$4,32($sp)
$L46:
	.set	noreorder
	.set	nomacro
	bnel	$4,$0,$L48
	lw	$2,0($23)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L45
	sll	$2,$22,2
	.set	macro
	.set	reorder

	.p2align 3,,7
$L44:
	move	$4,$0
	sll	$2,$22,2
$L45:
	sll	$4,$4,2
	addu	$3,$21,$22
	ld	$21,88($sp)
	addu	$5,$sp,$2
	addu	$6,$sp,$4
	lw	$2,0($5)
	sll	$3,$3,2
	lw	$4,0($6)
	lw	$5,ga($3)
	subu	$2,$2,$4
	ld	$16,48($sp)
	ld	$17,56($sp)
	sltu	$2,$5,$2
	ld	$18,64($sp)
	ld	$19,72($sp)
	ld	$20,80($sp)
	ld	$22,96($sp)
	ld	$23,104($sp)
	ld	$fp,112($sp)
	ld	$31,120($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,128
	.set	macro
	.set	reorder

	.end	f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.text
	.ent	f4
f4:
	.frame	$sp,48,$31		# vars= 48, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sll	$2,$4,2
	addu	$6,$2,$sp
	.p2align 3,,7
$L50:
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L58
	addu	$3,$6,32
	.set	macro
	.set	reorder

	.p2align 3,,7
$L56:
	lw	$2,20($sp)
	#nop
	sw	$2,0($3)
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
	bne	$4,$0,$L56
	addu	$3,$3,4
	.set	macro
	.set	reorder

$L58:
	ldl	$2,7($sp)
	ldr	$2,0($sp)
	ldl	$3,15($sp)
	ldr	$3,8($sp)
	ldl	$7,23($sp)
	ldr	$7,16($sp)
	ldl	$8,31($sp)
	ldr	$8,24($sp)
	sdl	$2,7($5)
	sdr	$2,0($5)
	sdl	$3,15($5)
	sdr	$3,8($5)
	sdl	$7,23($5)
	sdr	$7,16($5)
	sdl	$8,31($5)
	sdr	$8,24($5)
	ldl	$2,39($sp)
	ldr	$2,32($sp)
	ldl	$3,47($sp)
	ldr	$3,40($sp)
	sdl	$2,39($5)
	sdr	$2,32($5)
	sdl	$3,47($5)
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	b	$L50
	sdr	$3,40($5)
	.set	macro
	.set	reorder

	.end	f4

	.extern	gp, 4
