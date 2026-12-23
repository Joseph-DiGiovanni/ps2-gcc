	.file	1 "va-start-undeclared.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.text
	.ent	f1
f1:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	s.s	$f19,36($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	lw	$2,0
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	li	$2,1			# 0x1
	s.s	$f19,36($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	j	$31
	.end	f3
