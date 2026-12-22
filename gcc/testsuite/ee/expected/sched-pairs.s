	.file	1 "sched-pairs.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	l.s	$f0,0($5)
	subu	$sp,$sp,32
	l.s	$f1,4($5)
	mul.s	$f0,$f0,$f12
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$31,16($sp)
	sll	$16,$4,2
	addu	$16,$16,$4
	sw	$0,12($5)
	add.s	$f0,$f0,$f1
	lw	$15,8($6)
	sw	$0,16($6)
	move	$17,$6
	addu	$16,$16,$15
	sw	$16,12($6)
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	g
	s.s	$f0,8($5)
	.set	macro
	.set	reorder

	lw	$15,20($17)
	ld	$31,16($sp)
	addu	$16,$16,$15
	ld	$17,8($sp)
	move	$2,$16
	ld	$16,0($sp)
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
	.globl	h
	.ent	h
h:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	ld	$15,16($7)
	.set	noat
	pmfhl.lw	$at
	move	$5,$at
	.set	at
	move $4,$4
	daddu	$5,$6,$5
	daddu	$5,$5,$15
	sd	$4,8($7)
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$5
	.set	macro
	.set	reorder

	.end	h
	.size	h, .-h
