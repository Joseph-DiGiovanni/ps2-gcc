	.file	1 "int64-minus-zero.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$sp,80,$31		# vars= 0, regs= 10/0, args= 0, extra= 0
	.mask	0xc0ff0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$18,16($sp)
	sd	$19,24($sp)
	sd	$20,32($sp)
	sd	$21,40($sp)
	sd	$22,48($sp)
	sd	$23,56($sp)
	sd	$fp,64($sp)
	sd	$31,72($sp)
	.set	noreorder
	.set	nomacro
	beq	$19,$0,$L23
	move	$fp,$0
	.set	macro
	.set	reorder

	lui	$15,%hi(ct+56) # high
	ld	$15,%lo(ct+56)($15)
	dsubu	$15,$15,$0
	andi	$15,$15,0xff
$L6:
	sll	$fp,$15,24
	.set	noreorder
	.set	nomacro
	bne	$19,$0,$L6
	sra	$fp,$fp,24
	.set	macro
	.set	reorder

$L23:
	lw	$15,0($4)
	l.s	$f0,32($15)
	lui	$15,%hi(sn+16) # high
	.set	noreorder
	.set	nomacro
	blez	$16,$L25
	s.s	$f0,%lo(sn+16)($15)
	.set	macro
	.set	reorder

$L17:
	.set	noreorder
	.set	nomacro
	jal	ef
	daddiu	$16,$16,-1
	.set	macro
	.set	reorder

	bgtz	$16,$L17
$L25:
	move	$23,$0
	lui	$22,%hi(gul) # high
	lui	$15,%hi(sn) # high
	addiu	$21,$15,%lo(sn) # low
	lui	$20,%hi(gl) # high
	dsll	$15,$16,2
	daddu	$15,$15,$16
	dsll	$17,$15,35
	dsra	$17,$17,32
	lui	$15,%hi(gna) # high
	addiu	$18,$15,%lo(gna) # low
	dsll	$4,$fp,56
	dsra	$4,$4,56
	.set	noreorder
	.set	nomacro
	jal	__floatdisf
	xor	$4,$4,$19
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	fptodp
	mov.s	$f12,$f0
	.set	macro
	.set	reorder

	move	$16,$2
	ld	$15,24($21)
$L26:
	ld	$14,%lo(gl)($20)
	dsubu	$15,$15,$14
	sd	$15,%lo(gul)($22)
	dli	$4,0x1		# 1
	addu	$5,$17,$18
	.set	noreorder
	.set	nomacro
	jal	e3
	move	$6,$16
	.set	macro
	.set	reorder

	sltu	$15,$23,0
	.set	noreorder
	.set	nomacro
	bnel	$15,$0,$L26
	ld	$15,24($21)
	.set	macro
	.set	reorder

	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$21,40($sp)
	ld	$22,48($sp)
	ld	$23,56($sp)
	ld	$fp,64($sp)
	ld	$31,72($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
