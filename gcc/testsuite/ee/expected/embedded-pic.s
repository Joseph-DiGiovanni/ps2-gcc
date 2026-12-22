	.file	1 "embedded-pic.i"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	c1
	.sdata
	.align	2
	.type	 c1,@object
	.size	 c1,4
c1:
	.word	3
	.text
	.p2align 3
	.globl	f1
	.text
	.file	2 "embedded-pic.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$2,$4,1
	sw	$2,s1
	j	h
	.end	f1
	.p2align 3
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$2,$4,1
	sw	$2,g1
	j	h
	.end	f2
	.p2align 3
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$2,$4,1
	sw	$2,e1
	j	h
	.end	f3
	.p2align 3
	.globl	f4
	.text
	.ent	f4
f4:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	mov.s	$f0,$f12
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L7
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	jal	k
	l.s	$f0,sf
$L7:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.text
	.ent	f5
f5:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	m
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L9
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	lw	$2,s1
	b	$L11
	.p2align 2
$L9:
	.set	noreorder
	.set	nomacro
	jal	m
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	lw	$3,s1
	#nop
	addu	$2,$2,$3
	ld	$31,0($sp)
$L11:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f5
	.p2align 3
	.globl	f6
	.text
	.ent	f6
f6:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	.set	noreorder
	.set	nomacro
	b	$L13
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	.p2align 3
$L15:
	lw	$2,g1
	#nop
	sw	$2,s1
$L13:
	lw	$4,s1
	jal	m
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L15
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	li	$2,3			# 0x3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f6
	.section	.sbss
s1:
	.align	2
	.space	4
	.previous

	.comm	g1,4,4
	.section	.sbss
sf:
	.align	2
	.space	4
	.previous

	.extern	e1, 4
