	.file	1 "live-range-set.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	vsync
	.ent	vsync
vsync:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$14,301989888			# 0x12000000
	ori	$14,$14,0x1000
	#.set	volatile
	ld	$15,0($14)
	#.set	novolatile
	ori	$15,$15,0x8
	#.set	volatile
	sd	$15,0($14)
	#.set	novolatile
	li	$13,301989888			# 0x12000000
$L5:
	ori	$13,$13,0x1000
	#.set	volatile
	ld	$15,0($13)
	#.set	novolatile
	andi	$15,$15,0x8
	.set	noreorder
	.set	nomacro
	beql	$15,$0,$L5
	li	$13,301989888			# 0x12000000
	.set	macro
	.set	reorder

	#.set	volatile
	ld	$15,0($13)
	#.set	novolatile
	dli	$14,0xfffffffffffffff7		# -9
	and	$15,$15,$14
	#.set	volatile
	sd	$15,0($13)
	#.set	novolatile
	j	$31
	.end	vsync
	.size	vsync, .-vsync
