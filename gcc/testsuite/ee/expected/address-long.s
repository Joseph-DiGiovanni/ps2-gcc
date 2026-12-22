	.file	1 "address-long.c"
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
	lui	$15,%hi(b) # high
	lui	$14,%hi(l) # high
	addiu	$15,$15,%lo(b) # low
	dsubu	$15,$4,$15
	dsra	$15,$15,4
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$15,%lo(l)($14)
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
	lui	$2,%hi(b) # high
	.set	noreorder
	.set	nomacro
	j	$31
	addiu	$2,$2,%lo(b) # low
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	lui	$6,%hi(b) # high
	sd	$31,0($sp)
	addiu	$6,$6,%lo(b) # low
	move $4,$6
	ld	$31,0($sp)
	move	$5,$4
	.set	noreorder
	.set	nomacro
	j	ex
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
	lui	$15,%hi(w) # high
	sll	$4,$4,2
	addiu	$15,$15,%lo(w) # low
	addu	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$4,$4,-1
	li	$15,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	beq	$4,$15,$L12
	move	$2,$0
	.set	macro
	.set	reorder

	lui	$15,%hi(b) # high
	li	$13,-1			# 0xffffffffffffffff
	addiu	$14,$15,%lo(b) # low
$L9:
	daddu	$15,$4,$2
	addu	$4,$4,-1
	.set	noreorder
	.set	nomacro
	bne	$4,$13,$L9
	daddu	$2,$15,$14
	.set	macro
	.set	reorder

$L12:
	j	$31
	.end	f5
	.size	f5, .-f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(b) # high
	addiu	$2,$2,%lo(b) # low
	slt	$2,$2,$4
	dsll	$2,$2,32
	.set	noreorder
	.set	nomacro
	j	$31
	dsra	$2,$2,32
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
