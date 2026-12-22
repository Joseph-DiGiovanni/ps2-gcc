	.file	1 "short-double-varargs.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,128,$31		# vars= 16, regs= 1/1, args= 0, extra= 0
	.mask	0x80000000,-112
	.fmask	0x00100000,-104
	subu	$sp,$sp,128
	li	$14,32			# 0x20
	sd	$6,80($sp)
	move	$4,$10
	sd	$5,72($sp)
	lh	$15,82($sp)
	sd	$7,88($sp)
	mtc1	$15,$f0
	lw	$13,72($sp)
	cvt.s.w $f0,$f0
	lw	$15,88($sp)
	s.s	$f20,24($sp)
	sll	$13,$13,2
	addu	$13,$13,$15
	sd	$31,16($sp)
	li	$15,24			# 0x18
	sd	$8,96($sp)
	add.s	$f20,$f13,$f0
	sd	$10,112($sp)
	sd	$9,104($sp)
	sd	$11,120($sp)
	s.s	$f14,48($sp)
	s.s	$f15,52($sp)
	s.s	$f16,56($sp)
	s.s	$f17,60($sp)
	s.s	$f18,64($sp)
	s.s	$f19,68($sp)
	sb	$15,13($sp)
	sb	$14,12($sp)
	s.s	$f13,44($sp)
	lwc1	$f1,96($sp)
	lwc1	$f0,0($13)
	cvt.s.w $f1,$f1
	cvt.s.w $f0,$f0
	add.s	$f20,$f20,$f0
	.set	noreorder
	.set	nomacro
	jal	__floatdisf
	add.s	$f20,$f20,$f1
	.set	macro
	.set	reorder

	add.s	$f20,$f20,$f0
	ld	$31,16($sp)
	mov.s	$f0,$f20
	l.s	$f20,24($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,128
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
	.align	2
	.p2align 3,,7
	.globl	g
	.ent	g
g:
	.frame	$sp,48,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	s.s	$f12,16($sp)
	addu	$15,$sp,48
	s.s	$f13,20($sp)
	lw	$2,0($15)
	s.s	$f14,24($sp)
	s.s	$f15,28($sp)
	s.s	$f16,32($sp)
	s.s	$f17,36($sp)
	s.s	$f18,40($sp)
	s.s	$f19,44($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	g
	.size	g, .-g
