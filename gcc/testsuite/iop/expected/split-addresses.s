	.file	1 "split-addresses.c"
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
	lui	$2,%hi(x) # high
	.set	noreorder
	.set	nomacro
	j	$31
	addiu	$2,$2,%lo(x) # low
	.set	macro
	.set	reorder

	.end	p
	.align	2
	.globl	load
	.ent	load
load:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(x) # high
	lui	$5,%hi(tab) # high
	addiu	$5,$5,%lo(tab) # low
	sll	$3,$4,2
	addu	$3,$3,$5
	lw	$2,%lo(x)($2)
	lw	$3,0($3)
	#nop
	addu	$2,$2,$3
	lui	$3,%hi(s) # high
	addiu	$3,$3,%lo(s) # low
	addu	$4,$4,$3
	lw	$3,12($5)
	lb	$4,0($4)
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
	lui	$2,%hi(x) # high
	sw	$5,%lo(x)($2)
	lui	$2,%hi(tab) # high
	addiu	$2,$2,%lo(tab) # low
	sll	$4,$4,2
	addu	$4,$4,$2
	lui	$2,%hi(s+2) # high
	sw	$5,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$5,%lo(s+2)($2)
	.set	macro
	.set	reorder

	.end	store
