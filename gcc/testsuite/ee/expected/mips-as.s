	.file	1 "mips-as.i"
	.set	nobopt
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "mips-as.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(b) # high
	lui	$3,%hi(a+12) # high
	lw	$4,%lo(b)($2)
	lw	$2,%lo(a+12)($3)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(a) # high
	lui	$5,%hi(b) # high
	addiu	$3,$3,%lo(a) # low
	sll	$2,$4,2
	lw	$6,%lo(b)($5)
	addu	$2,$2,$3
	move	$4,$3
	.set	noreorder
	.set	nomacro
	j	h
	sw	$6,0($2)
	.set	macro
	.set	reorder

	.end	f2
	.data
	.align	2
	.type	 s.9,@object
	.size	 s.9,4
s.9:
	.word	0x3fc00000		# 1.5 (float)
	.text
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(s.9) # high
	.set	noreorder
	.set	nomacro
	j	$31
	l.s	$f0,%lo(s.9)($2)
	.set	macro
	.set	reorder

	.end	f3

	.comm	b,4,4
