	.file	1 "long-calls.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,16,$ra		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	lui	$v0,%hi(g) # high
	sd	$ra,0($sp)
	addiu	$v0,$v0,%lo(g) # low
	.set	noreorder
	.set	nomacro
	jal	$ra,$v0
	move	$a1,$zero
	.set	macro
	.set	reorder

	ld	$ra,0($sp)
	.set	noreorder
	.set	nomacro
	j	$ra
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,16,$ra		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	lui	$v0,%hi(memset) # high
	sd	$ra,0($sp)
	move	$a1,$zero
	addiu	$v0,$v0,%lo(memset) # low
	.set	noreorder
	.set	nomacro
	jal	$ra,$v0
	li	$a2,160			# 0xa0
	.set	macro
	.set	reorder

	ld	$ra,0($sp)
	.set	noreorder
	.set	nomacro
	j	$ra
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$ra		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$a0,$zero,$a0
	div	$0,$a0,$a1
	.set	noreorder
	beql	$a1,$zero,1f
	break	7
1:
	.set	reorder
	.set	noreorder
	.set	nomacro
	j	$31
	mflo	$v0
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$ra		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	nor	$a0,$zero,$a0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$v0,$a0
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$ra		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	bltzl	$a0,1f
	subu	$a0,$zero,$a0
1:
	.set	reorder
	.set	noreorder
	.set	nomacro
	j	$31
	move	$v0,$a0
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
