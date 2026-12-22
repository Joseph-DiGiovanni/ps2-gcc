	.file	1 "cpp.c"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	x1
	.data
	.align	2
x1:
	.word	6
	.globl	s
	.rdata
	.align	2
$LC0:
	.ascii	"ab \"q\\n\" 'c'\000"
	.data
	.align	2
s:
	.word	$LC0
	.globl	file
	.rdata
	.align	2
$LC1:
	.ascii	"cpp.c\000"
	.data
	.align	2
file:
	.word	$LC1
	.text
	.align	2
	.globl	t
	.ent	t
t:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	y
	move	$4,$0
	.set	macro
	.set	reorder

	move	$4,$0
	li	$5,1			# 0x00000001
	.set	noreorder
	.set	nomacro
	jal	y
	li	$6,2			# 0x00000002
	.set	macro
	.set	reorder

	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	t
	.globl	l
	.data
	.align	2
l:
	.word	100

	.comm	w,4
