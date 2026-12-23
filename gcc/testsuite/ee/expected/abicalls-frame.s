	.file	1 "abicalls-frame.c"
	.section .mdebug.eabi64
	.previous
	.abicalls
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.text
	.ent	f1
f1:
	.frame	$sp,40,$31		# vars= 0, regs= 1/0, args= 0, extra= 16
	.mask	0x90000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,40
	sd	$28,16($sp)
	sd	$31,24($sp)
	.set	noat
	lui	$1,%hi(%neg(%gp_rel(f1)))
	addiu	$1,$1,%lo(%neg(%gp_rel(f1)))
	daddu	$gp,$1,$25
	.set	at
	la	$25,g
	jal	$31,$25
	addu	$2,$2,1
	ld	$28,16($sp)
	ld	$31,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,40
	.set	macro
	.set	reorder

	.end	f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,48,$31		# vars= 0, regs= 2/0, args= 0, extra= 16
	.mask	0x90010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,16($sp)
	sd	$28,24($sp)
	sd	$31,32($sp)
	.set	noat
	lui	$1,%hi(%neg(%gp_rel(f2)))
	addiu	$1,$1,%lo(%neg(%gp_rel(f2)))
	daddu	$gp,$1,$25
	.set	at
	move	$16,$4
	la	$25,g
	jal	$31,$25
	addu	$2,$2,$16
	ld	$16,16($sp)
	ld	$28,24($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,64,$31		# vars= 0, regs= 4/0, args= 0, extra= 16
	.mask	0x90070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$16,16($sp)
	sd	$17,24($sp)
	sd	$18,32($sp)
	sd	$28,40($sp)
	sd	$31,48($sp)
	.set	noat
	lui	$1,%hi(%neg(%gp_rel(f3)))
	addiu	$1,$1,%lo(%neg(%gp_rel(f3)))
	daddu	$gp,$1,$25
	.set	at
	move	$16,$5
	move	$18,$4
	la	$25,g
	jal	$31,$25
	move	$4,$16
	move	$17,$2
	la	$25,g
	jal	$31,$25
	addu	$17,$17,$2
	addu	$2,$17,$18
	ld	$16,16($sp)
	ld	$17,24($sp)
	ld	$18,32($sp)
	ld	$28,40($sp)
	ld	$31,48($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f3
