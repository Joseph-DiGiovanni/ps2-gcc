	.file	1 "frame-index-const.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.text
	.file	2 "frame-index-const.c"
	.ent	f
f:
	.frame	$sp,368,$31		# vars= 368, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,72			# 0x48
	subu	$sp,$sp,368
	mult	$5,$5,$2
	li.s	$f0,2.00000000000000000000e0
	addu	$2,$sp,$5
	move	$3,$2
	addu	$2,$2,4
	addu	$5,$3,64
	s.s	$f0,0($2)
	s.s	$f0,184($sp)
$L3:
	ld	$2,0($3)
	ld	$6,8($3)
	ld	$7,16($3)
	ld	$8,24($3)
	sd	$2,0($4)
	sd	$6,8($4)
	sd	$7,16($4)
	sd	$8,24($4)
	addu	$3,$3,32
	addu	$4,$4,32
	.set	noreorder
	nop
	.set	reorder
	bne	$3,$5,$L3
	ld	$2,0($3)
	sd	$2,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,368
	.set	macro
	.set	reorder

	.end	f
