	.file	1 "product-combine.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "product-combine.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,160			# 0xa0
	lui	$3,%hi(sn+24) # high
	mult	$4,$4,$2
	l.s	$f0,12($4)
	cvt.s.w	$f0,$f0
	.set	noreorder
	.set	nomacro
	j	$31
	s.s	$f0,%lo(sn+24)($3)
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
	li	$3,160			# 0xa0
	lui	$5,%hi(sn+32) # high
	mult	$4,$4,$3
	lwu	$2,12($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$2,%lo(sn+32)($5)
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,80,$31		# vars= 0, regs= 10/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$19,48($sp)
	sd	$18,32($sp)
	move	$19,$0
	sd	$17,16($sp)
	move	$18,$4
	sd	$16,0($sp)
	move	$17,$5
	sd	$31,64($sp)
	move	$16,$0
	.p2align 3
$L8:
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$16,1
	slt	$2,$16,9
	bne	$2,$0,$L8
	.set	noreorder
	.set	nomacro
	beq	$17,$0,$L10
	li	$2,160			# 0xa0
	.set	macro
	.set	reorder

	mult	$3,$19,$19
	mult	$4,$17,$2
	addu	$2,$4,$18
	sw	$3,12($2)
$L10:
	ld	$31,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f3
	.section	.bss
sn:
	.align	3
	.space	40
	.previous
