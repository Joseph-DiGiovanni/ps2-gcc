	.file	1 "unaligned-struct-hack.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "unaligned-struct-hack.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$2,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0xf
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$2,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	srl	$2,$2,4
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)
	#nop
	srl	$2,$2,8
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x1ff
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$2,0($4)
	sll	$5,$5,4
	andi	$2,$2,0xf
	or	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$2,0($4)
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lhu	$2,2($4)
	#nop
	andi	$2,$2,0x1
	ori	$2,$2,0x6
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,2($4)
	.set	macro
	.set	reorder

	.end	f5
	.p2align 3
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$2,0($4)
	#nop
	xori	$2,$2,0x53
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	f6
	.p2align 3
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lhu	$2,0($4)
	#nop
	xori	$2,$2,0x201
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	f7
	.p2align 3
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lhu	$2,0($4)
	lhu	$3,0($5)
	#nop
	xor	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	f8
	.p2align 3
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lh	$3,4($4)
	li	$2,1			# 0x1
	.set	noreorder
	.set	nomacro
	bne	$3,$2,$L12
	move	$5,$0
	.set	macro
	.set	reorder

	lh	$3,6($4)
	li	$2,2			# 0x2
	beq	$3,$2,$L11
$L12:
	li	$5,1			# 0x1
$L11:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$5
	.set	macro
	.set	reorder

	.end	f9
	.p2align 3
	.globl	g1
	.ent	g1
g1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	#.set	volatile
	lbu	$2,0($4)
	#.set	novolatile
	.set	noreorder
	.set	nomacro
	j	$31
	srl	$2,$2,4
	.set	macro
	.set	reorder

	.end	g1
	.p2align 3
	.globl	g2
	.ent	g2
g2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$3,0($4)
	li	$6,4294836224			# 0xfffe0000
	ori	$6,$6,0xff
	andi	$2,$3,0xf
	ori	$2,$2,0x1
	andi	$3,$3,0xf0
	or	$3,$3,$2
	sb	$3,0($4)
	lw	$5,0($4)
	#nop
	srl	$2,$5,8
	andi	$2,$2,0x1ff
	and	$5,$5,$6
	addu	$2,$2,1
	andi	$2,$2,0x1ff
	sll	$2,$2,8
	or	$5,$5,$2
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$5,0($4)
	.set	macro
	.set	reorder

	.end	g2
