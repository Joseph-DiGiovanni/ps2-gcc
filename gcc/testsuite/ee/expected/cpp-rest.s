	.file	1 "cpp-rest.c"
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
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$4,1			# 0x1
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	p
	li	$5,2			# 0x2
	.set	macro
	.set	reorder

	li	$4,1			# 0x1
	ld	$31,0($sp)
	li	$5,2			# 0x2
	li	$6,3			# 0x3
	.set	noreorder
	.set	nomacro
	j	p
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f
	.globl	s
	.sdata
	.align	3
$LC0:
	.ascii	"x\000"
	.align	2
	.type	 s,@object
	.size	 s,4
s:
	.word	$LC0
	.globl	t
	.align	3
$LC1:
	.ascii	"1 ,\000"
	.align	2
	.type	 t,@object
	.size	 t,4
t:
	.word	$LC1
	.globl	u
	.align	2
	.type	 u,@object
	.size	 u,4
u:
	.word	$LC1
	.globl	v
	.align	3
$LC2:
	.ascii	"1 ,2, 3\000"
	.align	2
	.type	 v,@object
	.size	 v,4
v:
	.word	$LC2
