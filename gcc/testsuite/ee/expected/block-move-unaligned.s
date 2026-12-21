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
	andi	$15,$15,0x7
	beq	$15,$0,$L2
	addu	$15,$5,32
$L4:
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
	bne	$5,$15,$L4
	addu	$4,$4,16
	.set	macro
	.set	reorder

	.p2align 3
$L3:
	lb	$14,0($5)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$14,0($4)
	.set	macro
	.set	reorder

$L2:
	ld	$15,0($5)
	ld	$11,8($5)
	ld	$12,16($5)
	ld	$13,24($5)
	sd	$15,0($4)
	sd	$11,8($4)
	sd	$12,16($4)
	.set	noreorder
	.set	nomacro
	b	$L3
	sd	$13,24($4)
	.set	macro
	.set	reorder

	.end	a
	.align	2
	.p2align 3,,7
	.globl	b
	.ent	b
b:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	or	$15,$5,$4
	andi	$15,$15,0x7
	beq	$15,$0,$L6
	addu	$15,$5,32
$L8:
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
	bne	$5,$15,$L8
	addu	$4,$4,16
	.set	macro
	.set	reorder

	.p2align 3
$L7:
	ldl	$14,7($5)
	ldr	$14,0($5)
	lwl	$15,11($5)
	lwr	$15,8($5)
	lb	$11,12($5)
	lb	$12,13($5)
	sdl	$14,7($4)
	sdr	$14,0($4)
	swl	$15,11($4)
	swr	$15,8($4)
	sb	$11,12($4)
	sb	$12,13($4)
	lb	$14,14($5)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$14,14($4)
	.set	macro
	.set	reorder

$L6:
	ld	$15,0($5)
	ld	$11,8($5)
	ld	$12,16($5)
	ld	$13,24($5)
	sd	$15,0($4)
	sd	$11,8($4)
	sd	$12,16($4)
	.set	noreorder
	.set	nomacro
	b	$L7
	sd	$13,24($4)
	.set	macro
	.set	reorder

	.end	b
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

$L11:
	lwl	$14,3($5)
	lwr	$14,0($5)
	lb	$15,4($5)
	lb	$11,5($5)
	swl	$14,3($4)
	swr	$14,0($4)
	sb	$15,4($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$11,5($4)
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

	b	$L11
	.end	c
