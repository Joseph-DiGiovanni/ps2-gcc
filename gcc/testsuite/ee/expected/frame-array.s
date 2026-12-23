	.file	1 "frame-array.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	load
	.text
	.ent	load
load:
	.frame	$sp,192,$31		# vars= 176, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,192
	move	$5,$0
	sd	$16,176($sp)
	move	$16,$4
	move	$4,$sp
	sd	$31,184($sp)
	.set	noreorder
	.set	nomacro
	jal	fill
	sll	$16,$16,2
	.set	macro
	.set	reorder

	addu	$16,$16,$sp
	ld	$31,184($sp)
	lw	$2,152($16)
	ld	$16,176($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,192
	.set	macro
	.set	reorder

	.end	load
	.align	2
	.p2align 3,,7
	.globl	store
	.text
	.ent	store
store:
	.frame	$sp,448,$31		# vars= 400, regs= 5/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,448
	sd	$18,416($sp)
	addu	$18,$sp,352
	sd	$16,400($sp)
	move	$16,$4
	sd	$17,408($sp)
	move	$17,$5
	move	$4,$sp
	move	$5,$18
	sd	$19,424($sp)
	sd	$31,432($sp)
	.set	noreorder
	.set	nomacro
	jal	fill
	move	$19,$6
	.set	macro
	.set	reorder

	sll	$16,$16,2
	sll	$17,$17,2
	addu	$16,$16,$sp
	addu	$17,$17,$18
	sw	$19,328($16)
	move	$5,$18
	sw	$19,4($17)
	.set	noreorder
	.set	nomacro
	jal	fill
	move	$4,$sp
	.set	macro
	.set	reorder

	ld	$16,400($sp)
	ld	$17,408($sp)
	ld	$18,416($sp)
	ld	$19,424($sp)
	ld	$31,432($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,448
	.set	macro
	.set	reorder

	.end	store
