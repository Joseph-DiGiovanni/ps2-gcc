	.file	1 "block-move-unaligned.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	a
	.ent	a
a:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	or	$15,$5,$4
	move	$13,$4
	andi	$15,$15,0x7
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L2
	move	$14,$5
	.set	macro
	.set	reorder

	addu	$5,$5,32
$L4:
	ldl	$10,7($14)
	ldr	$10,0($14)
	ldl	$11,15($14)
	ldr	$11,8($14)
	sdl	$10,7($13)
	sdr	$10,0($13)
	sdl	$11,15($13)
	sdr	$11,8($13)
	addu	$14,$14,16
	.set	noreorder
	.set	nomacro
	bne	$14,$5,$L4
	addu	$13,$13,16
	.set	macro
	.set	reorder

	lb	$10,0($14)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$10,0($13)
	.set	macro
	.set	reorder

$L2:
	ld	$10,0($5)
	ld	$11,8($5)
	ld	$12,16($5)
	ld	$13,24($5)
	sd	$10,0($4)
	sd	$11,8($4)
	sd	$12,16($4)
	sd	$13,24($4)
	lb	$10,32($5)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$10,32($4)
	.set	macro
	.set	reorder

	.end	a
	.size	a, .-a
	.align	2
	.p2align 3,,7
	.globl	b
	.ent	b
b:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	or	$15,$5,$4
	move	$13,$4
	andi	$15,$15,0x7
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L6
	move	$14,$5
	.set	macro
	.set	reorder

	addu	$5,$5,32
$L8:
	ldl	$10,7($14)
	ldr	$10,0($14)
	ldl	$11,15($14)
	ldr	$11,8($14)
	sdl	$10,7($13)
	sdr	$10,0($13)
	sdl	$11,15($13)
	sdr	$11,8($13)
	addu	$14,$14,16
	.set	noreorder
	.set	nomacro
	bne	$14,$5,$L8
	addu	$13,$13,16
	.set	macro
	.set	reorder

	ldl	$10,7($14)
	ldr	$10,0($14)
	lwl	$11,11($14)
	lwr	$11,8($14)
	lb	$12,12($14)
	lb	$15,13($14)
	sdl	$10,7($13)
	sdr	$10,0($13)
	swl	$11,11($13)
	swr	$11,8($13)
	sb	$12,12($13)
	sb	$15,13($13)
	lb	$10,14($14)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$10,14($13)
	.set	macro
	.set	reorder

$L6:
	ld	$10,0($5)
	ld	$11,8($5)
	ld	$12,16($5)
	ld	$13,24($5)
	sd	$10,0($4)
	sd	$11,8($4)
	sd	$12,16($4)
	sd	$13,24($4)
	ld	$10,32($5)
	lw	$11,40($5)
	lh	$12,44($5)
	lb	$13,46($5)
	sd	$10,32($4)
	sw	$11,40($4)
	sh	$12,44($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$13,46($4)
	.set	macro
	.set	reorder

	.end	b
	.size	b, .-b
	.align	2
	.p2align 3,,7
	.globl	c
	.ent	c
c:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	or	$15,$5,$4
	andi	$15,$15,0x7
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L13
	addu	$14,$5,64
	.set	macro
	.set	reorder

	move	$15,$14
$L12:
	ldl	$11,7($5)
	ldr	$11,0($5)
	ldl	$12,15($5)
	ldr	$12,8($5)
	sdl	$11,7($4)
	sdr	$11,0($4)
	sdl	$12,15($4)
	sdr	$12,8($4)
	addu	$5,$5,16
	.set	noreorder
	.set	nomacro
	bne	$5,$15,$L12
	addu	$4,$4,16
	.set	macro
	.set	reorder

	lwl	$15,3($5)
	lwr	$15,0($5)
	lb	$11,4($5)
	lb	$12,5($5)
	swl	$15,3($4)
	swr	$15,0($4)
	sb	$11,4($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$12,5($4)
	.set	macro
	.set	reorder

$L13:
	ld	$15,0($5)
	ld	$11,8($5)
	ld	$12,16($5)
	ld	$13,24($5)
	sd	$15,0($4)
	sd	$11,8($4)
	sd	$12,16($4)
	sd	$13,24($4)
	addu	$5,$5,32
	.set	noreorder
	.set	nomacro
	bne	$5,$14,$L13
	addu	$4,$4,32
	.set	macro
	.set	reorder

	lw	$14,0($5)
	lh	$15,4($5)
	sw	$14,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$15,4($4)
	.set	macro
	.set	reorder

	.end	c
	.size	c, .-c
