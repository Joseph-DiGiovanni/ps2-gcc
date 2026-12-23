	.file	1 "embedded-pic.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.globl	c1
	.sdata
	.align	2
	.type	 c1,@object
	.size	 c1,4
c1:
	.word	3
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.text
	.ent	f1
f1:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	addu	$2,$4,1
	sd	$31,0($sp)
	sw	$2,s1
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	h
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	addu	$2,$4,1
	sd	$31,0($sp)
	sw	$2,g1
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	h
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	addu	$2,$4,1
	sd	$31,0($sp)
	sw	$2,e1
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	h
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.text
	.ent	f4
f4:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	mov.s	$f0,$f12
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L5
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	jal	k
	l.s	$f0,sf
$L5:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.text
	.ent	f5
f5:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	m
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L8
	li	$4,2			# 0x2
	.set	macro
	.set	reorder

	lw	$2,s1
	.set	noreorder
	.set	nomacro
	b	$L9
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	.p2align 3,,7
$L8:
	#nop
	jal	m
	lw	$3,s1
	#nop
	addu	$2,$2,$3
	ld	$31,0($sp)
$L9:
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.text
	.ent	f6
f6:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	.set	noreorder
	.set	nomacro
	b	$L11
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	.p2align 3,,7
$L13:
	lw	$2,g1
	#nop
	sw	$2,s1
$L11:
	lw	$4,s1
	jal	m
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L13
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	li	$2,3			# 0x3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f6
	.section	.sbss
s1:
	.align	2
	.space	4
	.previous

	.comm	g1,4,4
	.section	.sbss
sf:
	.align	2
	.space	4
	.previous

	.extern	e1, 4
