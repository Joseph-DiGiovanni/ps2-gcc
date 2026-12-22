	.file	1 "frame-or.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "frame-or.c"
	.ent	f1
f1:
	.frame	$sp,192,$31		# vars= 144, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,192
	sd	$31,176($sp)
	sd	$17,160($sp)
	sd	$16,144($sp)
	move	$16,$5
	.set	noreorder
	.set	nomacro
	blez	$16,$L3
	move	$17,$0
	.set	macro
	.set	reorder

	jal	g
$L3:
	li	$2,12			# 0xc
	move	$6,$0
	mult	$6,$6,$2
	addu	$2,$sp,64
	move	$4,$sp
	li	$5,39			# 0x27
	or	$6,$2,$6
	.set	noreorder
	.set	nomacro
	jal	g
	move	$7,$17
	.set	macro
	.set	reorder

	sll	$2,$16,1
	addu	$2,$sp,$2
	lh	$2,44($2)
	ld	$31,176($sp)
	ld	$17,160($sp)
	ld	$16,144($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,192
	.set	macro
	.set	reorder

	.end	f1
