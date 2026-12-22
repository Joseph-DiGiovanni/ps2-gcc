	.file	1 "float-from-stack.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	ev
	sw	$4,0($sp)
	.set	macro
	.set	reorder

	lw	$15,0($sp)
	ld	$31,16($sp)
	addu	$15,$15,-1
	mtc1	$15,$f0
	sw	$15,0($sp)
	cvt.s.w $f0,$f0
	lui	$15,%hi(gf) # high
	s.s	$f0,%lo(gf)($15)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	move	$15,$5
	sd	$31,16($sp)
	move	$4,$5
	.set	noreorder
	.set	nomacro
	jal	litodp
	sq $15,0($sp)
	.set	macro
	.set	reorder

	lq $15,0($sp)
	lui	$14,%hi(gd) # high
	sd	$2,%lo(gd)($14)
	addu	$15,$15,16
	ld	$31,16($sp)
	mtc1	$15,$f0
	cvt.s.w $f0,$f0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sw	$5,8($sp)
	sd	$4,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	litodp
	lw	$4,8($sp)
	.set	macro
	.set	reorder

	ld	$4,0($sp)
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$5,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgez	$2,$L6
	lw	$15,8($sp)
	.set	macro
	.set	reorder

	lw	$14,8($sp)
	lui	$15,%hi(gu) # high
	sw	$14,%lo(gu)($15)
	lw	$15,8($sp)
$L6:
	ld	$31,16($sp)
	addu	$15,$15,-1
	mtc1	$15,$f0
	sw	$15,8($sp)
	cvt.s.w $f0,$f0
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$14,%hi(gi) # high
	subu	$sp,$sp,32
	lw	$15,%lo(gi)($14)
	andi	$5,$5,0xffff
	sw	$5,0($sp)
	addu	$15,$15,1
	sd	$31,16($sp)
	sw	$15,%lo(gi)($14)
	lw	$15,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L9
	lw	$2,0($sp)
	.set	macro
	.set	reorder

	mtc1	$5,$f12
	.set	noreorder
	.set	nomacro
	jal	ef
	cvt.s.w $f12,$f12
	.set	macro
	.set	reorder

	lui	$15,%hi(gf) # high
	s.s	$f0,%lo(gf)($15)
	lw	$2,0($sp)
$L9:
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.sdata
	.align	2
$LC0:
	.word	1075838976
	.text
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,32,$31		# vars= 16, regs= 1/1, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00100000,-8
	subu	$sp,$sp,32
	lui	$15,%hi(gi) # high
	s.s	$f20,24($sp)
	andi	$5,$5,0x00ff
	sw	$4,%lo(gi)($15)
	mov.s	$f20,$f12
	sd	$31,16($sp)
	li	$15,1			# 0x1
	.set	noreorder
	.set	nomacro
	bne	$5,$15,$L11
	sw	$4,0($sp)
	.set	macro
	.set	reorder

	lui	$14,%hi($LC0) # high
	addiu	$14,$14,%lo($LC0) # low
	l.s	$f0,0($14)
	add.s	$f20,$f12,$f0
$L11:
	jal	ev
	lwc1	$f0,0($sp)
	ld	$31,16($sp)
	cvt.s.w $f0,$f0
	mul.s	$f0,$f20,$f0
	l.s	$f20,24($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
