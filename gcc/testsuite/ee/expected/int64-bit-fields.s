	.file	1 "int64-bit-fields.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(s) # high
	ld	$2,%lo(s)($15)
	dsll	$2,$2,32
	dsra	$2,$2,32
	sll	$2,$2,11
	sra	$2,$2,23
	subu	$2,$0,$2
	sll	$2,$2,24
	sra	$2,$2,24
	dsll	$2,$2,56
	.set	noreorder
	.set	nomacro
	j	$31
	dsra	$2,$2,56
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(s) # high
	ld	$15,%lo(s)($15)
	dsll	$15,$15,32
	dsra	$15,$15,32
	sll	$15,$15,11
	sra	$15,$15,23
	nor	$15,$0,$15
	lui	$14,%hi(gs) # high
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$15,%lo(gs)($14)
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
