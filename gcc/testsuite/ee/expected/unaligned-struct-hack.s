	.file	1 "unaligned-struct-hack.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	get
	.text
	.ent	get
get:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lhu	$2,0($4)
	#nop
	sll	$2,$2,20
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,25
	.set	macro
	.set	reorder

	.end	get
	.align	2
	.p2align 3,,7
	.globl	set
	.text
	.ent	set
set:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lhu	$2,0($4)
	andi	$5,$5,0x7f
	sll	$5,$5,5
	andi	$2,$2,0xf01f
	or	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,0($4)
	.set	macro
	.set	reorder

	.end	set
	.align	2
	.p2align 3,,7
	.globl	get_wide
	.text
	.ent	get_wide
get_wide:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,12
	.set	macro
	.set	reorder

	.end	get_wide
	.align	2
	.p2align 3,,7
	.globl	test
	.text
	.ent	test
test:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$3,5($4)
	li	$4,9			# 0x9
	li	$2,5			# 0x5
	andi	$3,$3,0x7
	xori	$3,$3,0x2
	.set	noreorder
	.set	nomacro
	j	$31
	movn	$2,$4,$3
	.set	macro
	.set	reorder

	.end	test
	.align	2
	.p2align 3,,7
	.globl	test_byte
	.text
	.ent	test_byte
test_byte:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$2,4($4)
	#nop
	xori	$2,$2,0xc8
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	test_byte
	.align	2
	.p2align 3,,7
	.globl	test_mask
	.text
	.ent	test_mask
test_mask:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$3,0($4)
	li	$4,4			# 0x4
	li	$2,3			# 0x3
	andi	$3,$3,0x10
	.set	noreorder
	.set	nomacro
	j	$31
	movz	$2,$4,$3
	.set	macro
	.set	reorder

	.end	test_mask
