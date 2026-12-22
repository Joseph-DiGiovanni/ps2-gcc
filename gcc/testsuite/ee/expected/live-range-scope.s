	.file	1 "live-range-scope.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	one
	.ent	one
one:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$15,268435456			# 0x10000000
	li	$14,268435456			# 0x10000000
	ori	$15,$15,0x2000
	ori	$14,$14,0x2010
	#.set	volatile
	sw	$0,0($15)
	#.set	novolatile
$L2:
	#.set	volatile
	lw	$15,0($14)
	#.set	novolatile
	bltz	$15,$L2
	j	$31
	.end	one
	.size	one, .-one
	.align	2
	.p2align 3,,7
	.globl	reset
	.ent	reset
reset:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$14,268435456			# 0x10000000
	li	$15,1073741824			# 0x40000000
	ori	$14,$14,0x2010
	#.set	volatile
	sw	$15,0($14)
	#.set	novolatile
	move	$13,$14
$L8:
	#.set	volatile
	lw	$15,0($13)
	#.set	novolatile
	.set	noreorder
	.set	nomacro
	bltz	$15,$L8
	li	$15,268435456			# 0x10000000
	.set	macro
	.set	reorder

	li	$14,268435456			# 0x10000000
	ori	$15,$15,0x2000
	ori	$14,$14,0x2010
	#.set	volatile
	sw	$4,0($15)
	#.set	novolatile
$L12:
	#.set	volatile
	lw	$15,0($14)
	#.set	novolatile
	.set	noreorder
	.set	nomacro
	bltz	$15,$L12
	li	$15,1342177280			# 0x50000000
	.set	macro
	.set	reorder

	li	$14,268435456			# 0x10000000
	ori	$14,$14,0x2000
	li	$13,268435456			# 0x10000000
	#.set	volatile
	sw	$15,0($14)
	#.set	novolatile
	ori	$13,$13,0x2010
$L17:
	#.set	volatile
	lw	$15,0($13)
	#.set	novolatile
	bltz	$15,$L17
	j	$31
	.end	reset
	.size	reset, .-reset
