	.file	1 "attributes.c"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	aligned
	.data
	.align	5
aligned:
	.word	1
	.text
	.align	2
	.globl	get
	.ent	get
get:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$2,pk+1
	j	$31
	.end	get
	.align	2
	.globl	h
	.ent	h
h:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L3
	sw	$31,16($sp)
	.set	macro
	.set	reorder

	jal	nr
$L3:
	lw	$31,16($sp)
	sw	$0,aligned
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	h
	.data
	.align	2
zero_init:
	.word	0
	.text
	.align	2
	.globl	z
	.ent	z
z:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	la	$2,zero_init
	j	$31
	.end	z
	.globl	table
	.rdata
	.align	2
table:
	.word	1
	.word	2
	.word	3

	.comm	pk,5

	.lcomm	unused_var,4
