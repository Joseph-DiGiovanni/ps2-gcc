	.file	1 "sched-asm.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,96,$31		# vars= 64, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$18,80($sp)
	sd	$16,64($sp)
	sd	$17,72($sp)
	move	$18,$4
	sd	$31,88($sp)
	move	$16,$6
	move	$17,$5
	.set	noreorder
	.set	nomacro
	jal	clear
	move	$4,$sp
	.set	macro
	.set	reorder

	l.s	$f2,8($16)
	l.s	$f0,0($16)
	l.s	$f1,4($16)
	s.s	$f0,0($sp)
	s.s	$f1,20($sp)
	s.s	$f2,40($sp)
 #APP
	#use $18 $17 $sp
 #NO_APP
	ld	$16,64($sp)
	ld	$17,72($sp)
	ld	$18,80($sp)
	ld	$31,88($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
