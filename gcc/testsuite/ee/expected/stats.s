	.file	1 "stats.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ldl	$12,7($5)
	ldr	$12,0($5)
	ldl	$13,15($5)
	ldr	$13,8($5)
	lb	$14,16($5)
	lb	$15,17($5)
	sdl	$12,7($4)
	sdr	$12,0($4)
	sdl	$13,15($4)
	sdr	$13,8($4)
	sb	$14,16($4)
	sb	$15,17($4)
	lb	$12,18($5)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$12,18($4)
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	bltzl	$4,1f
	subu	$4,$0,$4
1:
	.set	reorder
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$15,$4
	sd	$16,0($sp)
	dsll	$15,$15,32
	sd	$31,8($sp)
	dsrl	$15,$15,32
	.set	noreorder
	move	$16,$0
	beq	$15,$0,2f
1:	and	$13,$15,0x0001
	daddu	$16,$16,1
	nop
	nop
	nop
	beq	$13,$0,1b
	dsrl	$15,$15,1
2:
	.set	reorder
	jal	g
	addu	$2,$2,$16
	ld	$31,8($sp)
	ld	$16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$14,%hi(gb) # high
	lui	$15,%hi(ga) # high
	addiu	$13,$14,%lo(gb)
	addiu	$12,$15,%lo(ga)
	ldl	$10,7($13)
	ldr	$10,0($13)
	ldl	$11,15($13)
	ldr	$11,8($13)
	sdl	$10,7($12)
	sdr	$10,0($12)
	sdl	$11,15($12)
	sdr	$11,8($12)
	lb	$10,16($13)
	lb	$11,17($13)
	sb	$10,16($12)
	sb	$11,17($12)
	lb	$10,18($13)
	#nop
	sb	$10,18($12)
	j	$31
	.end	f4
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
 #APP
	x $4
 #NO_APP
	ld	$31,0($sp)
	move	$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5

	.comm	ga,19,8

	.comm	gb,19,8
