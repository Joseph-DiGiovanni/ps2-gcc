	.file	1 "narrow-acc.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "narrow-acc.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(gs) # high
	sll	$4,$4,24
	sll	$5,$5,24
	lui	$8,%hi(gi) # high
	lbu	$7,%lo(gs)($2)
	sra	$5,$5,24
	move	$6,$8
	sra	$3,$4,24
	.p2align 3
$L6:
	mult	$3,$3,$5
	lw	$2,%lo(gi)($6)
	#nop
	move	$4,$2
	addu	$2,$2,-1
	slt	$4,$5,$4
	addu	$3,$7,$3
	sw	$2,%lo(gi)($6)
	sll	$3,$3,24
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L6
	sra	$3,$3,24
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sw	$3,%lo(gi)($8)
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
	lui	$2,%hi(gs+8) # high
	lui	$7,%hi(gi) # high
	lw	$8,%lo(gs+8)($2)
	move	$6,$7
	.p2align 3
$L11:
	mult	$3,$4,$5
	lw	$2,%lo(gi)($6)
	addu	$4,$3,$8
	move	$3,$2
	addu	$2,$2,-1
	slt	$3,$5,$3
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L11
	sw	$2,%lo(gi)($6)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sw	$4,%lo(gi)($7)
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
	lui	$2,%hi(gs+2) # high
	sll	$4,$4,16
	sll	$5,$5,16
	lui	$8,%hi(gi) # high
	lhu	$7,%lo(gs+2)($2)
	sra	$5,$5,16
	move	$6,$8
	sra	$3,$4,16
	.p2align 3
$L16:
	mult	$3,$3,$5
	lw	$2,%lo(gi)($6)
	#nop
	move	$4,$2
	addu	$2,$2,-1
	slt	$4,$5,$4
	addu	$3,$7,$3
	sw	$2,%lo(gi)($6)
	sll	$3,$3,16
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L16
	sra	$3,$3,16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	sw	$3,%lo(gi)($8)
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
	mult	$4,$4,$5
	sll	$2,$6,24
	sra	$2,$2,24
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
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
	sll	$6,$6,24
	move	$7,$4
	sra	$6,$6,24
	lui	$2,%hi(gi) # high
	addu	$6,$6,$7
	lw	$3,%lo(gi)($2)
	sll	$6,$6,24
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L19
	sra	$4,$6,24
	.set	macro
	.set	reorder

	mult	$3,$7,$5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$4
	.set	macro
	.set	reorder

	.p2align 2
$L19:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,1			# 0x1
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
	lui	$2,%hi(gi) # high
	lw	$3,%lo(gi)($2)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L22
	mult	$3,$4,$5
	.set	macro
	.set	reorder

	dsll	$2,$6,32
	dsra	$2,$2,32
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$2
	.set	macro
	.set	reorder

	.p2align 2
$L22:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,1			# 0x1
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
	mult	$4,$4,$5
	dsll	$2,$6,32
	dsra	$2,$2,32
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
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
	lui	$2,%hi(gi) # high
	sll	$6,$6,24
	lw	$3,%lo(gi)($2)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L26
	sra	$6,$6,24
	.set	macro
	.set	reorder

	mult	$3,$4,$5
	addu	$2,$3,$6
	sll	$2,$2,24
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,24
	.set	macro
	.set	reorder

	.p2align 2
$L26:
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,1			# 0x1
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
	sll	$4,$4,24
	sll	$5,$5,24
	sra	$4,$4,24
	sra	$5,$5,24
	mult	$4,$4,$5
	sll	$2,$6,24
	sra	$2,$2,24
	addu	$2,$2,$4
	sll	$2,$2,24
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,24
	.set	macro
	.set	reorder

	.end	f9
