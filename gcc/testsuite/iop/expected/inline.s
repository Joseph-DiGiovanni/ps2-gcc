	.file	1 "inline.c"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	p
	.data
	.align	2
p:
	.word	ex
	.text
	.align	2
	.ent	inner.8
inner.8:
	.frame	$sp,8,$31		# vars= 8, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,8
	sw	$2,0($sp)
	lw	$2,0($2)
	#nop
	lw	$2,0($2)
	#nop
	addu	$2,$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,8
	.set	macro
	.set	reorder

	.end	inner.8
	.rdata
	.align	2
$LTRAMP0:
	.word	0x03e00821		# move   $1,$31
	.word	0x04110001		# bgezal $0,.+8
	.word	0x00000000		# nop
	.word	0x8fe30014		# lw     $3,20($31)
	.word	0x8fe20018		# lw     $2,24($31)
	.word	0x0060c821		# move   $25,$3 (abicalls)
	.word	0x00600008		# jr     $3
	.word	0x0020f821		# move   $31,$1
	.word	0x00000000		# <function address>
	.word	0x00000000		# <static chain value>
	.text
	.align	2
	.globl	outer
	.ent	outer
outer:
	.frame	$sp,80,$31		# vars= 56, regs= 2/0, args= 16, extra= 0
	.mask	0x80010000,-4
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	addu	$7,$sp,80
	sw	$4,80($sp)
	addu	$4,$sp,24
	move	$3,$4
	la	$2,$LTRAMP0
	addu	$5,$2,32
	sw	$31,76($sp)
	sw	$16,72($sp)
	sw	$7,16($sp)
$L10:
	lw	$8,0($2)
	lw	$9,4($2)
	lw	$10,8($2)
	lw	$7,12($2)
	sw	$8,0($3)
	sw	$9,4($3)
	sw	$10,8($3)
	sw	$7,12($3)
	addu	$2,$2,16
	.set	noreorder
	.set	nomacro
	bne	$2,$5,$L10
	addu	$3,$3,16
	.set	macro
	.set	reorder

	lw	$8,0($2)
	lw	$9,4($2)
	sw	$8,0($3)
	sw	$9,4($3)
	la	$2,inner.8
	sw	$2,32($4)
	addu	$2,$sp,16
	li	$5,40			# 0x00000028
	li	$6,3			# 0x00000003
	.set	noreorder
	.set	nomacro
	jal	_flush_cache
	sw	$2,36($4)
	.set	macro
	.set	reorder

	lw	$2,16($sp)
	li	$4,2			# 0x00000002
	lw	$16,0($2)
	addu	$2,$sp,24
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	addu	$16,$16,1
	.set	macro
	.set	reorder

	addu	$2,$16,$2
	lw	$31,76($sp)
	lw	$16,72($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	outer
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$4
	mflo	$3
	#nop
	#nop
	addu	$2,$3,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,10
	.set	macro
	.set	reorder

	.end	f
