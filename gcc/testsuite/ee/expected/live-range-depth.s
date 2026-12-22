	.file	1 "live-range-depth.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x801f0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	lui	$15,%hi(gfa) # high
	sd	$16,0($sp)
	lui	$14,%hi(sn) # high
	sd	$18,16($sp)
	sd	$19,24($sp)
	lui	$16,%hi(gn) # high
	sd	$20,32($sp)
	addiu	$16,$16,%lo(gn) # low
	sd	$17,8($sp)
	addiu	$19,$14,%lo(sn) # low
	sd	$31,40($sp)
	addiu	$20,$15,%lo(gfa) # low
	move	$18,$4
	addu	$17,$17,1
	lw	$2,16($16)
	move	$4,$17
	move	$5,$17
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	sltu	$16,$17,$16
	.set	macro
	.set	reorder

	slt	$2,$2,$16
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L10
	andi	$15,$17,0x7
	.set	macro
	.set	reorder

	lh	$12,4($19)
	sll	$15,$15,2
	sll	$14,$17,1
	mtc1	$12,$f0
	addu	$15,$15,$20
	addu	$14,$14,$18
	cvt.s.w $f0,$f0
	sh	$12,8($14)
	s.s	$f0,0($15)
$L10:
	b	$L10
	.end	f
	.size	f, .-f
