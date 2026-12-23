	.file	1 "format-type.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.rdata
	.align	3
$LC0:
	.ascii	"%d %s %d %u %c\000"
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.text
	.ent	f
f:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$2,$4
	sd	$31,0($sp)
	move	$7,$5
	lui	$4,%hi($LC0) # high
	move	$8,$7
	ld	$31,0($sp)
	addiu	$4,$4,%lo($LC0) # low
	move	$5,$2
	move	$9,$6
	.set	noreorder
	.set	nomacro
	j	printf
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f
