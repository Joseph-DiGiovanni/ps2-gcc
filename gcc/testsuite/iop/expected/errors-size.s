	.file	1 "errors-size.c"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	a
	.data
	.align	2
a:
	.word	1
	.text
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$0
	.set	macro
	.set	reorder

	andi	$2,$2,0x001f
	sll	$2,$2,2
	lw	$2,g($2)
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	f
	.align	2
	.globl	h
	.ent	h
h:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$0
	.set	macro
	.set	reorder

	sll	$2,$2,3
	lw	$31,16($sp)
	srl	$2,$2,3
	sb	$0,v($2)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	h

	.comm	g,4

	.comm	v,10
