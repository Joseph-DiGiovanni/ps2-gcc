	.file	1 "block-move.c"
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
	ldl	$12,7($5)
	ldr	$12,0($5)
	ldl	$13,15($5)
	ldr	$13,8($5)
	sdl	$12,7($4)
	sdr	$12,0($4)
	sdl	$13,15($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sdr	$13,8($4)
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
	beq	$15,$0,$L3
	move	$14,$5
	.set	macro
	.set	reorder

	addu	$5,$5,32
$L5:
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
	bne	$14,$5,$L5
	addu	$13,$13,16
	.set	macro
	.set	reorder

	ldl	$10,7($14)
	ldr	$10,0($14)
	sdl	$10,7($13)
	.set	noreorder
	.set	nomacro
	j	$31
	sdr	$10,0($13)
	.set	macro
	.set	reorder

$L3:
	ld	$10,0($5)
	ld	$11,8($5)
	ld	$12,16($5)
	ld	$13,24($5)
	sd	$10,0($4)
	sd	$11,8($4)
	sd	$12,16($4)
	sd	$13,24($4)
	ld	$10,32($5)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$10,32($4)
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
	addu	$15,$5,96
$L7:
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
	bne	$5,$15,$L7
	addu	$4,$4,16
	.set	macro
	.set	reorder

	lw	$15,0($5)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$15,0($4)
	.set	macro
	.set	reorder

	.end	c
	.size	c, .-c
	.align	2
	.p2align 3,,7
	.globl	d
	.ent	d
d:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$15,$5,320
$L9:
	ld	$11,0($5)
	ld	$12,8($5)
	ld	$13,16($5)
	ld	$14,24($5)
	sd	$11,0($4)
	sd	$12,8($4)
	sd	$13,16($4)
	sd	$14,24($4)
	addu	$5,$5,32
	.set	noreorder
	.set	nomacro
	bne	$5,$15,$L9
	addu	$4,$4,32
	.set	macro
	.set	reorder

	j	$31
	.end	d
	.size	d, .-d
	.align	2
	.p2align 3,,7
	.globl	n
	.ent	n
n:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	memcpy
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	n
	.size	n, .-n
