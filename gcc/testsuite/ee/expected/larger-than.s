	.file	1 "larger-than.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,144,$31		# vars= 144, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	move	$2,$4
	move	$13,$sp
	andi	$15,$5,0x7
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L2
	move	$14,$5
	.set	macro
	.set	reorder

	addu	$5,$5,48
$L4:
	ldl	$9,7($14)
	ldr	$9,0($14)
	ldl	$10,15($14)
	ldr	$10,8($14)
	sdl	$9,7($13)
	sdr	$9,0($13)
	sdl	$10,15($13)
	sdr	$10,8($13)
	addu	$14,$14,16
	.set	noreorder
	.set	nomacro
	bne	$14,$5,$L4
	addu	$13,$13,16
	.set	macro
	.set	reorder

	.p2align 3
$L3:
	ldl	$12,7($14)
	ldr	$12,0($14)
	lwl	$15,11($14)
	lwr	$15,8($14)
	sdl	$12,7($13)
	sdr	$12,0($13)
	swl	$15,11($13)
	swr	$15,8($13)
	addu	$14,$sp,$6
	lbu	$15,0($14)
	sb	$15,64($14)
	lb	$14,67($sp)
	.set	noreorder
	.set	nomacro
	beq	$14,$0,$L5
	lui	$12,%hi(q) # high
	.set	macro
	.set	reorder

	addiu	$14,$12,%lo(q) # low
	or	$15,$2,$14
	andi	$15,$15,0x7
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L7
	move	$13,$2
	.set	macro
	.set	reorder

	addu	$15,$14,48
$L9:
	ldl	$11,7($14)
	ldr	$11,0($14)
	ldl	$12,15($14)
	ldr	$12,8($14)
	sdl	$11,7($13)
	sdr	$11,0($13)
	sdl	$12,15($13)
	sdr	$12,8($13)
	addu	$14,$14,16
	.set	noreorder
	.set	nomacro
	bne	$14,$15,$L9
	addu	$13,$13,16
	.set	macro
	.set	reorder

$L8:
	ldl	$11,7($14)
	ldr	$11,0($14)
	lwl	$12,11($14)
	lwr	$12,8($14)
	sdl	$11,7($13)
	sdr	$11,0($13)
	swl	$12,11($13)
	swr	$12,8($13)
$L1:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

$L7:
	addiu	$10,$12,%lo(q)
	ld	$11,0($10)
	ld	$15,8($10)
	ld	$9,16($10)
	sd	$11,0($2)
	sd	$15,8($2)
	sd	$9,16($2)
	ld	$11,24($10)
	ld	$15,32($10)
	ld	$9,40($10)
	sd	$11,24($2)
	sd	$15,32($2)
	sd	$9,40($2)
	b	$L8
$L5:
	move	$14,$2
	andi	$15,$2,0x7
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L10
	move	$13,$sp
	.set	macro
	.set	reorder

	addu	$15,$sp,48
$L12:
	ldl	$10,7($13)
	ldr	$10,0($13)
	ldl	$11,15($13)
	ldr	$11,8($13)
	sdl	$10,7($14)
	sdr	$10,0($14)
	sdl	$11,15($14)
	sdr	$11,8($14)
	addu	$13,$13,16
	.set	noreorder
	.set	nomacro
	bne	$13,$15,$L12
	addu	$14,$14,16
	.set	macro
	.set	reorder

$L11:
	ldl	$9,7($13)
	ldr	$9,0($13)
	lwl	$10,11($13)
	lwr	$10,8($13)
	sdl	$9,7($14)
	sdr	$9,0($14)
	swl	$10,11($14)
	.set	noreorder
	.set	nomacro
	b	$L1
	swr	$10,8($14)
	.set	macro
	.set	reorder

$L10:
	ld	$10,0($sp)
	ld	$11,8($sp)
	ld	$12,16($sp)
	ld	$15,24($sp)
	sd	$10,0($2)
	sd	$11,8($2)
	sd	$12,16($2)
	sd	$15,24($2)
	ld	$10,32($sp)
	ld	$11,40($sp)
	sd	$10,32($2)
	.set	noreorder
	.set	nomacro
	b	$L11
	sd	$11,40($2)
	.set	macro
	.set	reorder

$L2:
	ld	$15,0($5)
	ld	$9,8($5)
	ld	$10,16($5)
	ld	$11,24($5)
	sd	$15,0($sp)
	sd	$9,8($sp)
	sd	$10,16($sp)
	sd	$11,24($sp)
	ld	$15,32($5)
	ld	$9,40($5)
	sd	$15,32($sp)
	.set	noreorder
	.set	nomacro
	b	$L3
	sd	$9,40($sp)
	.set	macro
	.set	reorder

	.end	f
