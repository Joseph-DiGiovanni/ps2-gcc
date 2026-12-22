	.file	1 "bit-fields.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	get
	.ent	get
get:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$3,0($4)
	#nop
	andi	$5,$3,0x0007
	sll	$2,$3,22
	sra	$2,$2,25
	addu	$5,$5,$2
	srl	$3,$3,10
	andi	$3,$3,0x3fff
	addu	$5,$5,$3
	lbu	$3,3($4)
	lw	$2,4($4)
	addu	$5,$5,$3
	sll	$2,$2,27
	sra	$2,$2,27
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$2
	.set	macro
	.set	reorder

	.end	get
	.align	2
	.globl	set
	.ent	set
set:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$5,-16777216			# 0xff000000
	ori	$5,$5,0x03ff
	la	$6,x
	lw	$3,0($6)
	li	$2,-8			# 0xfffffff8
	and	$3,$3,$2
	andi	$2,$4,0x0007
	or	$3,$3,$2
	li	$2,-1017			# 0xfffffc07
	and	$3,$3,$2
	andi	$2,$4,0x007f
	sll	$2,$2,3
	or	$3,$3,$2
	and	$3,$3,$5
	ori	$3,$3,0x1400
	li	$2,-32			# 0xffffffe0
	sra	$4,$4,3
	lw	$5,4($6)
	andi	$4,$4,0x001f
	sw	$3,0($6)
	and	$5,$5,$2
	or	$5,$5,$4
	li	$2,1			# 0x00000001
	sb	$2,3($6)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$5,4($6)
	.set	macro
	.set	reorder

	.end	set

	.comm	x,8
