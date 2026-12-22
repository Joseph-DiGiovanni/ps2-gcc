	.file	1 "volatile.c"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	port
	.data
	.align	2
port:
	.word	-1082126224
	.text
	.align	2
	.globl	ack
	.ent	ack
ack:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$3,port
	#nop
	#.set	volatile
	lw	$2,0($3)
	#.set	novolatile
	#nop
	nor	$2,$0,$2
	#.set	volatile
	sw	$2,0($3)
	#.set	novolatile
	lw	$2,port
	#nop
	#.set	volatile
	lw	$2,0($2)
	#.set	novolatile
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x07ff
	.set	macro
	.set	reorder

	.end	ack
	.align	2
	.globl	sb
	.ent	sb
sb:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$3,528482304			# 0x1f800000
	ori	$3,$3,0x1040
	li	$2,1			# 0x00000001
	#.set	volatile
	sb	$2,0($3)
	#.set	novolatile
	j	$31
	.end	sb
