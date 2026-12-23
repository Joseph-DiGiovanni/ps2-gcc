	.file	1 "int128-converted.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	g
	.text
	.ent	g
g:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lwu	$3,v
	move	$5,$0
	move	$4,$5
	addiu	$4,$4,%lo(a) # low
	por $2,$0,$3
	sq $2,0($4)
	lui	$3,%hi(u) # high
	addiu	$3,$3,%lo(u) # low
	lbu	$7,0($4)
	lw	$5,0($4)
	ld	$6,0($4)
	sq $2,0($3)
	sw	$5,i
	sd	$6,l
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$7,c
	.set	macro
	.set	reorder

	.end	g

	.comm	a,16,16

	.comm	u,16,16

	.comm	i,4,4

	.comm	l,8,8

	.comm	c,1,1

	.comm	s,2,2

	.comm	v,4,4
