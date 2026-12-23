	.file	1 "arg-pointer.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	f1
	.text
	.ent	f1
f1:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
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
	s.s	$f19,36($sp)
	lw	$2,96($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f1
	.align	2
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,48,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-40
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,0($sp)
	sd	$31,8($sp)
	s.s	$f12,16($sp)
	s.s	$f13,20($sp)
	s.s	$f14,24($sp)
	s.s	$f15,28($sp)
	s.s	$f16,32($sp)
	s.s	$f17,36($sp)
	s.s	$f18,40($sp)
	s.s	$f19,44($sp)
	addu	$16,$sp,56
	.set	noreorder
	.set	nomacro
	jal	k
	move	$4,$16
	.set	macro
	.set	reorder

	lw	$2,0($16)
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	k
	addu	$4,$sp,16
	.set	macro
	.set	reorder

	lw	$2,16($sp)
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f3
	.align	2
	.globl	f4
	.text
	.ent	f4
f4:
	.frame	$sp,64,$31		# vars= 48, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$31,48($sp)
	ldl	$2,7($4)
	ldr	$2,0($4)
	ldl	$3,15($4)
	ldr	$3,8($4)
	ldl	$5,23($4)
	ldr	$5,16($4)
	ldl	$6,31($4)
	ldr	$6,24($4)
	sdl	$2,7($sp)
	sdr	$2,0($sp)
	sdl	$3,15($sp)
	sdr	$3,8($sp)
	sdl	$5,23($sp)
	sdr	$5,16($sp)
	sdl	$6,31($sp)
	sdr	$6,24($sp)
	lw	$2,32($4)
	sw	$2,32($sp)
	.set	noreorder
	.set	nomacro
	jal	k
	move	$4,$sp
	.set	macro
	.set	reorder

	lw	$2,4($sp)
	ld	$31,48($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f4
	.align	2
	.globl	f5
	.text
	.ent	f5
f5:
	.frame	$sp,112,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-104
	.fmask	0x00000000,0
	subu	$sp,$sp,112
	sd	$16,0($sp)
	sd	$31,8($sp)
	sd	$5,56($sp)
	sd	$6,64($sp)
	sd	$7,72($sp)
	sd	$8,80($sp)
	sd	$9,88($sp)
	sd	$10,96($sp)
	sd	$11,104($sp)
	s.s	$f12,24($sp)
	s.s	$f13,28($sp)
	s.s	$f14,32($sp)
	s.s	$f15,36($sp)
	s.s	$f16,40($sp)
	s.s	$f17,44($sp)
	s.s	$f18,48($sp)
	s.s	$f19,52($sp)
	addu	$16,$sp,56
	.set	noreorder
	.set	nomacro
	jal	k
	move	$4,$16
	.set	macro
	.set	reorder

	lw	$2,0($16)
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f5
	.align	2
	.globl	f6
	.text
	.ent	f6
f6:
	.frame	$sp,40112,$31		# vars= 40000, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-104
	.fmask	0x00000000,0
	li	$12,40112			# 0x9cb0
	subu	$sp,$sp,$12
	addu	$13,$12,$sp
	sd	$16,-112($13)
	sd	$31,-104($13)
	sd	$5,40056($sp)
	sd	$6,40064($sp)
	sd	$7,40072($sp)
	sd	$8,40080($sp)
	sd	$9,40088($sp)
	sd	$10,40096($sp)
	sd	$11,40104($sp)
	s.s	$f12,40024($sp)
	s.s	$f13,40028($sp)
	s.s	$f14,40032($sp)
	s.s	$f15,40036($sp)
	s.s	$f16,40040($sp)
	s.s	$f17,40044($sp)
	s.s	$f18,40048($sp)
	s.s	$f19,40052($sp)
	la $16,40056($sp)
	.set	noreorder
	.set	nomacro
	jal	k
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	k
	move	$4,$16
	.set	macro
	.set	reorder

	lw	$2,0($16)
	li	$12,40112			# 0x9cb0
	addu	$13,$12,$sp
	ld	$16,-112($13)
	ld	$31,-104($13)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,$12
	.set	macro
	.set	reorder

	.end	f6
