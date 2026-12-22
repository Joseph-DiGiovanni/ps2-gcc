	.file	1 "cond-madd.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6
	slt	$4,$4,5
	madd	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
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
	mult	$6,$6
	slt	$4,$4,5
	madd	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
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
	slt	$4,$4,5
	addu	$5,$5,$6
	movn	$6,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	slt	$15,$4,5
	move	$2,$0
	movn	$2,$5,$15
	slt	$6,$6,$4
	addu	$5,$2,$5
	addu	$2,$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	movz	$2,$5,$6
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6,$6
	lui	$15,%hi(gi) # high
	slt	$4,$4,5
	sw	$6,%lo(gi)($15)
	addu	$5,$5,$6
	movn	$6,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6
	slt	$4,$4,5
	madd	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
	.align	2
	.p2align 3,,7
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6
	slt	$4,$4,5
	madd	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
	.align	2
	.p2align 3,,7
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6,$6
	slt	$4,$4,5
	subu	$5,$6,$5
	movn	$6,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	f8
	.size	f8, .-f8
	.align	2
	.p2align 3,,7
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6,$6
	slt	$4,$4,5
	movz	$5,$0,$4
	addu	$6,$6,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	f9
	.size	f9, .-f9
	.align	2
	.p2align 3,,7
	.globl	g1
	.ent	g1
g1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6
	slt	$4,$4,5
	lui	$15,%hi(gi) # high
	madd	$4,$4,$5
	sw	$4,%lo(gi)($15)
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	g1
	.size	g1, .-g1
	.align	2
	.p2align 3,,7
	.globl	h1
	.ent	h1
h1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	madd	$6,$6,$7
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	h1
	.size	h1, .-h1
	.align	2
	.p2align 3,,7
	.globl	h2
	.ent	h2
h2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$4,$5
	mult1	$6,$6,$7
	subu	$4,$4,$6
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	h2
	.size	h2, .-h2
	.align	2
	.p2align 3,,7
	.globl	h3
	.ent	h3
h3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	madd	$6,$6,$7
	addu	$6,$6,$8
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	h3
	.size	h3, .-h3
	.align	2
	.p2align 3,,7
	.globl	h4
	.ent	h4
h4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	madd	$7,$7,$8
	addu	$7,$7,$6
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$7
	.set	macro
	.set	reorder

	.end	h4
	.size	h4, .-h4
	.align	2
	.p2align 3,,7
	.globl	h5
	.ent	h5
h5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	madd	$0,$6,$7
	.set	noat
	pmfhl.lw	$at
	move	$2,$at
	.set	at
	j	$31
	.end	h5
	.size	h5, .-h5
	.align	2
	.p2align 3,,7
	.globl	h6
	.ent	h6
h6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6
	slt	$4,$4,5
	xori	$4,$4,0x0
	.set	noat
	pmfhl.lw	$at
	move	$6,$at
	.set	at
	daddu	$15,$5,$6
	movn	$6,$15,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	h6
	.size	h6, .-h6
	.align	2
	.p2align 3,,7
	.globl	h7
	.ent	h7
h7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6
	slt	$4,$4,5
	xori	$4,$4,0x0
	.set	noat
	pmfhl.lw	$at
	move	$6,$at
	.set	at
	daddu	$15,$5,$6
	movn	$6,$15,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	h7
	.size	h7, .-h7
	.align	2
	.p2align 3,,7
	.globl	h8
	.ent	h8
h8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mov.s	$f0,$f12
	slt	$4,$4,5
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L42
	mul.s	$f12,$f13,$f13
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f12
	.set	macro
	.set	reorder

$L42:
	mtc1	$0,$f0
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	h8
	.size	h8, .-h8
	.align	2
	.p2align 3,,7
	.globl	h9
	.ent	h9
h9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$15,$4,$5
	mult1	$2,$6,$6
	slt	$4,$4,5
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L45
	addu	$5,$5,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$15
	.set	macro
	.set	reorder

$L45:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$15
	.set	macro
	.set	reorder

	.end	h9
	.size	h9, .-h9
	.align	2
	.p2align 3,,7
	.globl	i1
	.ent	i1
i1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6,$6
	addu	$5,$5,$6
	movn	$6,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.end	i1
	.size	i1, .-i1
	.align	2
	.p2align 3,,7
	.globl	i2
	.ent	i2
i2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$2,$6,3
	xori	$4,$4,0x3
	subu	$2,$2,$6
	addu	$5,$5,$2
	.set	noreorder
	.set	nomacro
	j	$31
	movz	$2,$5,$4
	.set	macro
	.set	reorder

	.end	i2
	.size	i2, .-i2
	.align	2
	.p2align 3,,7
	.globl	i3
	.ent	i3
i3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$15,$6,$6
	slt	$4,$4,5
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L56
	move	$2,$15
	.set	macro
	.set	reorder

	addu	$2,$5,$15
$L56:
	j	$31
	.end	i3
	.size	i3, .-i3
	.align	2
	.p2align 3,,7
	.globl	i4
	.ent	i4
i4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	slt	$4,$4,5
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L58
	mult	$15,$6,$6
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$5,$15
	.set	macro
	.set	reorder

$L58:
	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$0,$15
	.set	macro
	.set	reorder

	.end	i4
	.size	i4, .-i4
	.align	2
	.p2align 3,,7
	.globl	i5
	.ent	i5
i5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6
	sltu	$4,$4,5
	madd	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	i5
	.size	i5, .-i5
	.align	2
	.p2align 3,,7
	.globl	i6
	.ent	i6
i6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$6,$6,$6
	slt	$4,$4,5
	subu	$5,$5,$6
	subu	$6,$0,$6
	movz	$5,$6,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$5
	.set	macro
	.set	reorder

	.end	i6
	.size	i6, .-i6
