	.file	1 "pic-offset.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f0
	.ent	f0
f0:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(a) # high
	li	$14,131072			# 0x20000
	addiu	$15,$15,%lo(a) # low
	addu	$15,$15,$14
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,28928($15)
	.set	macro
	.set	reorder

	.end	f0
	.size	f0, .-f0
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(a+160000) # high
	.set	noreorder
	.set	nomacro
	j	$31
	addiu	$2,$2,%lo(a+160000) # low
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
	lui	$15,%hi(a) # high
	sll	$4,$4,2
	addiu	$15,$15,%lo(a) # low
	li	$14,131072			# 0x20000
	addu	$4,$4,$15
	ori	$14,$14,0x7100
	addu	$4,$4,$14
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,0($4)
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(a) # high
	li	$14,131072			# 0x20000
	addiu	$15,$15,%lo(a) # low
	li	$13,3			# 0x3
	addu	$15,$15,$14
	sw	$13,28928($15)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$4,28932($15)
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.section	.bss
a:
	.align	3
	.space	360000
	.previous
