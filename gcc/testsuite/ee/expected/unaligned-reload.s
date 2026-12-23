	.file	1 "unaligned-reload.cc"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.align	2
	.p2align 3,,7
	.globl	move__FPviP3ref
	.ent	move__FPviP3ref
move__FPviP3ref:
	.frame	$sp,224,$31		# vars= 128, regs= 7/0, args= 32, extra= 0
	.mask	0x803f0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,224
	move	$6,$7
	sd	$16,176($sp)
	addu	$16,$sp,128
	sd	$17,184($sp)
	addu	$17,$sp,64
	addu	$14,$sp,32
	addu	$3,$sp,124
	sd	$19,200($sp)
	move	$19,$4
	move	$7,$14
	addu	$12,$sp,80
	addu	$13,$sp,96
	move	$10,$17
	addu	$8,$sp,112
	addu	$9,$sp,116
	addu	$11,$sp,120
	lui	$2,%hi(table) # high
	move	$4,$16
	li	$5,7			# 0x7
	sd	$18,192($sp)
	sq $20,160($sp)
	sd	$21,208($sp)
	sd	$31,216($sp)
	sw	$3,0($sp)
	addiu	$21,$2,%lo(table)
	ldl	$3,7($21)
	ldr	$3,0($21)
	ldl	$15,15($21)
	ldr	$15,8($21)
	ldl	$20,23($21)
	ldr	$20,16($21)
	sdl	$3,7($14)
	sdr	$3,0($14)
	sdl	$15,15($14)
	sdr	$15,8($14)
	sdl	$20,23($14)
	sdr	$20,16($14)
	lw	$3,24($21)
	sw	$3,24($14)
	sw	$12,8($sp)
	.set	noreorder
	.set	nomacro
	jal	get__FiP3refPCve
	sw	$13,16($sp)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	drop__3ref
	move	$4,$16
	.set	macro
	.set	reorder

	move	$5,$0
	addu	$16,$sp,144
	.set	noreorder
	.set	nomacro
	jal	clear__3refi
	move	$4,$16
	.set	macro
	.set	reorder

	move	$5,$17
	ld	$2,96($sp)
	ld	$3,80($sp)
	ld	$15,88($sp)
	por $7,$0,$2
	l.s	$f12,112($sp)
	por $6,$0,$3
	l.s	$f13,116($sp)
	move	$4,$15
	l.s	$f14,120($sp)
	.set	noreorder
	.set	nomacro
	jal	put__FPvP3vecI80I80ffff
	l.s	$f15,124($sp)
	.set	macro
	.set	reorder

	move	$4,$19
	.set	noreorder
	.set	nomacro
	jal	__3refRC3ref
	move	$5,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	drop__3ref
	move	$4,$16
	.set	macro
	.set	reorder

	move	$2,$19
	ld	$16,176($sp)
	ld	$17,184($sp)
	ld	$18,192($sp)
	ld	$19,200($sp)
	lq $20,160($sp)
	ld	$21,208($sp)
	ld	$31,216($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,224
	.set	macro
	.set	reorder

	.end	move__FPviP3ref
