	.file	1 "complex-return.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	f1
	.ent	f1
f1:
	.frame	$fp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$fp,0($sp)
	sd	$31,8($sp)
	move	$fp,$sp
	jal	foo
	mfc1	$13,$f0
	mfc1	$12,$f1
	move	$15,$13
	ctc2	$12,$vi22
	vnop
	dli	$14,0xffffffffffffffff		# -1
	dsrl	$14,$14,32
	and	$13,$13,$14
	dli	$14,0xffffffffffffffff		# -1
	dsll	$14,$14,32
	and	$15,$15,$14
	or	$15,$15,$13
	dsll	$13,$12,32
	dli	$14,0xffffffffffffffff		# -1
	dsrl	$14,$14,32
	and	$15,$15,$14
	or	$15,$15,$13
	mtc1	$15,$f0
	vwaitq
	cfc2	$15,$vi22
	vnop
	mtc1	$15,$f1
	move	$sp,$fp
	ld	$fp,0($sp)
	ld	$31,8($sp)
	addu	$sp,$sp,16
	j	$31
	.end	f1
	.size	f1, .-f1
	.align	2
	.globl	f2
	.ent	f2
f2:
	.frame	$fp,48,$31		# vars= 16, regs= 3/1, args= 0, extra= 0
	.mask	0xc0010000,-16
	.fmask	0x00100000,-8
	subu	$sp,$sp,48
	sd	$16,16($sp)
	sd	$fp,24($sp)
	sd	$31,32($sp)
	s.s	$f20,40($sp)
	move	$fp,$sp
	jal	foo
	mfc1	$13,$f0
	mfc1	$12,$f1
	move	$15,$13
	mtc1	$12,$f20
	dli	$14,0xffffffffffffffff		# -1
	dsrl	$14,$14,32
	and	$13,$13,$14
	dli	$14,0xffffffffffffffff		# -1
	dsll	$14,$14,32
	and	$15,$15,$14
	or	$15,$15,$13
	dsll	$13,$12,32
	dli	$14,0xffffffffffffffff		# -1
	dsrl	$14,$14,32
	and	$15,$15,$14
	or	$15,$15,$13
	mtc1	$15,$f12
	jal	fptodp
	move	$16,$2
	mov.s	$f12,$f20
	jal	fptodp
	move	$15,$2
	sd	$16,0($fp)
	sd	$15,8($fp)
	ld	$15,0($fp)
	sd	$15,r
	ld	$15,8($fp)
	sd	$15,i
	move	$sp,$fp
	ld	$16,16($sp)
	ld	$fp,24($sp)
	ld	$31,32($sp)
	l.s	$f20,40($sp)
	addu	$sp,$sp,48
	j	$31
	.end	f2
	.size	f2, .-f2
	.align	2
	.globl	f3
	.ent	f3
f3:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$fp,16($sp)
	sd	$31,24($sp)
	move	$fp,$sp
	jal	foo
	s.s	$f0,0($fp)
	s.s	$f1,4($fp)
	la	$15,g+4
	l.s	$f1,0($fp)
	l.s	$f0,0($fp)
	add.s	$f0,$f1,$f0
	s.s	$f0,g
	l.s	$f1,4($fp)
	l.s	$f0,4($fp)
	add.s	$f0,$f1,$f0
	s.s	$f0,0($15)
	move	$sp,$fp
	ld	$fp,16($sp)
	ld	$31,24($sp)
	addu	$sp,$sp,32
	j	$31
	.end	f3
	.size	f3, .-f3
	.align	2
	.globl	f4
	.ent	f4
f4:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$fp,16($sp)
	sd	$31,24($sp)
	move	$fp,$sp
	sw	$0,0($fp)
	jal	foo
	mfc1	$13,$f0
	mfc1	$12,$f1
	move	$15,$13
	sw	$12,4($fp)
	dli	$14,0xffffffffffffffff		# -1
	dsrl	$14,$14,32
	and	$13,$13,$14
	dli	$14,0xffffffffffffffff		# -1
	dsll	$14,$14,32
	and	$15,$15,$14
	or	$15,$15,$13
	dsll	$13,$12,32
	dli	$14,0xffffffffffffffff		# -1
	dsrl	$14,$14,32
	and	$15,$15,$14
	or	$15,$15,$13
	la	$14,g+4
	l.s	$f0,g
	l.s	$f1,0($14)
	mfc1	$13,$f1
	sw	$13,8($fp)
	mtc1	$15,$f1
	c.eq.s	$f1,$f0
	bc1t	$L6
	b	$L5
$L6:
	lw	$13,4($fp)
	mtc1	$13,$f0
	lw	$13,8($fp)
	mtc1	$13,$f1
	c.eq.s	$f0,$f1
	bc1t	$L7
	b	$L5
$L7:
	li	$13,1			# 0x1
	sw	$13,0($fp)
$L5:
	lw	$15,0($fp)
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	ld	$31,24($sp)
	addu	$sp,$sp,32
	j	$31
	.end	f4
	.size	f4, .-f4
	.align	2
	.globl	f5
	.ent	f5
f5:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$fp,16($sp)
	sd	$31,24($sp)
	move	$fp,$sp
	jal	foo
	s.s	$f0,0($fp)
	s.s	$f1,4($fp)
	l.s	$f0,4($fp)
	move	$sp,$fp
	ld	$fp,16($sp)
	ld	$31,24($sp)
	addu	$sp,$sp,32
	j	$31
	.end	f5
	.size	f5, .-f5
