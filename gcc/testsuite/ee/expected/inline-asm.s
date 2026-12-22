	.file	1 "inline-asm.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x00010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $16,16($sp)
	sw	$5,0($sp)
 #APP
	#NAME $4 $4 5 0($sp)
 #NO_APP
	lq $16,16($sp)
	move	$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
	.align	2
	.p2align 3,,7
	.globl	m
	.ent	m
m:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	#use 12($4)
 #NO_APP
	j	$31
	.end	m
	.size	m, .-m
