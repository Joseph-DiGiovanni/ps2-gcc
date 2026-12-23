	.file	1 "reload-stored-value.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.text
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	lw	$2,gs
	sd	$16,0($sp)
	move	$16,$7
	sd	$17,8($sp)
	move	$17,$6
	sd	$31,24($sp)
	sll	$5,$16,3
	sd	$18,16($sp)
	move	$4,$16
	lb	$3,10($2)
	#nop
	mult	$3,$5
	mflo	$5
	#nop
	.set	noreorder
	.set	nomacro
	jal	g
	lh	$18,8($2)
	.set	macro
	.set	reorder

	div	$0,$16,$17
	move	$4,$16
	.set	noreorder
	beql	$17,$0,1f
	break	7
1:
	.set	reorder
	mflo	$2
	#nop
	#nop
	div	$0,$2,$18
	mfhi	$5
	#nop
	jal	g
	move	$2,$18
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$31,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f

	.extern	gs, 4
