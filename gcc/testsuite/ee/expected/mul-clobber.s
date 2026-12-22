	.file	1 "mul-clobber.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "mul-clobber.c"
	.ent	f1
f1:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	mult	$2,$4,$5
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$31,16($sp)
	addu	$16,$2,$5
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	g
	move	$5,$0
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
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
	move	$3,$4
	lw	$2,0($3)
	move	$4,$5
	lw	$5,4($3)
	addu	$2,$2,-1
	mult	$2,$5
	mflo	$3
	#nop
	#nop
	mfhi	$2
	#nop
	dsll	$3,$3,32
	dsll	$2,$2,32
	dsrl	$3,$3,32
	or	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	g
	move	$5,$2
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$4,$5
	move	$5,$0
	addu	$4,$2,$6
	.set	noreorder
	.set	nomacro
	j	g
	move	$4,$4
	.set	macro
	.set	reorder

	.end	f3
