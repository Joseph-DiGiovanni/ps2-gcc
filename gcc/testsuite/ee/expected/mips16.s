	.file	1 "mips16.c"
	.section .mdebug.eabi64
	.previous
	.set	mips16
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	f1
	.ent	f1
f1:
	.frame	$17,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80020000,-8
	.fmask	0x00000000,0
	addu	$sp,$sp,-16
	addu	$4,1
	sd	$17,0($sp)
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$17,$sp
	.set	macro
	.set	reorder

	move	$sp,$17
	ld	$17,0($sp)
	ld	$7,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$7
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
	.align	2
	.globl	f2
	.ent	f2
f2:
	.frame	$17,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x00020000,-16
	.fmask	0x00000000,0
	mult	$4,$5
	addu	$sp,$sp,-16
	sd	$17,0($sp)
	move	$17,$sp
	mflo	$2
	#nop
	#nop
	move	$sp,$17
	ld	$17,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.globl	f3
	.ent	f3
f3:
	.frame	$17,32,$31		# vars= 0, regs= 3/0, args= 16, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	addu	$sp,$sp,-48
	sd	$17,24($sp)
	addu	$17,$sp,16
	lw	$2,48($17)
	lw	$3,56($17)
	sd	$16,16($sp)
	sd	$31,32($sp)
	sw	$2,0($sp)
	.set	noreorder
	.set	nomacro
	jal	f4
	sw	$3,8($sp)
	.set	macro
	.set	reorder

	addu	$2,1
	move	$sp,$17
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$7,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$7
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f3
