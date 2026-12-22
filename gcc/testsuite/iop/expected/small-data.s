	.file	1 "small-data.c"
gcc2_compiled.:
__gnu_compiled_c:
	.sdata
	.align	2
local:
	.word	5
	.globl	ro
	.align	2
ro:
	.word	3
	.globl	str
	.align	2
$LC0:
	.ascii	"string\000"
	.align	2
str:
	.word	$LC0
	.text
	.align	2
	.globl	f
	.text
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,local
	lw	$3,ext
	lb	$5,big($4)
	addu	$2,$2,$3
	addu	$2,$2,$5
	lb	$3,eight($4)
	lb	$4,nine($4)
	addu	$2,$2,$3
	addu	$2,$2,$4
	lw	$3,str
	addu	$2,$2,3
	sw	$2,small
	lb	$2,0($3)
	j	$31
	.end	f

	.comm	small,4

	.comm	eight,8

	.comm	nine,9

	.extern	ext, 4
