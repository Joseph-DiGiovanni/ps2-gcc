	.file	1 "extend.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	s
	.ent	s
s:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,16
	sra	$4,$4,16
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	s
	.size	s, .-s
	.align	2
	.p2align 3,,7
	.globl	c
	.ent	c
c:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,24
	sra	$4,$4,24
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	c
	.size	c, .-c
	.align	2
	.p2align 3,,7
	.globl	u
	.ent	u
u:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	andi	$4,$4,0x00ff
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	u
	.size	u, .-u
	.align	2
	.p2align 3,,7
	.globl	w
	.ent	w
w:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move $4,$4
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	w
	.size	w, .-w
	.align	2
	.p2align 3,,7
	.globl	z
	.ent	z
z:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dsll	$4,$4,32
	dsrl	$4,$4,32
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	z
	.size	z, .-z
	.align	2
	.p2align 3,,7
	.globl	m
	.ent	m
m:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	dsll	$2,$4,1
	.set	macro
	.set	reorder

	.end	m
	.size	m, .-m
	.align	2
	.p2align 3,,7
	.globl	same
	.ent	same
same:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,24
	sll	$5,$5,24
	sra	$5,$5,24
	sra	$4,$4,24
	xor	$4,$4,$5
	sltu	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	same
	.size	same, .-same
	.align	2
	.p2align 3,,7
	.globl	store
	.ent	store
store:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$5,$5,24
	sra	$5,$5,24
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$5,0($4)
	.set	macro
	.set	reorder

	.end	store
	.size	store, .-store
	.align	2
	.p2align 3,,7
	.globl	inc
	.ent	inc
inc:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$2,$4,16
	sra	$2,$2,16
	addu	$15,$2,1
	sll	$2,$15,16
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,16
	.set	macro
	.set	reorder

	.end	inc
	.size	inc, .-inc
	.align	2
	.p2align 3,,7
	.globl	trunc
	.ent	trunc
trunc:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,24
	sra	$4,$4,24
	addu	$4,$4,$5
	sll	$4,$4,24
	sra	$4,$4,24
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	trunc
	.size	trunc, .-trunc
	.align	2
	.p2align 3,,7
	.globl	low
	.ent	low
low:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dsll	$4,$4,32
	dsrl	$4,$4,32
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	low
	.size	low, .-low
