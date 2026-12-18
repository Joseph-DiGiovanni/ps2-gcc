	.file	1 "load-motion.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.text
	.file	2 "load-motion.c"
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$4,$L13
	move	$5,$4
	.set	macro
	.set	reorder

	lw	$7,a
	lw	$6,b
	slt	$4,$4,5
	lw	$3,c
	addu	$7,$7,1
	.p2align 3
$L12:
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L5
	addu	$6,$6,2
	.set	macro
	.set	reorder

	sll	$2,$3,1
	addu	$3,$2,$3
$L5:
	addu	$5,$5,-1
	.set	noreorder
	.set	nomacro
	bnel	$5,$0,$L12
	addu	$7,$7,1
	.set	macro
	.set	reorder

	sw	$3,c
	sw	$6,b
	sw	$7,a
$L13:
	j	$31
	.end	f
	.p2align 3
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L15
	lw	$3,a
	.set	macro
	.set	reorder

	sw	$4,a
$L15:
	lw	$2,a
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$2
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	h
	.text
	.ent	h
h:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$4,$L25
	lw	$2,s
	.set	macro
	.set	reorder

	lw	$3,s+4
	.p2align 3
$L23:
	addu	$3,$3,3
	addu	$4,$4,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$4,$0,$L23
	sw	$3,s+4
$L25:
	j	$31
	.end	h

	.comm	a,4,4

	.comm	b,4,4

	.comm	c,4,4

	.comm	s,8,8
