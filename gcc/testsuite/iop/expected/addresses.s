	.file	1 "addresses.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	p
	.ent	p
p:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	la	$2,x
	j	$31
	.end	p
	.align	2
	.globl	load
	.ent	load
load:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$3,$4,2
	lw	$2,x
	lw	$3,tab($3)
	#nop
	addu	$2,$2,$3
	lw	$3,tab+12
	lb	$4,s($4)
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

	.end	load
	.align	2
	.globl	store
	.ent	store
store:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,2
	sw	$5,x
	sw	$5,tab($4)
	sb	$5,s+2
	j	$31
	.end	store
