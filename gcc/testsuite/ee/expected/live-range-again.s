	.file	1 "live-range-again.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "live-range-again.c"
	.ent	f1
f1:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,24
	subu	$sp,$sp,16
	sra	$4,$4,24
	slt	$2,$2,3
	or	$5,$5,$4
	move	$6,$4
	sll	$5,$5,16
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L22
	sra	$5,$5,16
	.set	macro
	.set	reorder

	mtc1	$6,$f1
	cvt.s.w	$f1,$f1
	lui	$6,%hi(gp) # high
	.p2align 3
$L6:
	lw	$4,%lo(gp)($6)
	li	$2,-4			# 0xfffffffffffffffc
	l.s	$f0,0($4)
	lw	$3,4($4)
	add.s	$f0,$f0,$f0
	and	$3,$3,$2
	mul.s	$f0,$f0,$f1
	cvt.w.s $f2,$f0
	mfc1	$2,$f2
	#nop
	andi	$2,$2,0x3
	or	$3,$3,$2
	.set	noreorder
	.set	nomacro
	b	$L6
	sw	$3,4($4)
	.set	macro
	.set	reorder

	.p2align 3
$L22:
	bne	$5,$0,$L13
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L13
	move	$5,$0
	.set	macro
	.set	reorder

	lui	$8,%hi(ga) # high
	lui	$7,%hi(gi) # high
	.p2align 3
$L18:
	sll	$3,$5,2
	addiu	$2,$8,%lo(ga) # low
	lw	$4,%lo(gi)($7)
	addu	$3,$3,$2
	li	$5,2			# 0x2
	sltu	$2,$5,$6
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L18
	sw	$4,0($3)
	.set	macro
	.set	reorder

$L13:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
