	.file	1 "decl-messages.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	g1
	.file	2 "decl-messages.c"
	.ent	g1
g1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	g1
	.p2align 3
	.globl	g2
	.ent	g2
g2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	g2
	.data
	.align	3
	.type	 t.9,@object
t.9:
	.word	$L5
	.text
	.p2align 3
	.globl	h1
	.ent	h1
h1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(t.9) # high
	lui	$3,%hi(sink) # high
	addiu	$2,$2,%lo(t.9) # low
	sw	$2,%lo(sink)($3)
$L5:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	h1
	.data
	.align	3
	.type	 t.13,@object
t.13:
	.word	$L7
	.text
	.p2align 3
	.globl	h2
	.ent	h2
h2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
$L7:
	j	$31
	.end	h2
	.p2align 3
	.globl	h3
	.ent	h3
h3:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	h1
	move	$4,$0
	.set	macro
	.set	reorder

	move	$16,$2
	.set	noreorder
	.set	nomacro
	jal	h2
	move	$4,$0
	.set	macro
	.set	reorder

	addu	$2,$16,$2
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	h3
